<#
.SYNOPSIS
  Verifies and extracts a user-downloaded SEGGER J-Link V10.12 NSIS installer.
.DESCRIPTION
  Download and licence acceptance are performed by the user. No vendor setup,
  driver installation, DLL replacement in other IDEs or hardware action runs.
  Check validates the installer before Scoop removes an installed version.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('Check', 'Prepare')] [string] $Action,
  [Parameter(Mandatory)] [string] $Version,
  [Parameter(Mandatory)] [ValidateSet('64bit', 'arm64')] [string] $Architecture,
  [string] $Destination,
  [string[]] $SearchPath
)

$ErrorActionPreference = 'Stop'
if ($Version -ne '10.12') { throw 'This helper knows only SEGGER J-Link V10.12; review new release hashes first.' }
$spec = @{
  '64bit' = @{
    Suffix = 'x86_64'
    Hash = '2d409cbb2c7ff994f81164c9df13e67e9319ea8579fbca1d282ba9d6bc22cd41'
    Machine = 0x8664
    Dll = 'JLink_x64.dll'
  }
  'arm64' = @{
    Suffix = 'arm64'
    Hash = '3c26923a09318acb0c8781ff2adfd7e34c2874ff64c3d9d932d7adb52b2d254f'
    Machine = 0xAA64
    Dll = 'JLink_arm64.dll'
  }
}[$Architecture]
$downloadName = 'JLink_Windows_V1012_' + $spec.Suffix + '.exe'
$native = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
if (($Architecture -eq '64bit' -and $native -ne 'AMD64') -or
    ($Architecture -eq 'arm64' -and $native -ne 'ARM64')) {
  throw 'Choose the native Windows x64 or ARM64 J-Link package.'
}

