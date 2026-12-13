<#
.SYNOPSIS
  Installs or removes the official TeamViewer Host MSI, checking ownership
  before touching its machine-wide service or Windows Installer registration.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [ValidateSet('CheckInstall', 'Install', 'PrepareRemove', 'Remove')]
  [string] $Action,
  [Parameter(Mandatory)]
  [ValidateSet('install', 'update', 'uninstall')]
  [string] $Operation,
  [Parameter(Mandatory)]
  [ValidateSet('32bit', '64bit', 'arm64')]
  [string] $Architecture,
  [Parameter(Mandatory)]
  [string] $Version
)

$ErrorActionPreference = 'Stop'
$ownerKey = 'HKLM:\SOFTWARE\gesu\Scoop\TeamViewer-Host'
$fullOwnerKey = 'HKLM:\SOFTWARE\gesu\Scoop\TeamViewer'
$upgradeCodes = @{
  '32bit' = '{150798A5-21DE-431E-BDC7-A822769BE9A2}'
  '64bit' = '{82861EC3-25E9-4152-AAA0-BFB2467B60B7}'
  'arm64' = '{6A8C772E-CD34-4E55-A0CF-6477EAA2B7CC}'
}
$roots = @(
  'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall',
  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall',
  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
)
$principal = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())
if (!$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
  throw 'An elevated shell is required for TeamViewer.'
}
if ([Environment]::Is64BitOperatingSystem -and ![Environment]::Is64BitProcess) {
  throw 'Use native 64-bit PowerShell to manage the machine-wide installation.'
}

$programFiles = [Environment]::GetFolderPath('ProgramFiles')
if ($Architecture -eq '32bit' -and [Environment]::Is64BitOperatingSystem) {
  $programFiles = [Environment]::GetFolderPath('ProgramFilesX86')
}
if (!$programFiles -or !(Test-Path -LiteralPath $programFiles -PathType Container)) {
  throw 'The Windows Program Files directory could not be determined.'
}
$folder = Join-Path $programFiles 'TeamViewer'
$serviceExe = Join-Path $folder 'TeamViewer_Service.exe'
$guiExe = Join-Path $folder 'TeamViewer.exe'
$msi = Join-Path $PSScriptRoot 'update.msi'
$msiexec = Join-Path $env:SystemRoot 'System32\msiexec.exe'
$quote = [char]34

function Get-TeamViewerEntries {
  foreach ($root in $roots) {
    if (Test-Path -LiteralPath $root) {
      Get-ChildItem -LiteralPath $root | Get-ItemProperty |
        Where-Object { $_.DisplayName -like 'TeamViewer*' }
    }
  }
}

function Get-TeamViewerService {
  Get-CimInstance -ClassName Win32_Service -Filter "Name='TeamViewer'"
}

function Assert-PlainDirectory {
  param([string] $Path)
  if (Test-Path -LiteralPath $Path) {
    $item = Get-Item -LiteralPath $Path -Force
    if (!$item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
      throw 'A TeamViewer or Program Files directory is not an ordinary directory.'
    }
  }
}

function Assert-Closed {
  if (Get-Process -Name 'TeamViewer','TeamViewerQS','TeamViewerQS_x64','TeamViewer_Desktop' -ErrorAction SilentlyContinue) {
    throw 'Close all TeamViewer windows and remote support sessions, including tray processes, first.'
  }
}

function Get-Owner {
  if (Test-Path -LiteralPath $ownerKey) {
    Get-ItemProperty -LiteralPath $ownerKey
  }
}

