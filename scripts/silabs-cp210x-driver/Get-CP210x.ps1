<#
.SYNOPSIS
  Downloads and validates the official Silicon Labs CP210x driver ZIP.
.DESCRIPTION
  Install mode requires a pinned SHA-256 and exact INF version; Check mode
  only reports a candidate from the vendor API and ZIP. Neither mode runs
  vendor executables or scripts. PnPUtil is invoked separately by Scoop.
  Use an explicit trusted curl-impersonate executable, not Windows curl.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [string] $CurlPath,
  [ValidateSet('Check', 'Install')]
  [string] $Action = 'Check',
  [string] $Destination,
  [string] $Version,
  [ValidatePattern('^[0-9a-fA-F]{64}$')]
  [string] $Sha256
)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $CurlPath -PathType Leaf)) {
  throw 'curl-impersonate.exe was not found. Install the trusted Scoop package first.'
}
$CurlPath = (Get-Item -LiteralPath $CurlPath).FullName
if ($Action -eq 'Install' -and (-not $Destination -or -not $Version -or -not $Sha256)) {
  throw 'Install requires a destination, an exact INF version and a pinned SHA-256.'
}
$vendorPath = '/documents/public/software/CP210x_Universal_Windows_Driver.zip'
$vendorUrl = 'https://www.silabs.com' + $vendorPath
$apiUrl = 'https://www.silabs.com/sl/search/softwaredocumentsearchquery.json/ct-software/ct-software_cmsis-packs/soft-drivers_vcp-drivers.json'

function Save-VendorFile([string] $Url, [string] $File) {
  # -q must be first: never load a user curl config during a driver install.
  # Keep TLS verification enabled; allow only HTTPS, including redirects.
  & $CurlPath -q --compressed --impersonate firefox160 --fail --location --silent --show-error --proto '=https' --proto-redir '=https' --connect-timeout 15 --max-time 120 --max-filesize 10485760 --output $File -- $Url
  if ($LASTEXITCODE -ne 0) { throw "Silicon Labs download failed (curl exit code $LASTEXITCODE)." }
  if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { throw 'The downloaded file is missing.' }
}

$base = if ($Action -eq 'Install') { (Get-Item -LiteralPath $Destination).FullName } else { [IO.Path]::GetTempPath() }
$stage = Join-Path $base ('cp210x-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $stage
try {
  $apiVersion = $null
  if ($Action -eq 'Check') {
    $metadataFile = Join-Path $stage 'metadata.json'
    Save-VendorFile $apiUrl $metadataFile
    $metadata = Get-Content -LiteralPath $metadataFile -Raw | ConvertFrom-Json
    $items = @($metadata.'content-type:software' | Where-Object {
      $_.name -eq 'CP210x Universal Windows Driver' -and $_.sourceType -eq 'DAM' -and $_.externalPath -eq $vendorPath
    })
    if ($items.Count -ne 1 -or $items[0].version -notmatch '^\d+\.\d+\.\d+$') {
      throw 'The vendor API did not return exactly one expected driver record.'
    }
    $apiVersion = [string] $items[0].version
  }

  $zip = Join-Path $stage 'CP210x_Universal_Windows_Driver.zip'
  Save-VendorFile $vendorUrl $zip
  $actual = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($Action -eq 'Install' -and $actual -ne $Sha256) {
    throw "CP210x SHA-256 mismatch. Expected $Sha256; received $actual. Nothing was installed."
  }

  # In Check mode read only the required small ZIP entries, not the whole
  # unpinned payload. In Install mode the complete archive has matched the pin.
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $archive = [IO.Compression.ZipFile]::OpenRead($zip)
  $catalog = Join-Path $stage 'silabser.cat'
  try {
    $infEntries = @($archive.Entries | Where-Object FullName -CEQ 'silabser.inf')
    $catEntries = @($archive.Entries | Where-Object FullName -CEQ 'silabser.cat')
    if ($infEntries.Count -ne 1 -or $catEntries.Count -ne 1 -or
        $infEntries[0].Length -gt 1MB -or $catEntries[0].Length -gt 1MB) {
      throw 'The expected root INF and catalogue are missing, ambiguous or too large.'
    }
    $reader = [IO.StreamReader]::new($infEntries[0].Open())
    try { $inf = $reader.ReadToEnd() } finally { $reader.Dispose() }
    [IO.Compression.ZipFileExtensions]::ExtractToFile($catEntries[0], $catalog, $false)
    foreach ($arch in 'x86', 'x64', 'arm', 'arm64') {
      if (-not $archive.GetEntry("$arch/silabser.sys")) { throw "The $arch driver is missing." }
    }
  } finally { $archive.Dispose() }

  $match = [regex]::Match($inf, '(?im)^[ \t]*DriverVer[ \t]*=[ \t]*[^,\r\n]+,[ \t]*(\d+\.\d+\.\d+\.\d+)[ \t]*\r?$')
  if (-not $match.Success -or $inf -notmatch '(?im)^[ \t]*CatalogFile[ \t]*=[ \t]*silabser\.cat[ \t]*\r?$' -or
      $inf -notmatch '(?i)USB\\VID_10C4&PID_EA60') {
    throw 'The expected CP210x INF metadata or CP2102 hardware ID is missing.'
  }
  $infVersion = $match.Groups[1].Value
  if ($Action -eq 'Install' -and $infVersion -ne $Version) { throw "Unexpected INF version $infVersion; expected $Version." }
  if ($Action -eq 'Check' -and ($infVersion -replace '\.\d+$', '') -ne $apiVersion) {
    throw "Vendor API version $apiVersion and INF version $infVersion disagree."
  }

  $signature = Get-AuthenticodeSignature -LiteralPath $catalog
  if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch '(?i)^CN=Microsoft Windows Hardware Compatibility Publisher(?:,|$)') {
    throw "The driver catalogue did not pass the expected Microsoft signature check ($($signature.Status))."
  }

  if ($Action -eq 'Install') {
    Expand-Archive -LiteralPath $zip -DestinationPath $Destination -Force
    if (-not (Test-Path -LiteralPath (Join-Path $Destination 'silabser.inf') -PathType Leaf)) {
      throw 'The verified driver failed to extract.'
    }
  }
  [pscustomobject]@{
    VendorVersion = $apiVersion
    DriverVersion = $infVersion
    SHA256        = $actual
    Bytes         = (Get-Item -LiteralPath $zip).Length
    CatalogStatus = [string] $signature.Status
  }
} finally {
  Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
}