function Hide-Profile([string] $Text) {
  if (!$env:USERPROFILE) { return $Text }
  return $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

function Get-SearchFolders {
  if ($SearchPath) { return $SearchPath }
  $key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders'
  try {
    $value = Get-ItemPropertyValue -Path $key -Name '{374DE290-123F-4565-9164-39C4925E467B}'
    $downloads = [Environment]::ExpandEnvironmentVariables($value)
  } catch {
    $downloads = Join-Path $env:USERPROFILE 'Downloads'
  }
  $downloads
  $cache = Get-Variable -Name cachedir -ValueOnly -ErrorAction SilentlyContinue
  if ($cache) { $cache }
}

function Assert-Installer([string] $Path) {
  if ((Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ne $spec.Hash) {
    throw 'The downloaded installer does not match the reviewed SHA-256.'
  }
  $signature = Get-AuthenticodeSignature -LiteralPath $Path
  if ($signature.Status -ne 'Valid' -or !$signature.SignerCertificate -or
      $signature.SignerCertificate.GetNameInfo([Security.Cryptography.X509Certificates.X509NameType]::SimpleName, $false) -ne 'SEGGER Microcontroller GmbH') {
    throw 'Expected a valid SEGGER Microcontroller GmbH Authenticode signature.'
  }
}

function Get-Setup {
  $pattern = '^' + [regex]::Escape([IO.Path]::GetFileNameWithoutExtension($downloadName)) + '(?: ?\(\d+\))?\.exe$'
  $candidates = @(
    foreach ($folder in (Get-SearchFolders | Select-Object -Unique)) {
      if (!(Test-Path -LiteralPath $folder -PathType Container)) { continue }
      Get-ChildItem -LiteralPath $folder -File | Where-Object Name -Match $pattern
    }
  )
  foreach ($file in ($candidates | Sort-Object LastWriteTime -Descending)) {
    if ((Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash -eq $spec.Hash) {
      Assert-Installer $file.FullName
      return $file
    }
  }
  throw "Download $downloadName from https://www.segger.com/downloads/jlink/ after accepting the applicable terms. Leave it in Downloads or Scoop cache. No matching SHA-256 found."
}

function Get-PEMachine([string] $Path) {
  $reader = [IO.BinaryReader]::new([IO.File]::OpenRead($Path))
  try {
    if ($reader.ReadUInt16() -ne 0x5A4D) { throw 'Invalid PE DOS header.' }
    $reader.BaseStream.Position = 0x3C
    $offset = $reader.ReadUInt32()
    if ($offset -gt ($reader.BaseStream.Length - 6)) { throw 'Invalid PE header offset.' }
    $reader.BaseStream.Position = $offset
    if ($reader.ReadUInt32() -ne 0x00004550) { throw 'Invalid PE signature.' }
    return $reader.ReadUInt16()
  } finally {
    $reader.Dispose()
  }
}

function Prepare-Payload {
  if (!$Destination) { throw 'Prepare requires the Scoop app folder.' }
  $setup = Get-Setup
  $work = Join-Path $Destination '_gesu-unpack'
  if (Test-Path -LiteralPath $work) { throw 'An earlier unpack directory remains; clean up the failed Scoop install first.' }
  $null = New-Item -ItemType Directory -Path $work
  try {
    $copy = Join-Path $work $downloadName
    Copy-Item -LiteralPath $setup.FullName -Destination $copy
    Assert-Installer $copy
    $payload = Join-Path $work 'payload'
    # Scoop's archive helper invokes 7-Zip, not the vendor installer.
    Expand-7zipArchive -Path $copy -DestinationPath $payload
    $required = @(
      'JLink.exe', 'JLinkARM.dll', $spec.Dll, 'JFlash.exe', 'JFlashLite.exe',
      'JFlashSPI.exe', 'JFlashSPI_CL.exe', 'JLinkConfig.exe', 'JLinkGDBServer.exe',
      'JLinkGDBServerCL.exe', 'JLinkRTTClient.exe', 'JLinkRTTLogger.exe',
      'JLinkRTTViewer.exe', 'JLinkRemoteServer.exe', 'JLinkRemoteServerCL.exe',
      'JLinkSWOViewer.exe', 'JLinkSWOViewerCL.exe', 'JLinkLicenseManager.exe',
      'JMem.exe', 'JRun.exe', 'JScope.exe', 'Doc\LicenseIncGUI.txt'
    )
    foreach ($name in $required) {
      if (!(Test-Path -LiteralPath (Join-Path $payload $name) -PathType Leaf)) {
        throw "Expected J-Link payload file missing: $name."
      }
    }
    # The outer NSIS stub is x86 on both releases; inspect the actual application and native DLL.
    foreach ($name in 'JLink.exe', $spec.Dll) {
      if ((Get-PEMachine (Join-Path $payload $name)) -ne $spec.Machine) {
        throw "Unexpected native PE architecture: $name."
      }
    }
    # NSIS bookkeeping and its uninstaller are not part of the extraction-only installation.
    foreach ($name in '$PLUGINSDIR', 'Uninstall.exe') {
      $path = Join-Path $payload $name
      if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Recurse -Force }
    }
    Get-ChildItem -LiteralPath $payload -Force | Move-Item -Destination $Destination
    Set-Content -LiteralPath (Join-Path $Destination '_gesu-architecture.txt') -Value $Architecture -Encoding ASCII
    @(
      '@ECHO OFF'
      'ECHO SEGGER J-Link Commander V10.12'
      'ECHO To list connected probes, use ShowEmuList. To quit, use exit.'
      'ECHO Connecting may prompt for firmware updates. Review any prompt before accepting.'
      '"%~dp0JLink.exe"'
      'PAUSE'
    ) | Set-Content -LiteralPath (Join-Path $Destination 'SEGGER-J-Link.cmd') -Encoding ASCII
  } finally {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
  }
  'Verified and extracted J-Link V10.12. No vendor installer, driver or hardware action was run.'
}

switch ($Action) {
  'Check' { (Get-Setup).FullName }
  'Prepare' { Prepare-Payload }
}