function Assert-Owned {
  param($Owner)
  if (!$Owner -or $Owner.ProductCode -notmatch '^\{[0-9A-Fa-f]{8}(-[0-9A-Fa-f]{4}){3}-[0-9A-Fa-f]{12}\}$' -or
      $Owner.InstallFolder -ne $folder) {
    throw 'No matching gesu TeamViewer Host ownership record. Do not take over an existing installation.'
  }
  $entries = @(Get-TeamViewerEntries)
  if ($entries.Count -ne 1 -or $entries[0].PSChildName -ne $Owner.ProductCode -or
      $entries[0].WindowsInstaller -ne 1 -or $entries[0].DisplayName -ne 'TeamViewer Host') {
    throw 'TeamViewer MSI registration differs from the recorded owner. A vendor update or another installation may have changed it.'
  }
  $svc = Get-TeamViewerService
  if (!$svc -or $svc.StartName -notin @('LocalSystem', 'NT AUTHORITY\SYSTEM') -or $svc.PathName.Trim() -notin @($serviceExe, ($quote + $serviceExe + $quote))) {
    throw 'The TeamViewer service is missing or belongs to a different executable. Refusing to modify it.'
  }
  Assert-PlainDirectory $programFiles
  Assert-PlainDirectory $folder
  foreach ($exe in @($guiExe, $serviceExe)) {
    if (!(Test-Path -LiteralPath $exe -PathType Leaf) -or
        ((Get-Item -LiteralPath $exe -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
      throw 'A required installed TeamViewer executable is missing or is a reparse point.'
    }
  }
}

function Assert-NewOrOwned {
  Assert-Closed
  Assert-PlainDirectory $programFiles
  Assert-PlainDirectory $folder
  if (Test-Path -LiteralPath $fullOwnerKey) { throw 'A Full Client ownership record exists; resolve it before installing Host.' }
  $owner = Get-Owner
  if ($Operation -eq 'update') {
    Assert-Owned $owner
  } elseif ($owner -or @(Get-TeamViewerEntries).Count -or (Get-TeamViewerService) -or
      (Test-Path -LiteralPath $folder) -or
      (Test-Path -LiteralPath 'HKLM:\SOFTWARE\TeamViewer') -or
      (Test-Path -LiteralPath 'HKLM:\SOFTWARE\WOW6432Node\TeamViewer')) {
    throw 'An existing TeamViewer installation, ownership record or machine-wide settings were found. Back up your settings and resolve the conflict first; Scoop will not take it over.'
  }
}

function Get-MsiProperties {
  if (!(Test-Path -LiteralPath $msi -PathType Leaf)) {
    throw 'The extracted update.msi is missing.'
  }
  $signature = Get-AuthenticodeSignature -FilePath $msi
  if ($signature.Status -ne 'Valid' -or
      $signature.SignerCertificate.Subject -notmatch '(?:^|,\s*)CN=TeamViewer Germany GmbH(?:,|$)') {
    throw 'Windows could not verify the MSI signature from TeamViewer Germany GmbH.'
  }
  $installer = $database = $view = $record = $null
  $result = @{}
  try {
    $installer = New-Object -ComObject WindowsInstaller.Installer
    $database = $installer.GetType().InvokeMember('OpenDatabase', 'InvokeMethod', $null, $installer, @($msi, 0))
    foreach ($name in @('ProductName', 'ProductCode', 'ProductVersion', 'UpgradeCode')) {
      $tick = [char]96
      $query = "SELECT $($tick)Value$tick FROM $($tick)Property$tick WHERE $($tick)Property$tick = '$name'"
      $view = $database.GetType().InvokeMember('OpenView', 'InvokeMethod', $null, $database, @($query))
      $null = $view.GetType().InvokeMember('Execute', 'InvokeMethod', $null, $view, $null)
      $record = $view.GetType().InvokeMember('Fetch', 'InvokeMethod', $null, $view, $null)
      $result[$name] = $record.GetType().InvokeMember('StringData', 'GetProperty', $null, $record, @(1))
      $null = [Runtime.InteropServices.Marshal]::ReleaseComObject($record)
      $record = $null
      $null = $view.GetType().InvokeMember('Close', 'InvokeMethod', $null, $view, $null)
      $null = [Runtime.InteropServices.Marshal]::ReleaseComObject($view)
      $view = $null
    }
  } finally {
    foreach ($obj in @($record, $view, $database, $installer)) {
      if ($null -ne $obj) {
        $null = [Runtime.InteropServices.Marshal]::ReleaseComObject($obj)
      }
    }
  }
  if ($result.ProductName -ne 'TeamViewer Host' -or
      $result.UpgradeCode -ne $upgradeCodes[$Architecture] -or
      $result.ProductCode -notmatch '^\{[0-9A-Fa-f]{8}(-[0-9A-Fa-f]{4}){3}-[0-9A-Fa-f]{12}\}$' -or
      ([version]$result.ProductVersion).ToString(3) -ne ([version]$Version).ToString(3)) {
    throw 'The signed MSI product or version does not match the manifest.'
  }
  return $result
}

function Invoke-Msi {
  param([string[]] $Arguments)
  $process = Start-Process -FilePath $msiexec -ArgumentList $Arguments -Wait -PassThru
  if ($process.ExitCode -notin @(0, 3010)) {
    throw "Windows Installer failed with exit code $($process.ExitCode). Review Windows Installer logs before retrying."
  }
  if ($process.ExitCode -eq 3010) {
    Write-Warning 'Windows Installer requires a restart. Restart Windows before relying on TeamViewer.'
  }
}

function Stop-OwnedService {
  Assert-Closed
  $svc = Get-Service -Name 'TeamViewer'
  if ($svc.Status -ne 'Stopped') {
    Stop-Service -Name 'TeamViewer'
    $svc.WaitForStatus([ServiceProcess.ServiceControllerStatus]::Stopped, [TimeSpan]::FromSeconds(30))
  }
  if (Get-Process -Name 'TeamViewer_Service','TeamViewer','TeamViewer_Desktop','tv_w32','tv_x64','tv_arm64' -ErrorAction SilentlyContinue) {
    throw 'TeamViewer processes remain running. Close them before retrying.'
  }
}

switch ($Action) {
  'CheckInstall' {
    Assert-NewOrOwned
    $null = Get-MsiProperties
  }
  'Install' {
    Assert-NewOrOwned
    $properties = Get-MsiProperties
    Write-Warning 'The official MSI installs and starts a machine-wide TeamViewer service and configures firewall rules. Its terms-of-use property defaults to accepted. Review the vendor licence before installation.'
    $msiArgs = @(
      '/i', ($quote + $msi + $quote), '/qn', '/norestart',
      ('INSTALLFOLDER=' + $quote + $folder + $quote),
      'DESKTOPSHORTCUTS=0', 'INSTALLDRIVERS=0', 'STARTWITHWINDOWS=0',
      'REMOVE_TVSETTINGS=0', 'ASSIGNMENTID=0'
    )
    # The ARM64 Host MSI does not declare the x86/x64 optional driver properties.
    if ($Architecture -ne 'arm64') {
      $msiArgs += @('BLOCKVIRTUALMONITORINSTALL=1', 'INSTALLPRINTER=0', 'INSTALLVPN=0',
        'INSTALLSECURITYKEYREDIRECTION=0', 'INSTALLVIRTUALAUDIO=0')
    }
    # No account token, custom module, settings import or Easy Access assignment.
    Invoke-Msi -Arguments $msiArgs
    $newOwner = [pscustomobject]@{ ProductCode = $properties.ProductCode; InstallFolder = $folder }
    Assert-Owned $newOwner
    $installedVersion = (Get-Item -LiteralPath $guiExe).VersionInfo
    if (('{0}.{1}.{2}' -f $installedVersion.FileMajorPart, $installedVersion.FileMinorPart, $installedVersion.FileBuildPart) -ne $Version) {
      throw 'The installed GUI version does not match the manifest. Review the installation before using it.'
    }
    $null = New-Item -Path $ownerKey -Force
    $null = New-ItemProperty -LiteralPath $ownerKey -Name 'ProductCode' -Value $newOwner.ProductCode -PropertyType String -Force
    $null = New-ItemProperty -LiteralPath $ownerKey -Name 'InstallFolder' -Value $folder -PropertyType String -Force

    # A launcher avoids linking Scoop's removable app folder to Program Files.
    # It does not install a second copy or manage the vendor service.
    $rootVar = if ($Architecture -eq '32bit' -and [Environment]::Is64BitOperatingSystem) { '%ProgramFiles(x86)%' } else { '%ProgramFiles%' }
    $line = 'START "" "' + $rootVar + '\TeamViewer\TeamViewer.exe"'
    if ($Architecture -ne '32bit') {
      $line = 'IF DEFINED ProgramW6432 (START "" "%ProgramW6432%\TeamViewer\TeamViewer.exe") ELSE (' + $line + ')'
    }
    [IO.File]::WriteAllLines((Join-Path $PSScriptRoot 'TeamViewer-Host.cmd'), @('@ECHO OFF', ':: Launch the MSI-installed Host.', $line), [Text.Encoding]::ASCII)
  }
  'PrepareRemove' {
    $owner = Get-Owner
    if ($Operation -eq 'uninstall' -and !(Get-TeamViewerService) -and !@(Get-TeamViewerEntries).Count) {
      return
    }
    Assert-Owned $owner
    Stop-OwnedService
  }
  'Remove' {
    if ($Operation -ne 'uninstall') { return }
    $owner = Get-Owner
    if (!(Get-TeamViewerService) -and !@(Get-TeamViewerEntries).Count) {
      if ($owner) { Remove-Item -LiteralPath $ownerKey -Force }
      return
    }
    Assert-Owned $owner
    Stop-OwnedService
    Invoke-Msi -Arguments @('/x', $owner.ProductCode, '/qn', '/norestart', 'REMOVE_TVSETTINGS=0')
    if ((Get-TeamViewerService) -or @(Get-TeamViewerEntries).Count) {
      throw 'TeamViewer still has a service or registered installation. Keep the ownership record and check for a pending restart.'
    }
    Remove-Item -LiteralPath $ownerKey -Force
  }
}
