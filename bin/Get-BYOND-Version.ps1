<#
.SYNOPSIS
  Resolves a BYOND build through the two official hosts for Scoop checkver.
.DESCRIPTION
  The stable channel uses the first line of version.txt; Beta uses the last.
  Fixed older series use their own build directory. Never return an older build.
  Third-party archives are not authoritative for an unknown release.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidatePattern('^BYOND-(\d{3}|Beta)$')] [string] $App,
  [Parameter(Mandatory)] [ValidatePattern('^\d{3}\.\d{4}$')] [string] $CurrentVersion,
  [Parameter(Mandatory)] [PSObject] $Manifest,
  [switch] $ProbeCurrent
)

$ErrorActionPreference = 'Stop'
$hosts = @('www.byond.com', 'secure.byond.com')
$series = $App.Substring(6)
$errors = @()

# The Scoop manifest schema validates autoupdate.url as a URI. A
# placeholder in the host is invalid. The checkver script shares the manifest
# object with Invoke-AutoUpdate; set a concrete, allowlisted host on that object.
function Write-Build([string] $Version, [string] $DownloadHost) {
  if ($DownloadHost -notin $hosts) { throw 'Unexpected BYOND download host.' }
  $Manifest.autoupdate.url = 'https://' + $DownloadHost + '/download/build/$majorVersion/$version_byond.zip'
  "build $Version host $DownloadHost"
}

foreach ($source in $hosts) {
  try {
    $base = "https://$source/download"
    $build = $null
    if ($series -in '516', 'Beta') {
      $data = (Invoke-WebRequest -Uri "$base/version.txt" -UseBasicParsing -TimeoutSec 20).Content
      $versions = @($data -split '\r?\n' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
      if ($versions.Count -notin 1, 2 -or @($versions | Where-Object { $_ -notmatch '^\d{3}\.\d{4}$' }).Count) {
        throw 'Invalid version.txt response.'
      }
      if ($series -eq 'Beta') { $build = $versions[-1] }
      elseif ($versions[0].StartsWith("$series.")) { $build = $versions[0] }
      elseif ([int]($versions[0].Split('.')[0]) -le [int]$series) { throw 'Stable series not yet published.' }
      # After the stable channel moves on, this fixed series becomes historical.
    }
    if (-not $build) {
      $index = (Invoke-WebRequest -Uri "$base/build/$series/?C=N;O=D" -UseBasicParsing -TimeoutSec 20).Content
      $build = [regex]::Matches($index, "($series\.\d{4})_byond\.zip") |
        ForEach-Object { $_.Groups[1].Value } |
        Sort-Object { [version]$_ } -Descending | Select-Object -First 1
      if (-not $build) { throw "No ZIP builds found for $series." }
    }
    if ([version]$build -lt [version]$CurrentVersion) { throw "Stale build $build (current: $CurrentVersion)." }
    if ($build -eq $CurrentVersion -and -not $ProbeCurrent) {
      Write-Build $build $source
      return
    }

    # Check the new payload before handing the URL to Scoop. A ranged GET works
    # even when HEAD is disabled. A server ignoring Range may return the full ZIP.
    $major = $build.Split('.')[0]
    foreach ($downloadHost in $hosts) {
      try {
        $url = "https://$downloadHost/download/build/$major/$($build)_byond.zip"
        $response = Invoke-WebRequest -Uri $url -Headers @{ Range = 'bytes=0-3' } -UseBasicParsing -TimeoutSec 30
        $stream = $response.RawContentStream
        $stream.Position = 0
        if ($stream.ReadByte() -ne 80 -or $stream.ReadByte() -ne 75 -or $stream.ReadByte() -ne 3 -or $stream.ReadByte() -ne 4) {
          throw 'Response is not a ZIP.'
        }
        Write-Build $build $downloadHost
        return
      } catch {
        $errors += "$($downloadHost) payload: $($_.Exception.Message)"
      }
    }
    throw "No official ZIP available for $build."
  } catch {
    $errors += "$($source) metadata: $($_.Exception.Message)"
  }
}

$message = "$($App): checkver failed: $($errors -join '; ')"
Write-Warning $message
if ($env:CHECKVER_FAILURES) { Add-Content -LiteralPath $env:CHECKVER_FAILURES -Value $message -Encoding utf8 }
