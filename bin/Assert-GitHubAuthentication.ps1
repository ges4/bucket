# Refuse to start a maintenance run that could use the unauthenticated GitHub API.
param([Parameter(Mandatory = $true)][string] $ScoopHome)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Off
if (@($env:SCOOP_GH_TOKEN, $env:GH_TOKEN, $env:GITHUB_TOKEN) | Where-Object { ![string]::IsNullOrWhiteSpace($_) }) { return }

# Reuse Scoop's configuration and token precedence, without displaying the token.
. (Join-Path $ScoopHome 'lib/core.ps1')
. (Join-Path $ScoopHome 'lib/download.ps1')
if ([string]::IsNullOrWhiteSpace((Get-GitHubToken))) {
  throw 'GitHub API authentication is required. Set a GitHub token in Scoop or the process environment before running maintenance.'
}
