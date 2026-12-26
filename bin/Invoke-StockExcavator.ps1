# Run the pinned action in its own PowerShell process with metadata retries.
param([Parameter(Mandatory)][string] $ActionPath)
Import-Module (Join-Path $PSScriptRoot 'HttpRetry.psm1') -Global -ErrorAction Stop
$global:LASTEXITCODE = 0
. $ActionPath
exit $LASTEXITCODE
