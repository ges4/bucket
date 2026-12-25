# Offline regression checks: no upstream request is made.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$bucket = Join-Path $root 'bucket'

function Assert-True([bool] $Condition, [string] $Message) {
  if (!$Condition) { throw $Message }
}

function Assert-HashMode($Node, [string] $Name) {
  if ($null -eq $Node) { return }
  if ($Node -is [array]) {
    foreach ($item in $Node) { Assert-HashMode $item $Name }
  } elseif ($Node -is [pscustomobject]) {
    if ([string]$Node.url -like 'https://api.github.com/*') {
      Assert-True ([bool]($Node.jsonpath -or $Node.jp)) "$Name has an unauthenticated API hash mode."
    }
    foreach ($property in $Node.PSObject.Properties) { Assert-HashMode $property.Value $Name }
  }
}

$count = 0
foreach ($file in Get-ChildItem $bucket -Filter '*.json') {
  $manifest = Get-Content -LiteralPath $file.FullName -Raw | ConvertFrom-Json
  $checkver = $manifest.checkver
  if ($checkver -is [pscustomobject]) {
    Assert-True ([string]$checkver.url -notlike 'https://api.github.com/*') "$($file.Name) must use checkver.github for GitHub API requests."
    if ($checkver.script) {
      $count++
      $code = $checkver.script -join "`n"
      $null = [scriptblock]::Create($code)
      Assert-True ($code.Contains('CHECKVER_FAILURES') -and $code.Contains('catch {') -and $code.Contains('$ErrorActionPreference = ''Stop''')) "$($file.Name) must record and isolate checkver failures."
      if ($code.Contains('https://api.github.com/')) {
        Assert-True ($code.Contains('Get-GitHubToken') -and $code.Contains('GitHub API authentication is required') -and $code.Contains('-Headers $headers -MaximumRedirection 0')) "$($file.Name) must require credentials and prevent anonymous API redirects."
      }
    }
  }
  Assert-HashMode $manifest.autoupdate $file.Name
}

$oldFailures = $env:CHECKVER_FAILURES
$log = Join-Path ([IO.Path]::GetTempPath()) ('checkver-test-' + [guid]::NewGuid() + '.txt')
$env:CHECKVER_FAILURES = $log
$script:fakeToken = 'test-token'
$script:apiCalls = 0
$script:failApi = $true

function Get-GitHubToken { $script:fakeToken }
function Invoke-WebRequest {
  param($Uri, [switch] $UseBasicParsing)
  Assert-True ($Uri -like 'https://releasenotes.secondlife.com/*') 'Unexpected web request.'
  [pscustomobject]@{ Content = 'https://github.com/secondlife/viewer/compare/old...Second_Life_Release%23test-tag' }
}
function Invoke-RestMethod {
  [CmdletBinding()]
  param($Uri, $Headers, $MaximumRedirection)
  Assert-True ($Uri -like 'https://api.github.com/repos/secondlife/viewer/*') 'Unexpected API request.'
  Assert-True ($Headers.Authorization -ceq 'Bearer test-token' -and $MaximumRedirection -eq 0) 'Missing authentication or redirect protection.'
  $script:apiCalls++
  if ($script:failApi) { Write-Error 'Simulated HTTP 403'; return }
  [pscustomobject]@{ draft = $false; prerelease = $false; assets = @([pscustomobject]@{ name = 'Second_Life_26_5_1_123_x86_64_Portable.zip'; digest = 'sha256:' + ('a' * 64) }) }
}

function Get-CheckverScript([string] $Name) {
  $manifest = Get-Content -LiteralPath (Join-Path $bucket "$Name.json") -Raw | ConvertFrom-Json
  [scriptblock]::Create($manifest.checkver.script -join "`n")
}

