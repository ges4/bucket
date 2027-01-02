#Requires -Version 5.1
<#
.SYNOPSIS
  Disables the scheduled application update check in verified SenseCAP ASAR files.
.DESCRIPTION
  Supports only the three explicitly reviewed ASAR hashes. Changes the single
  scheduled call in background.js without changing its size. Recomputes the
  single-block integrity metadata where present and verifies the complete result
  against the expected SHA-256 before writing anything. By default writes a
  separate .patched.verified file; -Apply replaces the original after verification.
  This is not a digital signature check or a guarantee of application safety.
.PARAMETER Path
  Path to an original resources/app.asar file.
.PARAMETER Apply
  Replace the original atomically instead of producing a separate test copy.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [Parameter(Mandatory)]
  [string] $Path,
  [switch] $Apply
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Get-BytesSha256([byte[]] $Bytes) {
  $algorithm = [Security.Cryptography.SHA256]::Create()
  try {
    [BitConverter]::ToString($algorithm.ComputeHash($Bytes)).Replace('-', '').ToLowerInvariant()
  } finally {
    $algorithm.Dispose()
  }
}

# Keep the original and expected patched hashes tied to the reviewed versions.
# New releases must be reviewed before adding another entry.
$profiles = @{
  '3cb49f525544d313ec5739821f93cf03d6be4485bd7aaf2fd5fbbc27fd839cb8' = @{
    Name = 'SenseCAP Node Configuration Tool 1.0.5'
    Size = 23043182
    Call = 'oe.checkForUpdatesAndNotify()'
    Timer = 'xe'
    Offset = 668347
    Patched = 'cdfe52de8387f4dbe61ed19260e7a45bbb636d7439851a1c4917eb18e5d8e888'
    Integrity = $false
  }
  '9c9605db82e102e16d32a7f0a9e246ed6294dfde560ac42772d90308b03785c7' = @{
    Name = 'SenseCAP One Configuration Tool 1.4.0'
    Size = 57251046
    Call = 'ae.checkForUpdatesAndNotify()'
    Timer = 'Ue'
    Patched = '7ef5dd897378b60ca325e1f8463d5732cb2401597480ea73937735bc48b5862e'
    Integrity = $true
    OriginalBackground = '42aa2052877e4d7678295707bdc4d609e96f45ae4993d23a877cbafdd8a0d72e'
    PatchedBackground = '26e594f38c07a4f779b104cd6e01212340a3b41f025cb7c4ae290a787d2e62df'
  }
  '6e34fb3994a828bfa452b263479d546cf8c39e7c2e1b816e82f53f53ba65739d' = @{
    Name = 'Sensor Hub Configuration Tool NG 2.0.6'
    Size = 34074573
    Call = 'ue.checkForUpdatesAndNotify()'
    Timer = 'We'
    Offset = 731951
    Patched = '8ee38d040ea87976656a97f5ffd1ff059d83a5119eb7bfc33ca8553977078964'
    Integrity = $false
  }
}

$item = Get-Item -LiteralPath $Path
if ($item.PSIsContainer -or $item.Name -cne 'app.asar') {
  throw 'Expected an original app.asar file.'
}
$source = $item.FullName
$bytes = [IO.File]::ReadAllBytes($source)
$originalHash = Get-BytesSha256 $bytes
if (!$profiles.ContainsKey($originalHash)) {
  throw "Unreviewed ASAR SHA256: $originalHash. No changes written."
}
$patchProfile = $profiles[$originalHash]
if ($bytes.Length -ne $patchProfile.Size) { throw 'Unexpected ASAR size.' }

# Chromium Pickle header: size of header pickle, JSON length, JSON, file data.
$headerSize = [long] [BitConverter]::ToUInt32($bytes, 4)
$jsonSize = [int] [BitConverter]::ToUInt32($bytes, 12)
$dataOffset = 8 + $headerSize
if ($jsonSize -le 0 -or 16L + $jsonSize -gt $dataOffset -or $dataOffset -gt $bytes.Length) {
  throw 'Invalid ASAR header boundaries.'
}
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$latin1 = [Text.Encoding]::GetEncoding(28591)
$json = $utf8.GetString($bytes, 16, $jsonSize)
$header = ConvertFrom-Json -InputObject $json
$entryProperty = $header.files.PSObject.Properties['background.js']
if (!$entryProperty) { throw 'Missing background.js entry.' }
$entry = $entryProperty.Value
if ($entry.PSObject.Properties['unpacked'] -and $entry.unpacked) {
  throw 'Unexpected unpacked background.js.'
}
$offset = $dataOffset + [long] $entry.offset
$size = [int] $entry.size
if ($offset -lt $dataOffset -or $size -le 0 -or $offset + $size -gt $bytes.Length) {
  throw 'Invalid background.js boundaries.'
}
$background = New-Object byte[] $size
[Array]::Copy($bytes, $offset, $background, 0, $size)
$oldBackgroundHash = Get-BytesSha256 $background

