# Offline regression tests for the checkver source formats used by the bucket.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$oldFailures = $env:CHECKVER_FAILURES
$testFailures = Join-Path ([IO.Path]::GetTempPath()) ('checkver-sources-' + [guid]::NewGuid() + '.txt')
$env:CHECKVER_FAILURES = $testFailures

function Invoke-WebRequest {
  param($Uri, [switch] $UseBasicParsing, [string] $OutFile)
  if ($Uri -eq 'https://pascalabc.net/downloads/PascalABCNETSetup.exe' -and $OutFile) {
    [IO.File]::WriteAllText($OutFile, 'fixture')
    return
  }
  $content = switch ($Uri) {
    'https://uvnc.com/downloads/ultravnc/175-ultravnc-1-8-3-2.html' { 'SHA256 hash of UltraVNC_1832.zip:<br />' + ('a' * 64) }
    'https://uvnc.eu/download/1800/' { '<a href="UltraVNC_1832.zip">UltraVNC_1832.zip</a>' }
    default { throw "Unexpected URL: $Uri" }
  }
  [pscustomobject]@{ Content = $content }
}

function Assert-Source([string] $Name, [string] $Page, [string] $Expected) {
  $m = Get-Content -LiteralPath (Join-Path $root "bucket/$Name.json") -Raw | ConvertFrom-Json
  $rule = $m.checkver
  $result = if ($rule.script) { @(Invoke-Command ([scriptblock]::Create($rule.script -join "`n"))) -join "`n" } else { $Page }
  if ($result -notmatch $rule.regex) { throw "$Name failed to match the supplied fixture: $result" }
  $latest = if ($Matches.version) { $Matches.version } else { $Matches[1] }
  if ($latest -cne $Expected) { throw "$Name expected $Expected, got $latest." }
}

function Release([string] $Tag, [string[]] $Assets, [bool] $Prerelease = $false) {
  [ordered]@{
    tag_name = $Tag
    draft = $false
    prerelease = $Prerelease
    assets = @($Assets | ForEach-Object { @{
      name = $_
      browser_download_url = "https://github.com/example/project/releases/download/$Tag/$_"
    } })
  }
}

