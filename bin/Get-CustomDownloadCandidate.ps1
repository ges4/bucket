<#
.SYNOPSIS
  Report a candidate for a registered custom download without installing it.
.DESCRIPTION
  The provider-specific probe checks the expected version and signature.
  This is a read-only candidate inspection, not approval of a new hash.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('SiLabs-CP210x-Driver')] [string] $App
)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
. (Join-Path $root 'scripts\common\Custom-Download.ps1')
$manifest = Get-Content -LiteralPath (Join-Path $root "bucket\$App.json") -Raw -Encoding utf8 | ConvertFrom-Json
$payload = Get-CustomDownload $manifest
if (!$payload) { throw 'The custom payload record is missing.' }
# Providers are explicitly registered here, not executable paths taken from comments.
switch ($App) {
  'SiLabs-CP210x-Driver' {
    Invoke-WithCustomCurl -Root $root -Action {
      param($client)
      & (Join-Path $root 'scripts\silabs-cp210x-driver\Get-CP210x.ps1') -Action Check -CurlPath $client -Profile $payload.Profile -PayloadUrl $payload.Url
    }
  }
}