$hasIntegrity = $null -ne $entry.PSObject.Properties['integrity']
if ($hasIntegrity -ne $patchProfile.Integrity) { throw 'Unexpected integrity metadata.' }
if ($patchProfile.Integrity) {
  $integrity = $entry.integrity
  if ($oldBackgroundHash -cne $patchProfile.OriginalBackground -or
      $integrity.algorithm -cne 'SHA256' -or
      $integrity.hash -cne $oldBackgroundHash -or
      @($integrity.blocks).Count -ne 1 -or
      $integrity.blocks[0] -cne $oldBackgroundHash -or
      $size -gt $integrity.blockSize) {
    throw 'Original background.js integrity verification failed.'
  }
} elseif ($json -match '"integrity"\s*:') {
  throw 'Unexpected integrity metadata elsewhere in the archive.'
}

# Match the scheduled application updater call, not its definition or firmware logic.
$pattern = '(?<=setTimeout\(\(\)=>\{)' + [regex]::Escape($patchProfile.Call) +
  '(?=,' + [regex]::Escape($patchProfile.Timer) + '=null\},1e4\))'
$matchesFound = [regex]::Matches($latin1.GetString($background), $pattern)
if ($matchesFound.Count -ne 1) {
  throw "Expected exactly one updater call in background.js; found $($matchesFound.Count)."
}
$hit = $matchesFound[0]
if ($patchProfile.ContainsKey('Offset') -and $offset + $hit.Index -ne $patchProfile.Offset) {
  throw 'Unexpected absolute updater call offset.'
}
$patch = [Text.Encoding]::ASCII.GetBytes('void 0'.PadRight($hit.Length))
[Array]::Copy($patch, 0, $background, $hit.Index, $hit.Length)
$newBackgroundHash = Get-BytesSha256 $background

if ($patchProfile.Integrity) {
  if ($newBackgroundHash -cne $patchProfile.PatchedBackground) {
    throw 'Unexpected patched background.js hash.'
  }
  if ([regex]::Matches($json, [regex]::Escape($oldBackgroundHash)).Count -ne 2) {
    throw 'Unexpected number of integrity hash entries.'
  }
  $newJson = $json.Replace($oldBackgroundHash, $newBackgroundHash)
  $newHeader = $utf8.GetBytes($newJson)
  if ($newHeader.Length -ne $jsonSize) { throw 'ASAR header size changed.' }
  $verified = (ConvertFrom-Json -InputObject $newJson).files.PSObject.Properties['background.js'].Value.integrity
  if ($verified.hash -cne $newBackgroundHash -or $verified.blocks[0] -cne $newBackgroundHash) {
    throw 'Patched integrity verification failed.'
  }
  [Array]::Copy($newHeader, 0, $bytes, 16, $jsonSize)
}
[Array]::Copy($background, 0, $bytes, $offset, $size)
$patchedHash = Get-BytesSha256 $bytes
if ($patchedHash -cne $patchProfile.Patched) {
  throw "Unexpected patched ASAR SHA256: $patchedHash. No changes written."
}

$destination = if ($Apply) { $source } else { "$source.patched.verified" }
if (!$Apply -and (Test-Path -LiteralPath $destination)) {
  throw 'Verified test output already exists. Move it away before retrying.'
}
if (!$PSCmdlet.ShouldProcess($patchProfile.Name, 'Write verified ASAR patch')) { return }

# Write to a sibling temporary file first; never write a partial ASAR in place.
$temp = "$source.$([guid]::NewGuid().ToString('N')).tmp"
try {
  [IO.File]::WriteAllBytes($temp, $bytes)
  if ((Get-FileHash -LiteralPath $temp -Algorithm SHA256).Hash -ne $patchProfile.Patched) {
    throw 'Temporary ASAR hash verification failed.'
  }
  if ((Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash -ne $originalHash) {
    throw 'Original ASAR changed during patching.'
  }
  if ($Apply) {
    [IO.File]::Replace($temp, $source, $null)
  } else {
    [IO.File]::Move($temp, $destination)
  }
} finally {
  if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) }
}

[PSCustomObject]@{
  Package = $patchProfile.Name
  OriginalHash = $originalHash
  PatchedHash = $patchedHash
  Size = $bytes.Length
  Integrity = if ($patchProfile.Integrity) { 'Recomputed and verified' } else { 'Not present' }
  Applied = [bool] $Apply
}
