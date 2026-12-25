# Only change the child process PATH; preserve user settings and ADB verification.
$ErrorActionPreference = 'Stop'
try {
  $adbDir = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'platform-tools-path.txt'))
  if (!(Test-Path -LiteralPath (Join-Path $adbDir 'adb.exe') -PathType Leaf)) {
    throw 'The platform-tools dependency is missing. Repair it or reinstall ADB Explorer.'
  }
  $env:PATH = "$adbDir;$env:PATH"
  Start-Process -FilePath (Join-Path $PSScriptRoot 'ADB Explorer.exe') -WorkingDirectory $PSScriptRoot
} catch {
  Write-Error ($_.Exception.Message -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%') -ErrorAction Continue
  exit 1
}
