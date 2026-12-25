param(
    # overwrite upstream param
    [String]$upstream = "ges4/bucket:main"
)

if (!$env:SCOOP_HOME) { $env:SCOOP_HOME = Convert-Path (scoop prefix scoop) }
try { & (Join-Path $PSScriptRoot 'Assert-GitHubAuthentication.ps1') -ScoopHome $env:SCOOP_HOME } catch { throw }
$autopr = "$env:SCOOP_HOME/bin/auto-pr.ps1"
$dir = "$PSScriptRoot/../bucket" # checks the parent dir
& $autopr -Dir $dir -Upstream $Upstream @Args
