[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('Check', 'Install', 'Remove')] [string] $Action,
  [Parameter(Mandatory)] [string] $PackageDir,
  [string] $Mpm
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$release = 'R2026b'
$target = Join-Path $env:ProgramFiles "gesu\MATLAB\$release"
$exe = Join-Path $target 'bin\matlab.exe'
$uninstaller = Join-Path $target 'bin\win64\MathWorksProductUninstaller.exe'
$taskName = "MATLAB $release Startup Accelerator"
$taskExe = Join-Path $target 'bin\win64\MATLABStartupAccelerator.exe'
$arp = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\MATLAB $release"
$mw = 'HKLM:\SOFTWARE\MathWorks\MATLAB\26.2'
$marker = Join-Path $PackageDir 'managed-install.json'

function Stop-Safely([string] $Message) { throw $Message }

function Assert-Vendor([string] $Path) {
  if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { Stop-Safely 'Required MathWorks executable is missing.' }
  $sig = Get-AuthenticodeSignature -LiteralPath $Path
  if ($sig.Status -ne 'Valid' -or !$sig.SignerCertificate -or $sig.SignerCertificate.Subject -notmatch '(?i)MathWorks') {
    Stop-Safely 'Expected a valid MathWorks Authenticode signature.'
  }
}

function Assert-NoReparse([string] $Path) {
  $itemPath = [IO.Path]::GetFullPath($Path)
  while ($itemPath) {
    if (Test-Path -LiteralPath $itemPath) {
      $item = Get-Item -LiteralPath $itemPath -Force
      if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { Stop-Safely 'Unexpected reparse point in installation path.' }
    }
    $parent = Split-Path -Path $itemPath -Parent
    if (!$parent -or $parent -eq $itemPath) { break }
    $itemPath = $parent
  }
}

function Get-Task {
  Get-ScheduledTask -TaskName $taskName -TaskPath '\' -ErrorAction SilentlyContinue
}

function Assert-TaskOwner($Task) {
  if (!$Task) { return }
  $actions = @($Task.Actions)
  if ($actions.Count -ne 1 -or $actions[0].Execute -ne $taskExe) { Stop-Safely 'The accelerator task has an unexpected action; manual review required.' }
}

function Assert-Registration {
  if (!(Test-Path -LiteralPath $arp) -or !(Test-Path -LiteralPath $mw)) { Stop-Safely 'Expected MATLAB registry entries are missing.' }
  if ((Get-ItemPropertyValue -LiteralPath $arp -Name InstallLocation) -ne $target -or
      (Get-ItemPropertyValue -LiteralPath $mw -Name MATLABROOT) -ne $target) { Stop-Safely 'MATLAB registry ownership mismatch.' }
}

function Assert-FreeSpace {
  $destDrive = [IO.Path]::GetPathRoot($target)
  $tempDrive = [IO.Path]::GetPathRoot([IO.Path]::GetFullPath($env:TEMP))
  $destFree = ([IO.DriveInfo]::new($destDrive)).AvailableFreeSpace
  $tempFree = ([IO.DriveInfo]::new($tempDrive)).AvailableFreeSpace
  if ($destDrive -eq $tempDrive) {
    if ($destFree -lt 20GB) { Stop-Safely 'At least 20 GiB free is required on the shared installation and TEMP volume.' }
  } elseif ($destFree -lt 15GB -or $tempFree -lt 10GB) {
    Stop-Safely 'At least 15 GiB on the installation volume and 10 GiB on TEMP are required.'
  }
}

function Assert-OnlyMATLAB {
  Assert-Vendor $Mpm
  $output = @(& $Mpm list "--matlabroot=$target" 2>&1 | ForEach-Object { "$_" })
  if ($LASTEXITCODE -ne 0) { Stop-Safely 'MPM list failed.' }
  $lines = @($output | ForEach-Object { $_.Trim() } | Where-Object { $_ })
  $headings = @($lines | Where-Object { $_ -match '^MathWorks Products \(\d+\)$' })
  if ($headings.Count -ne 1 -or $headings[0] -ne 'MathWorks Products (1)' -or $lines -notcontains 'MATLAB' -or
      @($lines | Where-Object { $_ -match '^Support Packages \([1-9]\d*\)' }).Count -gt 0) { Stop-Safely 'Unexpected product inventory; use MathWorks tools manually.' }
  $i = [Array]::IndexOf($lines, 'MathWorks Products (1)')
  if ($lines.Count -ne ($i + 3) -or $lines[$i + 1] -notmatch '^-+$' -or $lines[$i + 2] -ne 'MATLAB') {
    Stop-Safely 'Unrecognised MPM inventory format; manual review required.'
  }
}

