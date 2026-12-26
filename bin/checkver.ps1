if (!$env:SCOOP_HOME) { $env:SCOOP_HOME = Convert-Path (scoop prefix scoop) }
try { & (Join-Path $PSScriptRoot 'Assert-GitHubAuthentication.ps1') -ScoopHome $env:SCOOP_HOME } catch { throw }
Import-Module (Join-Path $PSScriptRoot 'HttpRetry.psm1') -Scope Local -ErrorAction Stop
$checkver = "$env:SCOOP_HOME/bin/checkver.ps1"
$dir = "$PSScriptRoot/../bucket" # checks the parent dir
& $checkver -Dir $dir @Args
