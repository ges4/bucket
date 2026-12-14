<#
.SYNOPSIS
  Verifies a local STSW-LINK009 archive, stages its original INFs and removes only recorded additions.
.DESCRIPTION
  The user downloads the licensed archive from ST. No setup, certificate import, forced binding
  or firmware action is performed. Windows can require interactive publisher confirmation.
  Check/Prepare/Stage/Remove are used by Scoop. Remove uses a copy of this script in the app folder.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('Check', 'Prepare', 'Stage', 'Remove')] [string] $Action,
  [string] $Version = '2.0.2',
  [string] $Destination,
  [string] $OwnershipDirectory,
  [string[]] $SearchPath
)

$ErrorActionPreference = 'Stop'
if ($Version -ne '2.0.2') { throw 'This helper knows only STSW-LINK009 2.0.2; review the new release first.' }
$archiveHash = 'df015c7760f974e9da0f4c5a098d62c72157ea45cd0e80694eb47ab7ef28352b'
$infHashes = [ordered]@{
  'stlink_dbg_winusb.inf' = '8f4fc247f28503300cef0e4fd2ba1ff87ecb35790a152da072f8c8451255bd61'
  'stlink_bridge_winusb.inf' = '3a97705bc06a90e90cc12224127d2838f21fb2954c1b6b14314cc7937469e270'
  'stlink_VCP.inf' = 'a7faff1014716865e5d7458977ac94b95295108558fee0c830f984f23942c33d'
}
$catHashes = @{
  'stlinkbridgewinusb_x64.cat' = '25093d0fd0a51a5b735d5da236fbb38704e4eeb5c035c5ba79cf94cf45080daf'
  'stlinkbridgewinusb_x86.cat' = 'cf93d88b9e7b84bce01db9ae5ff62d5390aa18538cf895773e7c4765dbb83cc9'
  'stlinkdbgwinusb_x64.cat' = '57dddb5f1b4e7b22d0ed2d37fc31e06bcee0ae5d956975693550563d347638a0'
  'stlinkdbgwinusb_x86.cat' = '5de4ab39be95d4064b10e668d9a6c23589c6fc104743b2868be6a92a08ee37f3'
  'stlinkvcp_x64.cat' = '0e8510316270a5a46fd925b2b01d2c104406d4c98f42d2f2000a5e90257bf9e5'
  'stlinkvcp_x86.cat' = 'c0e7ea851bba63a840eb52fccd7966adfef9a54eedb5d96850eee02d91ba3782'
}
$nativeArch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
if ($nativeArch -notin 'AMD64', 'x86') { throw 'STSW-LINK009 2.0.2 supports native Windows x86/x64 only.' }

