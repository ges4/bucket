# The updater requires PowerShell 7. The parser tests still run on 5.1.
Describe 'Custom payload approval transaction' -Skip:($PSVersionTable.PSVersion.Major -lt 7) {
  BeforeAll {
    $script:sourceRoot = $PSScriptRoot
    $script:app = 'SiLabs-CP210x-Driver'
    $script:oldHash = 'b' * 64
    $script:newHash = 'c' * 64
    $script:otherHash = 'd' * 64

    function Set-TestCandidate([string] $Root, [string] $Version, [string] $Hash) {
      [pscustomobject]@{
        DriverVersion = $Version
        SHA256 = $Hash
        CatalogStatus = 'Valid'
      } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $Root 'bin\candidate.json') -Encoding utf8
    }

    function Get-TestSnapshot([string[]] $Paths) {
      # Compare file bytes, including formatting and line endings.
      ($Paths | ForEach-Object { (Get-FileHash -LiteralPath $_ -Algorithm SHA256).Hash }) -join '|'
    }
  }

  BeforeEach {
    # Never edit the checked-out bucket, access the network, or install drivers.
    $root = Join-Path $TestDrive ([guid]::NewGuid().ToString('N'))
    foreach ($subdir in 'bin', 'bucket', 'scripts\common') {
      $null = New-Item -ItemType Directory -Path (Join-Path $root $subdir) -Force
    }
    foreach ($relative in 'bin\Update-CustomDownload.ps1', 'bin\Test-Hashes.ps1', 'scripts\common\Custom-Download.ps1') {
      Copy-Item -LiteralPath (Join-Path $script:sourceRoot $relative) -Destination (Join-Path $root $relative)
    }
    # Replace only the live candidate probe in this private fixture.
    @'
param([string] $App)
if ($App -ne 'SiLabs-CP210x-Driver') { throw 'Unexpected fixture app.' }
Get-Content -LiteralPath (Join-Path $PSScriptRoot 'candidate.json') -Raw | ConvertFrom-Json
'@ | Set-Content -LiteralPath (Join-Path $root 'bin\Get-CustomDownloadCandidate.ps1') -Encoding utf8

    $manifestPath = Join-Path $root "bucket\$($script:app).json"
    $currentPath = Join-Path $root 'SHA256SUMS'
    $previousPath = Join-Path $root 'SHA256SUMS.previous'
    $paths = @($manifestPath, $currentPath, $previousPath)
    $updater = Join-Path $root 'bin\Update-CustomDownload.ps1'
    $url = 'https://example.com/driver.zip'
    $record = "gesu-download-v1|curl-impersonate|firefox160|$url|$script:oldHash|lookup-only"
    $manifest = [ordered]@{
      '##' = @('Keep this comment.', $record)
      version = '1.2.3.4'
      url = 'https://raw.githubusercontent.com/ges4/bucket/' + ('a' * 40) + '/LICENSE'
      hash = 'a' * 64
      notes = @('Keep these notes.')
    }
    $manifest | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $manifestPath -Encoding utf8
    $oldLine = "$script:oldHash  $($script:app)@1.2.3.4/driver.zip"
    $otherLine = "$script:otherHash  Other@2.0/other.zip"
    $otherPreviousLine = "$script:otherHash  Other@1.0/other.zip"
    [IO.File]::WriteAllText($currentPath, ($oldLine + [char]10 + $otherLine + [char]10))
    [IO.File]::WriteAllText($previousPath, ($otherPreviousLine + [char]10))
    $before = Get-TestSnapshot $paths
  }

  It 'leaves all three files byte-identical when the digest is already current' {
    Set-TestCandidate $root '1.2.3.4' $script:oldHash
    & $updater -App $script:app -ApproveSha256 $script:oldHash
    Get-TestSnapshot $paths | Should -BeExactly $before
  }

  It 'rejects a candidate different from the explicitly approved digest' {
    Set-TestCandidate $root '1.2.3.5' $script:newHash
    { & $updater -App $script:app -ApproveSha256 $script:oldHash } |
      Should -Throw '*does not match the reviewed SHA-256*'
    Get-TestSnapshot $paths | Should -BeExactly $before
  }

  It 'rejects a downgrade even with an approved digest' {
    Set-TestCandidate $root '1.2.3.3' $script:newHash
    { & $updater -App $script:app -ApproveSha256 $script:newHash } |
      Should -Throw '*Refusing a driver downgrade*'
    Get-TestSnapshot $paths | Should -BeExactly $before
  }

  It 'requires explicit same-version replacement approval' {
    Set-TestCandidate $root '1.2.3.4' $script:newHash
    { & $updater -App $script:app -ApproveSha256 $script:newHash } |
      Should -Throw '*Same-version replacement requires review*'
    Get-TestSnapshot $paths | Should -BeExactly $before
  }

  It 'updates the real payload pin and version while preserving other manifest fields and index history' {
    Set-TestCandidate $root '1.2.3.5' $script:newHash
    & $updater -App $script:app -ApproveSha256 $script:newHash
    $updated = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
    $updated.version | Should -BeExactly '1.2.3.5'
    $updated.'##'[0] | Should -BeExactly 'Keep this comment.'
    $updated.'##'[1] | Should -BeExactly "gesu-download-v1|curl-impersonate|firefox160|$url|$script:newHash|lookup-only"
    $updated.url | Should -BeExactly $manifest.url
    $updated.hash | Should -BeExactly $manifest.hash
    $updated.notes[0] | Should -BeExactly 'Keep these notes.'
    $current = @(Get-Content -LiteralPath $currentPath)
    $previous = @(Get-Content -LiteralPath $previousPath)
    $current.Count | Should -Be 2
    ($current -contains "$script:newHash  $($script:app)@1.2.3.5/driver.zip") | Should -BeTrue
    ($current -contains $otherLine) | Should -BeTrue
    $previous.Count | Should -Be 2
    ($previous -contains $oldLine) | Should -BeTrue
    ($previous -contains $otherPreviousLine) | Should -BeTrue
  }

  It 'records an approved same-version replacement and retains the former digest' {
    Set-TestCandidate $root '1.2.3.4' $script:newHash
    & $updater -App $script:app -ApproveSha256 $script:newHash -AllowSameVersion
    $updated = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
    $updated.version | Should -BeExactly '1.2.3.4'
    $updated.'##'[1] | Should -BeExactly "gesu-download-v1|curl-impersonate|firefox160|$url|$script:newHash|lookup-only"
    (@(Get-Content -LiteralPath $currentPath) -contains "$script:newHash  $($script:app)@1.2.3.4/driver.zip") | Should -BeTrue
    (@(Get-Content -LiteralPath $previousPath) -contains $oldLine) | Should -BeTrue
  }

  It 'restores every file when index rebuilding fails after partial writes' {
    Set-TestCandidate $root '1.2.3.5' $script:newHash
    @'
param([string[]] $App, [switch] $UpdateSums)
$root = Split-Path $PSScriptRoot -Parent
[IO.File]::WriteAllText((Join-Path $root 'SHA256SUMS'), 'partial current write')
[IO.File]::WriteAllText((Join-Path $root 'SHA256SUMS.previous'), 'partial previous write')
throw 'Simulated index rebuild failure.'
'@ | Set-Content -LiteralPath (Join-Path $root 'bin\Test-Hashes.ps1') -Encoding utf8
    { & $updater -App $script:app -ApproveSha256 $script:newHash } |
      Should -Throw '*Simulated index rebuild failure*'
    Get-TestSnapshot $paths | Should -BeExactly $before
  }

  It 'restores every file when the rebuilt index silently omits the approved payload' {
    Set-TestCandidate $root '1.2.3.5' $script:newHash
    @'
param([string[]] $App, [switch] $UpdateSums)
$root = Split-Path $PSScriptRoot -Parent
[IO.File]::WriteAllText((Join-Path $root 'SHA256SUMS'), '')
[IO.File]::WriteAllText((Join-Path $root 'SHA256SUMS.previous'), '')
'@ | Set-Content -LiteralPath (Join-Path $root 'bin\Test-Hashes.ps1') -Encoding utf8
    { & $updater -App $script:app -ApproveSha256 $script:newHash } |
      Should -Throw '*not written to SHA256SUMS*'
    Get-TestSnapshot $paths | Should -BeExactly $before
  }
}
