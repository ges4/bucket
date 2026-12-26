Describe 'Checkver safety' {
  It 'isolates failures and requires authenticated GitHub API requests' {
    { & (Join-Path $PSScriptRoot 'bin/Test-CheckverSafety.ps1') } | Should -Not -Throw
  }
  It 'retries temporary HTTP errors within the retry budget' {
    { & (Join-Path $PSScriptRoot 'bin/Test-HttpRetry.ps1') } | Should -Not -Throw
  }
  It 'selects the intended release and handles source formats' {
    { & (Join-Path $PSScriptRoot 'bin/Test-CheckverSources.ps1') } | Should -Not -Throw
  }
}
