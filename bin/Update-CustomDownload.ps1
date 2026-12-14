#Requires -Version 7.0
<#
.SYNOPSIS
  Apply an explicitly reviewed candidate SHA-256 to a custom manifest.
.DESCRIPTION
  Never approves a digest automatically. A maintainer must review the
  actual upstream package, including its full driver package signature
  and membership, before supplying ApproveSha256. Re-fetch the candidate
  and require that its digest still matches the reviewed one.
  Updates the local manifest and checksum files, but does not commit or push.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('SiLabs-CP210x-Driver')] [string] $App,
  [Parameter(Mandatory)] [ValidatePattern('^[0-9a-fA-F]{64}$')] [string] $ApproveSha256,
  [switch] $AllowSameVersion
)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
. (Join-Path $root 'scripts\common\Custom-Download.ps1')
$path = Join-Path $root "bucket\$App.json"
$manifest = Get-Content -LiteralPath $path -Raw -Encoding utf8 | ConvertFrom-Json
$payload = Get-CustomDownload $manifest
if (!$payload) { throw 'The custom payload record is missing.' }
$candidate = & (Join-Path $PSScriptRoot 'Get-CustomDownloadCandidate.ps1') -App $App
if ($candidate.SHA256 -ne $ApproveSha256) { throw 'The current candidate does not match the reviewed SHA-256.' }
$next = [version] $candidate.DriverVersion
$current = [version] $manifest.version
if ($next -lt $current) { throw 'Refusing a driver downgrade.' }
if ($next -eq $current -and $candidate.SHA256 -eq $payload.Hash) { Write-Host 'Already current.'; return }
if ($next -eq $current -and !$AllowSameVersion) {
  throw 'Same-version replacement requires review and -AllowSameVersion.'
}
$oldRecord = "gesu-download-v1|curl-impersonate|$($payload.Profile)|$($payload.Url)|$($payload.Hash)|lookup-only"
$newRecord = "gesu-download-v1|curl-impersonate|$($payload.Profile)|$($payload.Url)|$($candidate.SHA256)|lookup-only"
if ($manifest.'##' -is [array]) {
  $manifest.'##' = @($manifest.'##' | ForEach-Object { if ($_ -ceq $oldRecord) { $newRecord } else { $_ } })
} else { $manifest.'##' = $newRecord }
$manifest.version = $candidate.DriverVersion
$updated = Get-CustomDownload $manifest
if ($updated.Hash -ne $candidate.SHA256) { throw 'The manifest payload was not updated.' }

# PowerShell 7 produces 2-space JSON; Scoop's bucket convention is 4.
$json = $manifest | ConvertTo-Json -Depth 100
$json = [regex]::Replace($json, '(?m)^ +', { param($match) ' ' * ($match.Length * 2) })
$json = ($json -replace '\r?\n', [Environment]::NewLine) + [Environment]::NewLine
$paths = @($path, (Join-Path $root 'SHA256SUMS'), (Join-Path $root 'SHA256SUMS.previous'))
$backup = @{}
foreach ($file in $paths) { $backup[$file] = [IO.File]::ReadAllBytes($file) }
try {
  [IO.File]::WriteAllText($path, $json, [Text.UTF8Encoding]::new($false))
  & (Join-Path $PSScriptRoot 'Test-Hashes.ps1') -App $App -UpdateSums
  $expectedLine = "$($candidate.SHA256)  $App@$($candidate.DriverVersion)/$(([uri] $payload.Url).Segments[-1])"
  if ($expectedLine -cnotin @(Get-Content -LiteralPath $paths[1] -Encoding utf8)) {
    throw 'The approved archive was not written to SHA256SUMS.'
  }
} catch {
  foreach ($file in $paths) { [IO.File]::WriteAllBytes($file, $backup[$file]) }
  throw
}
Write-Host "Updated $App to $($candidate.DriverVersion). Review git diff before committing."
