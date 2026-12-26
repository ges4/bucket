# Retry metadata GET/HEAD requests only. Keep the native command and its credentials.
function Get-BucketHttpRetryDelay {
  param($Response, [int] $Attempt, [double] $Budget)
  if (!$Response -or [int]$Response.StatusCode -notin 429, 502, 503, 504) { return }
  $status = [int]$Response.StatusCode
  $delay = if ($status -eq 429) { 10 * [math]::Pow(2, $Attempt) } else { 2 * [math]::Pow(2, $Attempt) }
  $retryAfter = $null
  try {
    if ($Response.Headers.RetryAfter) { $retryAfter = [string]$Response.Headers.RetryAfter }
    else { $retryAfter = [string]$Response.Headers['Retry-After'] }
  } catch { }
  if ($retryAfter) {
    $seconds = 0L
    $date = [DateTimeOffset]::MinValue
    if ([long]::TryParse($retryAfter, [ref]$seconds) -and $seconds -ge 0) { $delay = $seconds }
    elseif ([DateTimeOffset]::TryParse($retryAfter, [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::AllowWhiteSpaces, [ref]$date)) {
      $delay = [math]::Ceiling(($date - [DateTimeOffset]::UtcNow).TotalSeconds)
    } else { return }
  }
  elseif ($status -eq 429) {
    # A primary API limit must not be retried before its advertised reset.
    $remaining = $null
    $reset = $null
    try {
      if ($Response.Headers.PSObject.Methods['TryGetValues']) {
        if ($Response.Headers.Contains('X-RateLimit-Remaining')) { $remaining = [string]($Response.Headers.GetValues('X-RateLimit-Remaining') | Select-Object -First 1) }
        if ($Response.Headers.Contains('X-RateLimit-Reset')) { $reset = [string]($Response.Headers.GetValues('X-RateLimit-Reset') | Select-Object -First 1) }
      } else {
        $remaining = [string]$Response.Headers['X-RateLimit-Remaining']
        $reset = [string]$Response.Headers['X-RateLimit-Reset']
      }
    } catch { }
    if ($remaining -eq '0') {
      $epoch = 0L
      if (![long]::TryParse($reset, [ref]$epoch)) { return }
      $delay = $epoch - [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    }
  }
  $delay = [math]::Max(1, $delay)
  # Never shorten an upstream Retry-After just to fit the budget.
  if ($delay -le $Budget) { return [int]$delay }
}

function Invoke-BucketHttpRetry {
  param([scriptblock] $Request, [string] $HostName, [scriptblock] $Sleep = { param($Seconds) Start-Sleep -Seconds $Seconds })
  $budget = 60
  for ($attempt = 0; $attempt -lt 3; $attempt++) {
    try { return & $Request } catch {
      $property = $_.Exception.PSObject.Properties['Response']
      $response = if ($property) { $property.Value }
      if (!$response -or $attempt -ge 2) { throw }
      $delay = Get-BucketHttpRetryDelay $response $attempt $budget
      if ($null -eq $delay) { throw }
      Write-Host "EXCAVATOR_HTTP_RETRY $HostName $([int]$response.StatusCode) $($attempt + 2)/3 ${delay}s"
      & $Sleep $delay
      $budget -= $delay
    }
  }
}

# Use parameter metadata from the installed PowerShell. Non-eligible requests
# are delegated via the normal steppable pipeline, preserving native behavior.
foreach ($name in 'Invoke-WebRequest', 'Invoke-RestMethod') {
  $native = Get-Command "Microsoft.PowerShell.Utility\$name" -CommandType Cmdlet
  $metadata = [System.Management.Automation.CommandMetadata]::new($native)
  $binding = [System.Management.Automation.ProxyCommand]::GetCmdletBindingAttribute($metadata)
  $parameters = [System.Management.Automation.ProxyCommand]::GetParamBlock($metadata)
  $body = @'
begin {
  $wrappedCmd = $ExecutionContext.InvokeCommand.GetCommand('Microsoft.PowerShell.Utility\__COMMAND__', [System.Management.Automation.CommandTypes]::Cmdlet)
  $retry = !$MyInvocation.ExpectingInput -and $Uri.Scheme -in 'http', 'https' -and !$PSBoundParameters.ContainsKey('CustomMethod') -and (!$PSBoundParameters.ContainsKey('Method') -or [string]$Method -in 'Default', 'Get', 'Head')
  foreach ($key in 'Body', 'InFile', 'OutFile', 'Resume', 'WebSession', 'SessionVariable', 'SkipHttpErrorCheck', 'MaximumRetryCount', 'FollowRelLink', 'OutVariable', 'PipelineVariable', 'ErrorVariable', 'ResponseHeadersVariable', 'StatusCodeVariable') {
    if ($PSBoundParameters.ContainsKey($key)) { $retry = $false }
  }
  if (!$retry) {
    if ($PSBoundParameters.ContainsKey('OutBuffer')) { $PSBoundParameters['OutBuffer'] = 1 }
    $scriptCmd = { & $wrappedCmd @PSBoundParameters }
    $steppablePipeline = $scriptCmd.GetSteppablePipeline($MyInvocation.CommandOrigin)
    $steppablePipeline.Begin($PSCmdlet)
  }
}
process {
  if ($retry) {
    $requestParameters = @{}
    foreach ($key in $PSBoundParameters.Keys) { $requestParameters[$key] = $PSBoundParameters[$key] }
    $requestParameters['ErrorAction'] = 'Stop'
    if ($wrappedCmd.Parameters.ContainsKey('ConnectionTimeoutSeconds')) {
      if (!$requestParameters.ContainsKey('ConnectionTimeoutSeconds')) { $requestParameters['ConnectionTimeoutSeconds'] = 30 }
      if ($wrappedCmd.Parameters.ContainsKey('OperationTimeoutSeconds') -and !$requestParameters.ContainsKey('OperationTimeoutSeconds')) { $requestParameters['OperationTimeoutSeconds'] = 30 }
    } elseif (!$requestParameters.ContainsKey('TimeoutSec')) { $requestParameters['TimeoutSec'] = 30 }
    Invoke-BucketHttpRetry -HostName $Uri.DnsSafeHost -Request { & $wrappedCmd @requestParameters }
  } else {
    $steppablePipeline.Process($_)
  }
}
end {
  if (!$retry) { $steppablePipeline.End() }
}
'@
  if ($PSVersionTable.PSVersion -ge [version]'7.3') {
    $body += "`n" + 'clean { if ($null -ne $steppablePipeline) { $steppablePipeline.Clean() } }'
  }
  $definition = "$binding`nparam($parameters)`n" + $body.Replace('__COMMAND__', $name)
  Set-Item -Path "Function:$name" -Value ($ExecutionContext.InvokeCommand.NewScriptBlock($definition))
}
Export-ModuleMember -Function Invoke-WebRequest, Invoke-RestMethod
