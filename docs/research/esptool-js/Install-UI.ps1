[CmdletBinding()]
param(
  [Parameter(Mandatory)][string]$AppDir,
  [Parameter(Mandatory)][string]$Version
)
$ErrorActionPreference = 'Stop'
# Draft: require a reviewed lockfile before activating this manifest.
$lock = Join-Path $PSScriptRoot 'frontend-package-lock.json'
if (!(Test-Path -LiteralPath $lock)) { throw 'Reviewed frontend lockfile is missing.' }
$node = Get-Command node.exe -ErrorAction Stop
$npm = Get-Command npm.cmd -ErrorAction Stop
function Invoke-Checked([string]$Program, [string[]]$Arguments) {
  & $Program @Arguments
  if ($LASTEXITCODE -ne 0) { throw "$Program failed with exit code $LASTEXITCODE" }
}
$meta = Get-Content -LiteralPath (Join-Path $AppDir 'package.json') -Raw | ConvertFrom-Json
if ($meta.name -ne 'esptool-js' -or $meta.version -ne $Version) { throw 'Unexpected upstream version.' }
$example = Join-Path $AppDir 'examples/typescript'
Push-Location
try {
  Set-Location -LiteralPath $AppDir
  Invoke-Checked $npm.Source @('ci', '--ignore-scripts', '--no-audit', '--no-fund')
  Set-Location -LiteralPath $example
  Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'frontend-package.json') -Destination 'package.json' -Force
  Copy-Item -LiteralPath $lock -Destination 'package-lock.json' -Force
  Invoke-Checked $npm.Source @('ci', '--ignore-scripts', '--no-audit', '--no-fund')
  Invoke-Checked $node.Source @((Join-Path $PSScriptRoot 'build-ui.mjs'), $AppDir)
  Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'serve.mjs') -Destination $AppDir
  @('@ECHO OFF', 'NODE "%~dp0serve.mjs" %*') | Set-Content -LiteralPath (Join-Path $AppDir 'esptool-js-server.cmd') -Encoding Ascii
  @('@ECHO OFF', 'CALL "%~dp0esptool-js-server.cmd"', 'PAUSE') | Set-Content -LiteralPath (Join-Path $AppDir 'esptool-js-server-shortcut.cmd') -Encoding Ascii
} finally {
  Pop-Location
}
