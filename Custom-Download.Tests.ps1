BeforeAll {
  . (Join-Path $PSScriptRoot 'scripts\common\Custom-Download.ps1')
  $script:placeholder = 'https://raw.githubusercontent.com/ges4/bucket/' + ('a' * 40) + '/LICENSE'
  $script:record = 'gesu-download-v1|curl-impersonate|firefox160|https://example.com/driver.zip|' + ('b' * 64) + '|lookup-only'
  function New-TestManifest([string] $Record = $script:record) {
    [pscustomobject]@{ version = '1.0'; url = $script:placeholder; hash = ('a' * 64); '##' = $Record }
  }
}

Describe 'Custom payload record' {
  It 'returns no payload for a normal manifest' {
    Get-CustomDownload ([pscustomobject]@{ url = 'https://example.com/a.zip'; hash = ('a' * 64) }) |
      Should -BeNullOrEmpty
  }
  It 'returns the real URL, hash and profile instead of the LICENSE pin' {
    $payload = Get-CustomDownload (New-TestManifest)
    $payload.Url | Should -BeExactly 'https://example.com/driver.zip'
    $payload.Hash | Should -BeExactly ('b' * 64)
    $payload.Profile | Should -BeExactly 'firefox160'
    $payload.Policy | Should -BeExactly 'lookup-only'
  }
  It 'rejects malformed or unsupported record versions' {
    { Get-CustomDownload (New-TestManifest 'gesu-download-v2|unknown') } | Should -Throw
  }
  It 'rejects HTTP URLs, query strings and embedded credentials' {
    foreach ($url in 'http://example.com/a.zip', 'https://example.com/a.zip?token=abc', 'https://user@example.com/a.zip') {
      $record = $script:record.Replace('https://example.com/driver.zip', $url)
      { Get-CustomDownload (New-TestManifest $record) } | Should -Throw
    }
  }
  It 'rejects duplicate records' {
    $manifest = New-TestManifest
    $manifest.'##' = @($script:record, $script:record)
    { Get-CustomDownload $manifest } | Should -Throw
  }
  It 'rejects an architecture-dependent placeholder' {
    $manifest = New-TestManifest
    $manifest | Add-Member -NotePropertyName architecture -NotePropertyValue @{}
    { Get-CustomDownload $manifest } | Should -Throw
  }
  It 'rejects an unpinned placeholder' {
    $manifest = New-TestManifest
    $manifest.url = 'https://example.com/LICENSE'
    { Get-CustomDownload $manifest } | Should -Throw
  }
}
