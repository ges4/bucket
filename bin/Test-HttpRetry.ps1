# Exercise the retry policy without public network requests.
$ErrorActionPreference = 'Stop'
class BucketTestHttpException : System.Exception {
  [object] $Response
  BucketTestHttpException([int] $Code, [hashtable] $Headers) : base("HTTP $Code") {
    $this.Response = [pscustomobject]@{ StatusCode = $Code; Headers = $Headers }
  }
}
$module = Import-Module (Join-Path $PSScriptRoot 'HttpRetry.psm1') -Scope Local -PassThru -Force
try {
  & $module {
    function Test-Sequence([int[]] $Codes, [int[]] $Expected, [hashtable] $Headers = @{}, [bool] $Succeeds = $true) {
      $state = @{ Calls = 0; Delays = [System.Collections.Generic.List[int]]::new() }
      $failed = $false
      try {
        $value = Invoke-BucketHttpRetry -HostName 'example.invalid' -Sleep { param($delay) $state.Delays.Add($delay) } -Request {
          $state.Calls++
          if ($state.Calls -le $Codes.Count) { throw [BucketTestHttpException]::new($Codes[$state.Calls - 1], $Headers) }
          'success'
        }
      } catch {
        if ($_.Exception -isnot [BucketTestHttpException]) { throw }
        $failed = $true
      }
      if ($failed -eq $Succeeds -or (!$failed -and $value -cne 'success')) { throw 'Unexpected result.' }
      if ($state.Calls -ne ($Expected.Count + 1) -or ($state.Delays -join ',') -ne ($Expected -join ',')) { throw "Unexpected retry count or delays: $($state.Calls), $($state.Delays -join ',')" }
    }
    foreach ($code in 502, 503, 504) { Test-Sequence @($code, $code) @(2, 4) }
    Test-Sequence @(429) @(10)
    Test-Sequence @(429) @() @{'X-RateLimit-Remaining' = '0'; 'X-RateLimit-Reset' = [string]([DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 120)} $false
    Test-Sequence @(503) @(7) @{'Retry-After' = '7'}
    Test-Sequence @(503) @() @{'Retry-After' = '61'} $false
    Test-Sequence @(503) @() @{'Retry-After' = 'invalid'} $false
    Test-Sequence @(503, 503, 503) @(2, 4) @{} $false
    Test-Sequence @(503, 503) @(40) @{'Retry-After' = '40'} $false
    foreach ($code in 400, 401, 403, 404) { Test-Sequence @($code) @() @{} $false }
    Test-Sequence @() @()
  }
  # The proxy must be a function with the native command's parameters.
  foreach ($name in 'Invoke-WebRequest', 'Invoke-RestMethod') {
    $proxy = Get-Command $name
    $native = Get-Command "Microsoft.PowerShell.Utility\$name" -CommandType Cmdlet
    if ($proxy.ModuleName -ne 'HttpRetry' -or @($native.Parameters.Keys | Where-Object { !$proxy.Parameters.ContainsKey($_) }).Count) {
      throw "Incomplete proxy for $name."
    }
  }
} finally { Remove-Module $module }

# The process wrapper must preserve an explicit action exit code.
$savedExit = $global:LASTEXITCODE
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('excavator-action-' + [guid]::NewGuid() + '.ps1')
try {
  Set-Content -LiteralPath $fixture -Value "if ((Get-Command Invoke-WebRequest).ModuleName -ne 'HttpRetry') { exit 8 }; exit 7"
  $PSNativeCommandUseErrorActionPreference = $false
  $shell = (Get-Process -Id $PID).Path
  & $shell -NoProfile -NonInteractive -File (Join-Path $PSScriptRoot 'Invoke-StockExcavator.ps1') -ActionPath $fixture
  if ($LASTEXITCODE -ne 7) { throw "Unexpected stock action exit: $LASTEXITCODE" }
} finally {
  $global:LASTEXITCODE = $savedExit
  Remove-Item -LiteralPath $fixture -Force -ErrorAction SilentlyContinue
}
Write-Host 'Validated HTTP retry policy and stock action exit propagation.'