try {
  $page = '>26.5.1.123</a> - Default </li>'
  $stable = Get-CheckverScript 'Second-Life-Viewer'
  $output = @(Invoke-Command $stable -WarningAction SilentlyContinue)
  Assert-True ($output.Count -eq 0 -and $script:apiCalls -eq 1) 'HTTP failure must not emit a version.'
  Assert-True ((Get-Content $log -Raw).Contains('Second-Life-Viewer: Simulated HTTP 403')) 'HTTP failure was not recorded.'

  $script:fakeToken = ''
  $output = @(Invoke-Command $stable -WarningAction SilentlyContinue)
  Assert-True ($output.Count -eq 0 -and $script:apiCalls -eq 1) 'A missing token must not make an API request.'
  Assert-True ((Get-Content $log -Raw).Contains('GitHub API authentication is required.')) 'Missing token was not recorded.'

  $script:fakeToken = 'test-token'
  $script:failApi = $false
  $output = @(Invoke-Command $stable -WarningAction SilentlyContinue)
  Assert-True ($output.Count -eq 1 -and $output[0] -ceq '26.5.1.123 Second_Life_Release%23test-tag Second_Life_26_5_1_123_x86_64_Portable.zip') 'Successful version resolution changed.'

  $before = (Get-Content $log).Count
  $output = @(Invoke-Command (Get-CheckverScript 'Second-Life-Viewer-RC') -WarningAction SilentlyContinue)
  Assert-True ($output.Count -eq 0 -and (Get-Content $log).Count -eq $before) 'No newer prerelease is not a request failure.'

  $page = '{"tag_name":"v3.5.13"}'
  $output = @(Invoke-Command (Get-CheckverScript 'Americas-Launcher') -WarningAction SilentlyContinue)
  Assert-True ($output.Count -eq 1 -and $output[0] -ceq $page) 'The raw API response must remain available to the original regex.'

  $page = $null
  $output = @(Invoke-Command (Get-CheckverScript 'MeshMonitor') -WarningAction SilentlyContinue)
  Assert-True ($output.Count -eq 0 -and (Get-Content $log -Raw).Contains('MeshMonitor: The upstream checkver page could not be retrieved.')) 'A failed page fetch must be recorded.'
} finally {
  $env:CHECKVER_FAILURES = $oldFailures
  Remove-Item -LiteralPath $log -Force -ErrorAction SilentlyContinue
}
# Check the local maintenance guard without real credentials or a Scoop installation.
$fakeScoop = Join-Path ([IO.Path]::GetTempPath()) ('checkver-auth-' + [guid]::NewGuid())
$names = 'SCOOP_GH_TOKEN', 'GH_TOKEN', 'GITHUB_TOKEN'
$savedTokens = @{}
foreach ($name in $names) { $savedTokens[$name] = [Environment]::GetEnvironmentVariable($name, 'Process') }
try {
  $null = New-Item -ItemType Directory -Path (Join-Path $fakeScoop 'lib') -Force
  Set-Content -LiteralPath (Join-Path $fakeScoop 'lib/core.ps1') '# Stub'
  Set-Content -LiteralPath (Join-Path $fakeScoop 'lib/download.ps1') 'function Get-GitHubToken { return $null }'
  foreach ($name in $names) { [Environment]::SetEnvironmentVariable($name, $null, 'Process') }
  $rejected = $false
  try { & (Join-Path $PSScriptRoot 'Assert-GitHubAuthentication.ps1') -ScoopHome $fakeScoop } catch {
    $rejected = $_.Exception.Message -like '*authentication is required*'
  }
  Assert-True $rejected 'The local maintenance command must reject a missing token.'
  $env:GITHUB_TOKEN = 'fake-env-token'
  & (Join-Path $PSScriptRoot 'Assert-GitHubAuthentication.ps1') -ScoopHome $fakeScoop
  $env:GITHUB_TOKEN = $null
  Set-Content -LiteralPath (Join-Path $fakeScoop 'lib/download.ps1') 'function Get-GitHubToken { return "fake-config-token" }'
  & (Join-Path $PSScriptRoot 'Assert-GitHubAuthentication.ps1') -ScoopHome $fakeScoop
} finally {
  foreach ($name in $names) { [Environment]::SetEnvironmentVariable($name, $savedTokens[$name], 'Process') }
  Remove-Item -Recurse -Force -LiteralPath $fakeScoop -ErrorAction SilentlyContinue
}
Write-Host "Validated $count checkver scripts and offline authentication/failure scenarios."
