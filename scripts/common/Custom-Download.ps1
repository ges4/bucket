<#
.SYNOPSIS
  Resolves and downloads a manifest's explicitly declared custom payload.
.DESCRIPTION
  The initial format supports one architecture-independent, SHA-256-pinned
  HTTPS payload, with a Firefox profile of curl-impersonate. The Scoop
  LICENSE download is only a bootstrap placeholder and is not the payload.
  Maintenance downloads use a temporary, hash-verified upstream Windows
  build of the downloader. No installed PATH command is trusted.
#>

function Get-CustomDownload($Manifest) {
  $property = $Manifest.PSObject.Properties['##']
  if (!$property) { return }
  $records = @($property.Value | Where-Object { $_ -is [string] -and $_.StartsWith('gesu-download-') })
  if (!$records.Count) { return }
  if ($records.Count -ne 1 -or $records[0] -cnotmatch '^gesu-download-v1\|curl-impersonate\|(firefox[0-9]+)\|(https://[A-Za-z0-9.-]+/[A-Za-z0-9._~/-]+)\|([0-9a-f]{64})\|lookup-only$') {
    throw 'Invalid or unsupported custom download record.'
  }
  $curlProfile, $url, $hash = $Matches[1], $Matches[2], $Matches[3]
  if ($Manifest.PSObject.Properties['architecture'] -or
      $Manifest.url -isnot [string] -or
      $Manifest.url -cnotmatch '^https://raw\.githubusercontent\.com/ges4/bucket/[0-9a-f]{40}/LICENSE$' -or
      $Manifest.hash -isnot [string] -or $Manifest.hash -cnotmatch '^[0-9a-f]{64}$') {
    throw 'Custom download v1 requires one pinned bucket LICENSE placeholder.'
  }
  $uri = [uri] $url
  if (!$uri.IsAbsoluteUri -or $uri.Scheme -cne 'https' -or !$uri.Host -or
      $uri.UserInfo -or $uri.Query -or $uri.Fragment -or
      ($uri.AbsolutePath -split '/')[-1] -cnotmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') {
    throw 'Invalid custom HTTPS download URL.'
  }
  [pscustomobject]@{ Url = $url; Hash = $hash; Profile = $curlProfile; Policy = 'lookup-only' }
}

function Save-CustomUrl {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory)] [string] $CurlPath,
    [Parameter(Mandatory)] [ValidatePattern('^firefox[0-9]+$')] [Alias('Profile')] [string] $curlProfile,
    [Parameter(Mandatory)] [string] $Url,
    [Parameter(Mandatory)] [string] $File,
    [ValidateRange(1, 3600)] [int] $TimeoutSec = 120,
    [ValidateRange(1, 650000000)] [long] $MaxBytes = 10485760
  )
  if (!(Test-Path -LiteralPath $CurlPath -PathType Leaf)) { throw 'Trusted curl-impersonate executable is missing.' }
  $uri = [uri] $Url
  if (!$uri.IsAbsoluteUri -or $uri.Scheme -cne 'https' -or $uri.UserInfo -or $uri.Fragment) {
    throw 'Custom download requires a public HTTPS URL.'
  }
  # -q disables user configuration; no TLS verification bypass.
  & $CurlPath -q --compressed --impersonate $curlProfile --fail --location --silent --show-error --proto '=https' --proto-redir '=https' --connect-timeout 15 --max-time $TimeoutSec --max-filesize $MaxBytes --output $File -- $Url
  if ($LASTEXITCODE -ne 0) { throw "Custom download failed (curl exit code $LASTEXITCODE)." }
  $item = Get-Item -LiteralPath $File -ErrorAction Stop
  if ($item.Length -lt 1 -or $item.Length -gt $MaxBytes) { throw 'Custom download is empty or too large.' }
}

function Invoke-WithCustomCurl {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory)] [string] $Root,
    [Parameter(Mandatory)] [scriptblock] $Action
  )
  $ErrorActionPreference = 'Stop'
  if ($env:OS -ne 'Windows_NT') { throw 'The verified maintenance downloader currently supports Windows only.' }
  $manifestPath = Join-Path $Root 'bucket\curl-impersonate.json'
  if (Test-Path -LiteralPath $manifestPath -PathType Leaf) {
    $source = Get-Content -LiteralPath $manifestPath -Raw -Encoding utf8
  } else {
    # Excavator may have hidden this manifest through sparse checkout.
    $source = (& git -C $Root show HEAD:bucket/curl-impersonate.json) -join [Environment]::NewLine
    if ($LASTEXITCODE -ne 0) { throw 'The pinned downloader manifest is unavailable.' }
  }
  $manifest = $source | ConvertFrom-Json
  $cpu = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
  $arch = switch ($cpu) {
    AMD64 { '64bit' }
    ARM64 { 'arm64' }
    x86 { '32bit' }
    default { throw 'Unsupported Windows downloader architecture.' }
  }
  $asset = $manifest.architecture.$arch
  $names = @{ '64bit' = 'x86_64'; 'arm64' = 'arm64'; '32bit' = 'i686' }
  if ($manifest.version -cnotmatch '^[0-9]+(?:\.[0-9]+)+$') { throw 'Unexpected downloader version.' }
  $filename = "curl-impersonate-v$($manifest.version).$($names[$arch])-win32.tar.gz"
  $expectedUrl = "https://github.com/lexiforest/curl-impersonate/releases/download/v$($manifest.version)/$filename"
  if ($asset.url -cne $expectedUrl -or $asset.hash -cnotmatch '^[0-9a-f]{64}$') {
    throw 'Unexpected downloader release URL or SHA-256.'
  }
  $stage = Join-Path ([IO.Path]::GetTempPath()) ('gesu-custom-' + [guid]::NewGuid().ToString('N'))
  $null = New-Item -ItemType Directory -Path $stage
  try {
    $archive = Join-Path $stage $filename
    Invoke-WebRequest -Uri $expectedUrl -OutFile $archive -TimeoutSec 120 -UseBasicParsing
    if ((Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash -ne $asset.hash) {
      throw 'Maintenance downloader SHA-256 mismatch.'
    }
    $tar = Join-Path $env:SystemRoot 'System32\tar.exe'
    & $tar -xf $archive -C $stage
    if ($LASTEXITCODE -ne 0) { throw 'Could not extract the verified downloader.' }
    $exe = Join-Path $stage 'curl-impersonate.exe'
    if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Downloader executable is missing from its verified archive.' }
    & $Action $exe
  } finally {
    Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
  }
}