function Assert-NewInstall {
  Assert-NoReparse $target
  Assert-Vendor $Mpm
  $standard = Join-Path $env:ProgramFiles "MATLAB\$release"
  if ((Test-Path -LiteralPath $target) -or (Test-Path -LiteralPath $standard) -or
      (Test-Path -LiteralPath $arp) -or (Test-Path -LiteralPath $mw) -or (Get-Task)) {
    Stop-Safely 'Existing release registration, directory or accelerator task found; no adoption or deletion.'
  }
  Assert-FreeSpace
}

$principal = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())
if (!$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator) -or ![Environment]::Is64BitProcess) { Stop-Safely 'Use an elevated 64-bit PowerShell.' }

switch ($Action) {
  'Check' { Assert-NewInstall }
  'Install' {
    Assert-NewInstall
    & $Mpm install "--release=$release" "--destination=$target" --products=MATLAB
    if ($LASTEXITCODE -ne 0) { Stop-Safely "MPM returned $LASTEXITCODE; inspect the installation manually. No adoption or automatic cleanup." }
    Assert-Registration
    Assert-NoReparse $target
    if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { Stop-Safely 'MATLAB launcher missing.' }
    [xml] $versionInfo = Get-Content -LiteralPath (Join-Path $target 'VersionInfo.xml') -Raw
    if ($versionInfo.MathWorks_version_info.release -ne $release -or $versionInfo.MathWorks_version_info.version -notmatch '^26\.2\.\d+\.\d+$') { Stop-Safely 'Unexpected version metadata.' }
    Assert-OnlyMATLAB
    Assert-TaskOwner (Get-Task)
    @{ Release = $release; Target = $target; Version = [string]$versionInfo.MathWorks_version_info.version } |
      ConvertTo-Json | Set-Content -LiteralPath $marker -Encoding UTF8
    Write-Output 'MATLAB installation verified. A separate licence is required to run it.'
  }
  'Remove' {
    if (!(Test-Path -LiteralPath $marker -PathType Leaf)) { Stop-Safely 'No successful managed-install record; manual removal only.' }
    $record = Get-Content -LiteralPath $marker -Raw | ConvertFrom-Json
    if ($record.Release -ne $release -or $record.Target -ne $target) { Stop-Safely 'Ownership record mismatch.' }
    Assert-NoReparse $target
    Assert-Registration
    Assert-OnlyMATLAB
    Assert-Vendor $uninstaller
    Assert-TaskOwner (Get-Task)
    if (Get-Process -Name MATLAB,MATLABStartupAccelerator -ErrorAction SilentlyContinue) { Stop-Safely 'Close MATLAB and wait for its startup accelerator before removing.' }
    $licDir = Join-Path $target 'licenses'
    if ((Test-Path -LiteralPath $licDir) -and @(Get-ChildItem -LiteralPath $licDir -Force).Count) { Stop-Safely 'Installation-local licences exist; back up and remove through MathWorks manually.' }
    $p = Start-Process -FilePath $uninstaller -ArgumentList '--mode','silent' -Wait -PassThru
    if ($p.ExitCode -ne 0 -or (Test-Path -LiteralPath $exe) -or (Test-Path -LiteralPath $arp) -or (Test-Path -LiteralPath $mw)) { Stop-Safely 'Uninstall incomplete; no automatic cleanup. Inspect MathWorks logs.' }
    $task = Get-Task
    if ($task) {
      Assert-TaskOwner $task
      Unregister-ScheduledTask -TaskName $taskName -TaskPath '\' -Confirm:$false
      if (Get-Task) { Stop-Safely 'Accelerator task remains; manual review required.' }
    }
    if (Test-Path -LiteralPath $target) { Write-Warning 'Residual files remain under the dedicated MATLAB root. Inspect manually; nothing is recursively deleted.' }
    Remove-Item -LiteralPath $marker
  }
}
