<#
.SYNOPSIS
  Prepares either MeshMonitor channel after Scoop extracts its NSIS bundle.
.DESCRIPTION
  Rejects the other Scoop channel, upstream installations and busy shared data.
  Requires an existing WebView2 runtime and validates the bundled resources.
  Runs in Scoop's hook context, where the installed function is available.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [ValidateSet('MeshMonitor', 'MeshMonitor-rc')]
  [string] $App,
  [Parameter(Mandatory)]
  [string] $Dir,
  [Parameter(Mandatory)]
  [string] $BucketRoot
)

$ErrorActionPreference = 'Stop'
$other = if ($App -eq 'MeshMonitor') { 'MeshMonitor-rc' } else { 'MeshMonitor' }
if (installed $other) {
  throw "$App conflicts with $other. Back up %APPDATA%\MeshMonitor and uninstall the other channel first. Older builds may not read a newer database; restore a compatible backup when downgrading. Failed install files remain: run 'scoop uninstall $App' or install again to clean up."
}
$roots = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
$copy = Get-ChildItem $roots -ErrorAction SilentlyContinue | Get-ItemProperty -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match '^MeshMonitor(?:\s|$)' } | Select-Object -First 1
$paths = @((Join-Path $env:LOCALAPPDATA 'MeshMonitor'), (Join-Path $env:ProgramFiles 'MeshMonitor'))
$external = @($paths | Where-Object { Test-Path -LiteralPath (Join-Path $_ 'meshmonitor-desktop.exe') })
if ($copy -or $external.Count) { throw "An upstream MeshMonitor installation exists. Back up %APPDATA%\MeshMonitor and uninstall that copy first; existing data is reused. Failed install files remain: run 'scoop uninstall $app' or install again to clean up." }
$wvRoots = 'HKCU:\SOFTWARE\Microsoft\EdgeUpdate\Clients', 'HKLM:\SOFTWARE\Microsoft\EdgeUpdate\Clients', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients'
$wv = @(Get-ChildItem $wvRoots -ErrorAction SilentlyContinue | Get-ItemProperty -ErrorAction SilentlyContinue | Where-Object { $_.name -match 'WebView2' -and $_.pv -and $_.pv -ne '0.0.0.0' })
$policy = (Get-ItemProperty 'HKLM:\SOFTWARE\Policies\Microsoft\Edge\WebView2\BrowserExecutableFolder' -ErrorAction SilentlyContinue).'*'
$fixed = $policy -and (Test-Path -LiteralPath (Join-Path $policy 'msedgewebview2.exe'))
if (!$wv.Count -and !$fixed) { throw "Microsoft Edge WebView2 Runtime was not detected. Install the official runtime, then retry. An alternative is the global gesu/WebView2-Runtime package, which changes machine-wide policy. Failed install files remain: run 'scoop uninstall $app' or install again to clean up." }
$running = @(Get-Process -Name 'meshmonitor-desktop' -ErrorAction SilentlyContinue)
if ($running.Count) { throw "MeshMonitor is running. Quit it from the tray and retry. Failed install files can be removed with scoop uninstall $app or by installing again." }
$helper = if ($BucketRoot) { Join-Path $BucketRoot 'scripts\common\Test-AppBusy.ps1' } else { $null }
if ($helper -and (Test-Path -LiteralPath $helper)) {
  $busy = @(& $helper -ProcessName 'meshmonitor-desktop' -Path (Join-Path $env:APPDATA 'MeshMonitor'))
  if ($busy.Count) { $busy | ForEach-Object { Write-Warning $_ }; throw "MeshMonitor data is in use. Close the program and retry. Failed install files can be removed with scoop uninstall $app or by installing again." }
} else { Write-Warning 'MeshMonitor data-lock helper is unavailable; close other copies before continuing.' }
foreach ($required in 'meshmonitor-desktop.exe', 'binaries\node.exe', 'binaries\apprise-api.exe', 'dist\server\server.js', 'dist\node_modules', 'package.json') {
  if (!(Test-Path -LiteralPath (Join-Path $dir $required))) { throw "Unexpected MeshMonitor installer layout: missing $required." }
}
Remove-Item -LiteralPath (Join-Path $dir '$PLUGINSDIR') -Recurse -Force -ErrorAction SilentlyContinue
