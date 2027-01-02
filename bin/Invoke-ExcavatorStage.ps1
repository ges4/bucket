# Run the pinned upstream action unchanged, or one of the bucket's maintenance stages.
param(
  [Parameter(Mandatory)]
  [ValidateSet('Stock', 'Checksums', 'EOL', 'Prepare')]
  [string] $Stage
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

switch ($Stage) {
  'Stock' {
    if (!(Get-ChildItem ./bucket -File -Filter '*.json')) { Write-Host 'No stock manifests remain.'; return }
    if ([string]::IsNullOrWhiteSpace($env:GITHUB_TOKEN)) { throw 'GitHub API authentication is required.' }
    # Keep the action outside the bucket so it cannot enter a manifest commit.
    $source = Join-Path $env:RUNNER_TEMP 'excavator-upstream'
    $revision = '5bceeda181721d9d10a18fdcc3ddca6f33467ae6' # v3.0.0
    git init --quiet $source
    git -C $source fetch --quiet --depth=1 https://github.com/ScoopInstaller/GithubActions.git $revision
    git -C $source checkout --quiet --detach FETCH_HEAD
    if ((git -C $source rev-parse HEAD) -ne $revision) { throw 'Unexpected Excavator action revision.' }
    # Separate scope/process: the upstream action has its own error policy and exit code.
    $PSNativeCommandUseErrorActionPreference = $false
    & pwsh -NoProfile -NonInteractive -File (Join-Path $PSScriptRoot 'Invoke-StockExcavator.ps1') -ActionPath (Join-Path $source 'action.ps1')
    exit $LASTEXITCODE
  }
  'Prepare' {
    $names = if ($env:FORCE -eq 'true') {
      # Only manifests still visible after selection and Launcher processing are eligible.
      foreach ($file in Get-ChildItem ./bucket -File -Filter '*.json') {
        $manifest = Get-Content $file.FullName -Raw -Encoding utf8 | ConvertFrom-Json
        if ($manifest.checkver -and $manifest.autoupdate) { $file.BaseName }
      }
    } elseif (!$env:FORCE -or $env:FORCE -eq 'false') {
      ./bin/Test-Hashes.ps1 -Source Upstream -ListOnly
    } else {
      throw 'FORCE must be true or false. Supply manifest names in app.'
    }
    $names = @($names | Where-Object { $_ -notlike 'Launcher-*' } | Select-Object -Unique)
    Write-Host "Re-hashing $($names.Count): $($names -join ', ')"
    "SPECIAL_SNOWFLAKES=$($names -join ',')" | Out-File $env:GITHUB_ENV -Append -Encoding utf8
  }
  'Checksums' {
    $changed = @(git diff --name-only $env:EXCAVATOR_START HEAD -- bucket |
      Where-Object { $_ -like '*.json' -and (Test-Path $_) } |
      ForEach-Object { [IO.Path]::GetFileNameWithoutExtension($_) })
    if ($changed.Count -eq 0) { Write-Host 'No manifest changed.'; return }
    ./bin/Test-Hashes.ps1 -App $changed -UpdateSums
    if (-not (git status --porcelain -- SHA256SUMS SHA256SUMS.previous)) { Write-Host 'SHA256SUMS unchanged.'; return }
    git config user.name 'github-actions[bot]'
    git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
    git add SHA256SUMS SHA256SUMS.previous
    git commit -m '(chore): Update SHA256SUMS' -m "For: $($changed -join ', ')"
    git pull --rebase origin $env:GITHUB_REF_NAME
    git push origin "HEAD:$env:GITHUB_REF_NAME"
  }
  'EOL' {
    Import-Module (Join-Path $PSScriptRoot 'HttpRetry.psm1') -Scope Local
    if ([string]::IsNullOrWhiteSpace($env:SCOOP_GH_TOKEN)) { throw 'GitHub API authentication is required.' }
    $env:SCOOP_HOME = Convert-Path '..\scoop_core'
    $dryRun = $env:DRY_RUN -eq 'true'
    $changes = @(./bin/Watch-Tiers.ps1 -Check -Demote -OpenIssues:(-not $dryRun) -WhatIf:$dryRun)
    $changes | Format-Table -AutoSize -Wrap
    if ($dryRun -or -not (git status --porcelain -- update-tiers.json)) { return }
    git config user.name 'github-actions[bot]'
    git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
    $body = $changes | Where-Object Action -In 'promoted', 'demoted', 'dropped' | ForEach-Object { "- $($_.Name): $($_.Action), $($_.Detail)" }
    git add update-tiers.json
    git commit -m 'update-tiers.json: monthly EOL check' -m ($body -join "`n")
    git pull --rebase origin $env:GITHUB_REF_NAME
    git push origin "HEAD:$env:GITHUB_REF_NAME"
  }
}