try {
  Assert-Source 'auxtools' 'v4.1.7' '4.1.7'
  Assert-Source 'OpenSSH' '10.4.0.0p1-Preview' '10.4.0.0p1'
  Assert-Source 'OpenSSH' 'v9.8.3.0p2-Preview' '9.8.3.0p2'
  Assert-Source 'SpacemanDMM' 'suite-1.12' '1.12'
  Assert-Source 'StrongDMM' 'v2.18.0.alpha' '2.18.0.alpha'
  $cromite = Get-Content -LiteralPath (Join-Path $root 'bucket/Cromite.json') -Raw | ConvertFrom-Json
  $tag = 'v153.0.8010.37-11507ac1061b5ea227806f5e84db5a57df6ccf6a'
  Assert-Source 'Cromite' $tag '153.0.8010.37'
  if ($tag -notmatch $cromite.checkver.regex) { throw 'Cromite tag did not match.' }
  $download = $cromite.autoupdate.architecture.'64bit'.url.Replace('$version', $Matches[1]).Replace('$matchSha', $Matches.sha)
  if ($download -cne "https://github.com/uazo/cromite/releases/download/$tag/chrome-win.zip") { throw 'Cromite download URL did not preserve the release tag.' }

  # Authenticated GitHub checkver defaults to the JSON tag_name, not a release link.
  foreach ($file in Get-ChildItem -LiteralPath (Join-Path $root 'bucket') -Filter '*.json') {
    $rule = (Get-Content -LiteralPath $file.FullName -Raw | ConvertFrom-Json).checkver
    if ($rule.github -and !$rule.script -and !$rule.jsonpath -and !$rule.jp -and $rule.regex -like '*/releases/tag/*') {
      throw "$($file.Name) expects a release URL instead of the GitHub API tag."
    }
  }
  # The TrueConf download label includes the client version and distribution size.
  Assert-Source 'TrueConf' 'Version 8.5.6.81 (187.42 MB)' '8.5.6.81'
  Assert-Source 'TrueConf' 'Version&nbsp;<span>8.5.7.12</span> (187,42 MB)' '8.5.7.12'
  Assert-Source 'Dependency-Walker' 'Download Version 2.2</b><b><font size="2">.6000<font size="4"> for x86' '2.2.6000'

  foreach ($filename in @('Bambu_Studio_win-v02.09.02.65-20261207204539.zip', 'Bambu_Studio_v02.09.02.65-20261207204539.zip')) {
    $fixture = Release 'v02.09.02.65' @($filename, 'Bambu_Studio_v02.09.02.65.dmg')
    Assert-Source 'Bambu-Studio' ($fixture | ConvertTo-Json -Depth 6 -Compress) '02.09.02.65'
  }
  Assert-Source 'DismPP' ((Release 'v10.1.1002.2' @('Dism++10.1.1002.1B.zip')) | ConvertTo-Json -Depth 6 -Compress) '10.1.1002.1B'
  $releases = @(
    (Release 'dev-20261225-1200' @('soulshale-windows-x86_64.zip') $true)
    (Release 'v0.1.0-beta.39+mc26.4.1' @('soulshale-0.1.0-beta.39-mc26.4.1-windows-x86_64.exe') $true)
  )
  Assert-Source 'Soulshale' (ConvertTo-Json -InputObject $releases -Depth 6 -Compress) '0.1.0-beta.39'
  Assert-Source 'OpenClaw-Hub' ((Release 'v2026.12.16' @('OpenClawCompanion-Setup-x64.exe', 'OpenClawCompanion-Setup-arm64.exe')) | ConvertTo-Json -Depth 6 -Compress) '2026.12.16'
  $listing = '<p>Latest release version: UltraVNC 1.8.3.2<br /></p><a href="/downloads/ultravnc/173-ultravnc-1-8-3-5.html">dev</a><a href="/downloads/ultravnc/175-ultravnc-1-8-3-2.html">stable</a>'
  foreach ($name in @('UltraVNC-Server', 'UltraVNC-Viewer', 'UltraVNC-Repeater')) {
    Assert-Source $name $listing '1.8.3.2'
  }
  foreach ($name in @('UltraVNC-Server', 'UltraVNC-Viewer', 'UltraVNC-Repeater')) {
    $m = Get-Content -LiteralPath (Join-Path $root "bucket/$Name.json") -Raw | ConvertFrom-Json
    $pattern = $m.autoupdate.hash.regex.Replace('$cleanVersion', '1832').Replace('$sha256', '([a-f0-9]{64})')
    if (('SHA256 hash of UltraVNC_1832.zip:<br />' + ('a' * 64)) -notmatch $pattern) { throw "$Name failed to parse official ZIP checksum." }
  }

  # The installed Scoop helper may not be present on a maintenance runner.
  # Simulate the PATH fallback without downloading or executing an installer.
  $fake7z = Join-Path ([IO.Path]::GetTempPath()) ('checkver-7z-' + [guid]::NewGuid() + '.ps1')
  Set-Content -LiteralPath $fake7z -Value '$global:LASTEXITCODE = 0'
  try {
    & {
      function Get-HelperPath { param($Helper) return $null }
      function Get-Command {
        [CmdletBinding()]
        param($Name, $CommandType)
        if ($Name -ne '7z.exe') { throw "Unexpected command: $Name" }
        [pscustomobject]@{ Source = $fake7z }
      }
      function Get-Item {
        param($LiteralPath)
        if ($LiteralPath -notlike '*PascalABCNET.exe') { throw "Unexpected path: $LiteralPath" }
        [pscustomobject]@{ VersionInfo = [pscustomobject]@{ FileVersion = '4.2.0.3992' } }
      }
      Assert-Source 'PascalABCNET' '' '4.2.0.3992'
    }
  } finally { Remove-Item -LiteralPath $fake7z -ErrorAction SilentlyContinue }
  if (Test-Path -LiteralPath $testFailures) { throw 'A valid source was reported as skipped.' }

  # Both portable architectures must agree. Ignore setup files and repeated links.
  $x64 = 'https://dl.librewolf.net/librewolf/162.0.1-1/librewolf-162.0.1-1-windows-x86_64-portable.zip"'
  $arm = $x64.Replace('x86_64', 'arm64')
  $setup = $x64.Replace('portable.zip', 'setup.exe').Replace('162.0.1-1', '163.0-1')
  & {
    function Invoke-RestMethod {
      param($Uri, $TimeoutSec)
      if ($Uri -ne 'https://librewolf.dev/api/v1/repos/librewolf/bsys6/releases/latest') { throw "Unexpected URL: $Uri" }
      if (!$fixture) { throw 'Simulated HTTP 403' }
      return $fixture
    }
    $fixture = @{ tag_name = '162.0-2' }
    Assert-Source 'LibreWolf' "$setup $x64 $arm $arm" '162.0.1-1'
    Assert-Source 'LibreWolf' '' '162.0-2'
    $rule = (Get-Content (Join-Path $root 'bucket/LibreWolf.json') -Raw | ConvertFrom-Json).checkver
    $check = [scriptblock]::Create($rule.script -join "`n")
    foreach ($page in @($x64, "$x64 $($arm.Replace('162.0.1-1', '163.0-1'))", '', $setup)) {
      if ($page -eq $setup) { $fixture = $null }
      if (!$page) { $fixture = @{ tag_name = '163.0-1'; prerelease = $true } }
      $result = @(Invoke-Command $check -WarningAction SilentlyContinue)
      if ($result.Count -or !(Test-Path $testFailures) -or (Get-Content $testFailures -Raw) -notmatch '^LibreWolf:') {
        throw 'Invalid LibreWolf release was not isolated and recorded.'
      }
      if ($page -eq $setup -and (Get-Content $testFailures -Raw) -notmatch 'Simulated HTTP 403') {
        throw 'Missing LibreWolf API failure detail.'
      }
      Remove-Item -LiteralPath $testFailures
    }
  }

  # An unexpected release asset must fail visibly, not silently emit an invented URL.
  $m = Get-Content -LiteralPath (Join-Path $root 'bucket/Bambu-Studio.json') -Raw | ConvertFrom-Json
  $page = (Release 'v02.09.02.65' @('Bambu_Studio_v02.09.02.65.dmg')) | ConvertTo-Json -Depth 6 -Compress
  $result = @(Invoke-Command ([scriptblock]::Create($m.checkver.script -join "`n")) -WarningAction SilentlyContinue)
  if ($result.Count -or !(Test-Path -LiteralPath $testFailures) -or (Get-Content -LiteralPath $testFailures -Raw) -notmatch 'Bambu-Studio:') { throw 'Missing Windows asset was not isolated and recorded.' }
  Write-Host 'Validated checkver release selection, source parsing, and failure isolation.'
} finally {
  $env:CHECKVER_FAILURES = $oldFailures
  Remove-Item -LiteralPath $testFailures -ErrorAction SilentlyContinue
}