function Hide-Profile([string] $Text) {
  if (!$env:USERPROFILE) { return $Text }
  return $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

function Assert-Admin {
  $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
  $principal = [Security.Principal.WindowsPrincipal]::new($identity)
  if (!$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    throw 'Use an elevated shell and scoop install -g gesu/ST-LINK-USB-Driver.'
  }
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

function Get-Setup {
  $candidates = @(
    foreach ($folder in (Get-SearchFolders | Select-Object -Unique)) {
      if (!(Test-Path -LiteralPath $folder -PathType Container)) { continue }
      Get-ChildItem -LiteralPath $folder -File |
        Where-Object Name -Match '^(?:en\.)?stsw-link009(?:[ ._-]?(?:v?2[._-]0[._-]2))?(?: ?\(\d+\))?\.zip$'
    }
  )
  foreach ($file in ($candidates | Sort-Object LastWriteTime -Descending)) {
    if ((Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash -eq $archiveHash) { return $file }
  }
  throw 'Download the original STSW-LINK009 2.0.2 ZIP from https://www.st.com/en/development-tools/stsw-link009.html after accepting its terms, and leave it in Downloads or Scoop cache. No matching SHA-256 found.'
}

function Assert-Payload {
  foreach ($entry in $infHashes.GetEnumerator()) {
    $file = Join-Path $Destination $entry.Key
    if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne $entry.Value) {
      throw "Unexpected INF hash: $($entry.Key)."
    }
  }
  foreach ($entry in $catHashes.GetEnumerator()) {
    $file = Join-Path $Destination $entry.Key
    if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne $entry.Value) {
      throw "Unexpected catalog hash: $($entry.Key)."
    }
    $signature = Get-AuthenticodeSignature -LiteralPath $file
    if ($signature.Status -ne 'Valid' -or !$signature.SignerCertificate -or
        $signature.SignerCertificate.GetNameInfo([Security.Cryptography.X509Certificates.X509NameType]::SimpleName, $false) -ne 'STMicroelectronics International N.V.') {
      throw "Expected a valid STMicroelectronics Authenticode catalog: $($entry.Key)."
    }
  }
}

function Prepare-Payload {
  Assert-Admin
  if (!$Destination) { throw 'Prepare requires the Scoop app folder.' }
  $setup = Get-Setup
  # Copy into the elevated app directory and hash again before unpacking.
  $copy = Join-Path $Destination '_gesu-stsw-link009.zip'
  try {
    Copy-Item -LiteralPath $setup.FullName -Destination $copy
    if ((Get-FileHash -LiteralPath $copy -Algorithm SHA256).Hash -ne $archiveHash) {
      throw 'The local ZIP changed while it was being copied.'
    }
    Expand-Archive -LiteralPath $copy -DestinationPath $Destination -ErrorAction Stop
    Assert-Payload
    Copy-Item -LiteralPath $PSCommandPath -Destination (Join-Path $Destination '_gesu-st-link.ps1')
    @(
      '@ECHO OFF'
      'ECHO ST-LINK USB Driver 2.0.2 - staged driver packages'
      'ECHO To inspect drivers: pnputil /enum-drivers'
      'ECHO To remove the Scoop-owned packages: scoop uninstall -g ST-LINK-USB-Driver'
      'PAUSE'
    ) | Set-Content -LiteralPath (Join-Path $Destination 'ST-LINK-USB-Driver.cmd') -Encoding ASCII
  } finally {
    Remove-Item -LiteralPath $copy -Force -ErrorAction SilentlyContinue
  }
  "Verified local STSW-LINK009 ZIP and six catalogs. The original download was not changed."
}

function Get-OemInfs {
  Get-ChildItem -LiteralPath (Join-Path $env:windir 'INF') -Filter 'oem*.inf' -File |
    Where-Object Name -Match '^oem\d+\.inf$'
}

function Get-DriverHash([string] $Path) {
  (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Get-HardwareIds([string] $Path) {
  $content = Get-Content -LiteralPath $Path -Raw
  # A conservative exact-ID overlap check, not a complete PnP ranking analysis.
  [regex]::Matches($content, '(?i)USB\\VID_0483&PID_[0-9A-F]{4}(?:&MI_[0-9A-F]{2})?') |
    ForEach-Object { $_.Value.ToUpperInvariant() } | Select-Object -Unique
}

function Invoke-Pnp([string[]] $Arguments) {
  $system = if ($env:PROCESSOR_ARCHITEW6432) { 'Sysnative' } else { 'System32' }
  $exe = Join-Path $env:windir "$system\pnputil.exe"
  & $exe @Arguments | ForEach-Object { Write-Host (Hide-Profile ([string] $_)) }
  return $LASTEXITCODE
}

function Add-Drivers {
  Assert-Admin
  if (!$Destination -or !$OwnershipDirectory) { throw 'Stage requires app and ownership folders.' }
  Assert-Payload
  $known = @($infHashes.Values)
  $ids = @(foreach ($name in $infHashes.Keys) { Get-HardwareIds (Join-Path $Destination $name) })
  foreach ($oem in (Get-OemInfs)) {
    if ((Get-DriverHash $oem.FullName) -in $known) { continue }
    $overlap = @(Get-HardwareIds $oem.FullName | Where-Object { $_ -in $ids })
    if ($overlap) {
      throw "A different staged INF ($($oem.Name)) has overlapping ST-LINK hardware IDs. Review the conflict manually; no competing driver is removed."
    }
  }
  $null = New-Item -ItemType Directory -Force -Path $OwnershipDirectory
  $ledger = Join-Path $OwnershipDirectory 'published-inf.txt'
  # Ensure ownership storage can be written before changing the driver store.
  if (!(Test-Path -LiteralPath $ledger)) { $null = New-Item -ItemType File -Path $ledger }
  $stream = [IO.File]::Open($ledger, 'Open', 'ReadWrite', 'None')
  $stream.Dispose()
  foreach ($name in $infHashes.Keys) {
    $hash = $infHashes[$name]
    $before = @(Get-OemInfs)
    $existing = @($before | Where-Object { (Get-DriverHash $_.FullName) -eq $hash })
    if ($existing) {
      "Matching $name already exists; no ownership taken."
      continue
    }
    $rc = Invoke-Pnp @('/add-driver', (Join-Path $Destination $name))
    $added = @(Get-OemInfs | Where-Object {
      $_.Name -notin $before.Name -and (Get-DriverHash $_.FullName) -eq $hash
    })
    if ($added.Count -eq 1) {
      Add-Content -LiteralPath $ledger -Encoding ASCII -Value "$($added[0].Name)|$hash"
    } elseif ($added.Count -gt 1) {
      throw "Multiple new matching INFs found for $name; ownership is ambiguous. Review the driver store manually."
    }
    if ($rc -notin 0, 259, 3010) { throw "PnPUtil failed for $name (exit $rc); recorded additions are retained." }
    if ($added.Count -ne 1) { throw "Could not identify a newly staged $name; inspect the driver store." }
    if ($rc -eq 3010) { Write-Warning 'Windows reports that a reboot may be required.' }
  }
}

function Remove-Drivers {
  Assert-Admin
  if (!$OwnershipDirectory) { throw 'Remove requires the ownership folder.' }
  $ledger = Join-Path $OwnershipDirectory 'published-inf.txt'
  if (!(Test-Path -LiteralPath $ledger -PathType Leaf)) { return }
  $records = @(Get-Content -LiteralPath $ledger | Where-Object { $_ } | Select-Object -Unique)
  [Array]::Reverse($records)
  $remaining = @($records)
  foreach ($line in $records) {
    $name, $hash = $line -split '\|', 2
    if ($name -notmatch '^oem\d+\.inf$' -or $hash -notin @($infHashes.Values)) {
      Write-Warning 'Invalid ownership record retained for manual review.'
      continue
    }
    $path = Join-Path (Join-Path $env:windir 'INF') $name
    if (Test-Path -LiteralPath $path -PathType Leaf) {
      if ((Get-DriverHash $path) -ne $hash) {
        Write-Warning "Leaving $name alone: its hash has changed."
      } else {
        $rc = Invoke-Pnp @('/delete-driver', $name)
        if ($rc -notin 0, 3010) {
          Write-Warning "Could not remove $name (exit $rc); disconnect the probe and retry."
          continue
        }
      }
    }
    $remaining = @($remaining | Where-Object { $_ -ne $line })
    # Write after each resolved entry, rather than losing all progress on a later error.
    $remaining | Set-Content -LiteralPath $ledger -Encoding ASCII
  }
  if ($remaining.Count) { throw 'Some driver packages or invalid records remain. Ownership information was retained.' }
  Remove-Item -LiteralPath $ledger -Force
}

switch ($Action) {
  'Check' { (Get-Setup).FullName }
  'Prepare' { Prepare-Payload }
  'Stage' { Add-Drivers }
  'Remove' { Remove-Drivers }
}
