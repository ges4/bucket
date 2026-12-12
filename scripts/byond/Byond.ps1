<#
.SYNOPSIS
  Shared install, update and uninstall steps for the BYOND packages of the gesu Scoop bucket
  (BYOND-512 to BYOND-516 and BYOND-Beta).

.DESCRIPTION
  BYOND keeps one user folder per Windows account (keys, pager settings, savefiles, the resource cache),
  named by the 'userpath' value under HKCU\Software\Dantom\BYOND, or Documents\BYOND without it. Every
  BYOND version reads the same value, so only one BYOND package can be installed at a time; this script
  holds the steps the packages share, and each manifest calls it from its hooks.

  Actions:
    Check      Before install: stops (an 'error' message) when another BYOND package of this bucket is
               installed, or when BYOND from upstream's installer is (an uninstall entry named BYOND),
               unless GESU_ALLOW_EXISTING is '1'. Warns about missing runtimes named by -Runtime.
    Migrate    Before install, per-user installs only: when the persisted user folder is still empty, copies
               the current user folder into it, without the resource cache. The source is, in this order,
               the folder 'userpath' names, the persisted folder of another BYOND package (the newest), or
               Documents\BYOND. Nothing is moved or deleted.
    Register   After install, per-user installs only: points 'userpath' to the persisted user folder and
               remembers a previous value in previous-userpath.txt next to it.
    Templates  After install: writes the optional file association templates (install-associations.reg and
               uninstall-associations.reg) into the version folder, pointed at 'current', for HKLM when
               -Global is set.
    Unregister On uninstall: restores the previous 'userpath', or removes the value, but only when it still
               points to this package's persisted folder.

  Every action returns PSCustomObject lines with Level ('info', 'warn' or 'error') and Text; the manifest
  prints them with Scoop's info, warn and error and stops on 'error'. The user profile path in messages is
  replaced with %USERPROFILE%.

.PARAMETER Action
  Check, Migrate, Register, Templates or Unregister.

.PARAMETER App
  The calling package, as Scoop's $app (for example 'BYOND-516').

.PARAMETER PersistDir
  The package's persist folder, as Scoop's $persist_dir. The user folder is its 'data' subfolder.

.PARAMETER AppsDir
  Scoop's apps folders to look for other BYOND packages in: "$scoopdir\apps" and "$globaldir\apps".

.PARAMETER Runtime
  Check only: runtimes this BYOND version needs: 'VC14' (Visual C++ v14, x86), 'D3DX9' (DirectX 9 extras,
  d3dx9_43.dll, x86) and 'WebView2'.

.PARAMETER Dir
  Templates only: the version folder, as Scoop's $dir.

.PARAMETER TemplateDir
  Templates only: the bucket's scripts\byond folder with the .reg templates.

.PARAMETER Global
  Set for 'scoop install -g'.

.EXAMPLE
  & .\scripts\byond\Byond.ps1 -Action Check -App BYOND-516 -AppsDir "$scoopdir\apps", "$globaldir\apps" -Runtime VC14, D3DX9, WebView2
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [ValidateSet('Check', 'Migrate', 'Register', 'Templates', 'Unregister')]
  [string] $Action,

  [Parameter(Mandatory)] [string] $App,

  [string] $PersistDir,

  [string[]] $AppsDir = @(),

  [ValidateSet('VC14', 'D3DX9', 'WebView2')]
  [string[]] $Runtime = @(),

  [string] $Dir,

  [string] $TemplateDir,

  [switch] $Global
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$RegistryKey = 'HKCU:\Software\Dantom\BYOND'
$ValueName = 'userpath'
$PreviousFile = 'previous-userpath.txt'
# The BYOND packages of this bucket; 'BYOND' itself is an alias with no files of its own.
$PackagePattern = '^BYOND-(\d{3}|Beta)$'

<#
.SYNOPSIS
  Returns one message line for the manifest, with the user profile path hidden.
#>
function New-Message([string] $Level, [string] $Text) {
  [pscustomobject]@{
    Level = $Level
    Text  = $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
  }
}

<#
.SYNOPSIS
  Returns the persisted user folder of this package.
#>
function Get-DataDir {
  if (-not $PersistDir) { throw 'PersistDir is required for this action.' }
  Join-Path $PersistDir 'data'
}

<#
.SYNOPSIS
  Returns the 'userpath' value, or $null when it is not set.
#>
function Get-UserPath {
  $item = Get-ItemProperty -LiteralPath $RegistryKey -Name $ValueName -ErrorAction SilentlyContinue
  if (-not $item) { return $null }
  $item.$ValueName
}

<#
.SYNOPSIS
  Tells whether two folder paths name the same folder, ignoring case and a trailing backslash.
#>
function Test-SamePath([string] $a, [string] $b) {
  if (-not $a -or -not $b) { return $false }
  $a.TrimEnd('\') -ieq $b.TrimEnd('\')
}

<#
.SYNOPSIS
  Tells whether a folder exists and holds at least one file or folder.
#>
function Test-HasContent([string] $path) {
  if (-not $path -or -not (Test-Path -LiteralPath $path -PathType Container)) { return $false }
  [bool] (Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue | Select-Object -First 1)
}

<#
.SYNOPSIS
  Returns the other BYOND packages of this bucket installed through Scoop, as 'name' or 'name (global)'.
#>
function Get-OtherPackage {
  foreach ($root in $AppsDir) {
    if (-not $root -or -not (Test-Path -LiteralPath $root)) { continue }
    $scope = if ($root -match '(?i)\\ProgramData\\') { ' (global)' } else { '' }
    Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue |
      Where-Object { $_.Name -match $PackagePattern -and $_.Name -ne $App } |
      Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'current\install.json') } |
      ForEach-Object { "$($_.Name)$scope" }
  }
}

<#
.SYNOPSIS
  Returns the folders that upstream's installer registered BYOND in, from its uninstall entries.
#>
function Get-StandaloneCopy {
  $keys = @(
    'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\BYOND',
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\BYOND',
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\BYOND'
  )
  foreach ($key in $keys) {
    $entry = Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue
    if (-not $entry) { continue }
    $location = if ($entry.PSObject.Properties['InstallLocation']) { $entry.InstallLocation } else { '' }
    if (-not $location) { $location = '(folder not recorded)' }
    "$location ($($key -replace '^HK(CU|LM):', 'HK$1'))"
  }
}

<#
.SYNOPSIS
  Returns a warning for each runtime in -Runtime that this machine lacks.
#>
function Get-RuntimeWarning {
  $wow = if ([Environment]::Is64BitOperatingSystem) { 'WOW6432Node\' } else { '' }
  $checks = @{
    VC14     = {
      $key = "HKLM:\SOFTWARE\${wow}Microsoft\VisualStudio\14.0\VC\Runtimes\X86"
      $item = Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue
      if ($item -and $item.PSObject.Properties['Installed'] -and $item.Installed -eq 1) { return $null }
      'The Visual C++ v14 runtime (x86) was not found; BYOND will not start without it: scoop install -g gesu/VCRedist-14'
    }
    D3DX9    = {
      $system = if ([Environment]::Is64BitOperatingSystem) { 'SysWOW64' } else { 'System32' }
      if (Test-Path -LiteralPath (Join-Path $env:SystemRoot "$system\d3dx9_43.dll")) { return $null }
      'The DirectX 9 extras (d3dx9_43.dll, x86) were not found; the map view needs them: scoop install -g gesu/DirectX-June2010'
    }
    WebView2 = {
      $client = 'Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}'
      $evergreen = foreach ($key in "HKLM:\SOFTWARE\${wow}$client", "HKCU:\Software\$client") {
        $item = Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue
        if ($item -and $item.PSObject.Properties['pv'] -and $item.pv -and $item.pv -ne '0.0.0.0') { $key }
      }
      $policy = foreach ($key in 'HKLM:\SOFTWARE\Policies\Microsoft\Edge\WebView2\BrowserExecutableFolder', 'HKCU:\Software\Policies\Microsoft\Edge\WebView2\BrowserExecutableFolder') {
        if (Get-Item -LiteralPath $key -ErrorAction SilentlyContinue) { $key }
      }
      if ($evergreen -or $policy -or $env:WEBVIEW2_BROWSER_EXECUTABLE_FOLDER) { return $null }
      'No WebView2 runtime was found; BYOND 516 draws its windows with it: scoop install -g gesu/WebView2-Runtime (or Microsoft''s Evergreen runtime)'
    }
  }
  foreach ($name in $Runtime) {
    $text = & $checks[$name]
    if ($text) { New-Message 'warn' $text }
  }
}

<#
.SYNOPSIS
  Check: stops on another BYOND copy and warns about missing runtimes.
#>
function Invoke-Check {
  $others = @(Get-OtherPackage)
  if ($others) {
    $list = $others -join ', '
    New-Message 'error' "$App conflicts with $list, which is installed: every BYOND version shares one user folder and the byond:// links, so this bucket installs one at a time. Run 'scoop uninstall $(($others -replace ' \(global\)$', '') -join ' ')' first (your user folder stays in persist and is copied over on the next install). Scoop has already downloaded and unpacked ${App}: run 'scoop uninstall $App' or simply install again, which cleans that up."
    return
  }
  $standalone = @(Get-StandaloneCopy)
  if ($standalone -and $env:GESU_ALLOW_EXISTING -ne '1') {
    New-Message 'error' "BYOND from upstream's installer is installed: $($standalone -join '; '). Both copies would answer byond:// links and share the user folder. Uninstall it in Settings > Apps (your user folder stays and is copied over), or run `$env:GESU_ALLOW_EXISTING = '1' to keep both copies. Scoop has already downloaded and unpacked ${App}: run 'scoop uninstall $App' or simply install again, which cleans that up."
    return
  }
  if ($standalone) {
    New-Message 'warn' "BYOND from upstream's installer stays installed (GESU_ALLOW_EXISTING): $($standalone -join '; '). Both copies use the user folder this package sets."
  }
  Get-RuntimeWarning
}

<#
.SYNOPSIS
  Returns the folder to copy the user folder from, or $null.
#>
function Get-MigrationSource([string] $dataDir) {
  $current = Get-UserPath
  if ($current -and -not (Test-SamePath $current $dataDir) -and (Test-HasContent $current)) { return $current }
  $persistRoot = Split-Path $PersistDir
  $other = Get-ChildItem -LiteralPath $persistRoot -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match $PackagePattern -and $_.Name -ne $App } |
    ForEach-Object { Get-Item -LiteralPath (Join-Path $_.FullName 'data') -ErrorAction SilentlyContinue } |
    Where-Object { Test-HasContent $_.FullName } |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1
  if ($other) { return $other.FullName }
  $documents = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'BYOND'
  if (Test-HasContent $documents) { return $documents }
  $null
}

<#
.SYNOPSIS
  Migrate: copies an existing user folder into the empty persisted one, without the resource cache.
#>
function Invoke-Migrate {
  if ($Global) { return }
  $dataDir = Get-DataDir
  if (Test-HasContent $dataDir) { return }
  $source = Get-MigrationSource $dataDir
  if (-not $source) { return }
  New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
  # The cache holds downloaded game resources: often gigabytes, and BYOND downloads it again.
  Get-ChildItem -LiteralPath $source -Force | Where-Object Name -ne 'cache' |
    Copy-Item -Destination $dataDir -Recurse -Force
  New-Message 'info' "Copied the BYOND user folder from '$source' into '$dataDir' (without its cache). The original is left in place; delete it once this copy works."
}

<#
.SYNOPSIS
  Register: points 'userpath' to the persisted user folder.
#>
function Invoke-Register {
  if ($Global) {
    New-Message 'warn' "Installed globally: 'userpath' is per user and was not changed, so each account keeps its own user folder (Documents\BYOND by default)."
    return
  }
  $dataDir = Get-DataDir
  New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
  $current = Get-UserPath
  # 'scoop update' keeps the same persist folder: nothing to change or report.
  if (Test-SamePath $current $dataDir) { return }
  $previousPath = Join-Path $PersistDir $PreviousFile
  if ($current -and -not (Test-SamePath $current $dataDir) -and -not (Test-Path -LiteralPath $previousPath)) {
    [IO.File]::WriteAllText($previousPath, $current)
  }
  New-Item -Path $RegistryKey -Force | Out-Null
  New-ItemProperty -LiteralPath $RegistryKey -Name $ValueName -Value $dataDir -PropertyType String -Force | Out-Null
  New-Message 'info' "BYOND's user folder is now '$dataDir' (HKCU\Software\Dantom\BYOND, userpath)."
}

<#
.SYNOPSIS
  Templates: writes the optional association files into the version folder.
#>
function Invoke-Templates {
  if (-not $Dir -or -not $TemplateDir) { throw 'Dir and TemplateDir are required for Templates.' }
  if (-not (Test-Path -LiteralPath $TemplateDir -PathType Container)) {
    New-Message 'warn' "Registry templates not found in '$TemplateDir', the file associations are unavailable."
    return
  }
  # 'current', not the version folder, so the entries survive 'scoop update' and 'scoop cleanup'.
  $appDir = (Join-Path (Split-Path $Dir) 'current') -replace '\\', '\\'
  Get-ChildItem -LiteralPath $TemplateDir -Filter '*.reg' -File | ForEach-Object {
    $content = Get-Content -LiteralPath $_.FullName -Encoding utf8
    if ($Global) { $content = $content -replace 'HKEY_CURRENT_USER', 'HKEY_LOCAL_MACHINE' }
    $content -replace '\{\{app_dir\}\}', $appDir | Set-Content -LiteralPath (Join-Path $Dir $_.Name) -Encoding unicode
  }
}

<#
.SYNOPSIS
  Unregister: restores or removes 'userpath' when it still points to this package.
#>
function Invoke-Unregister {
  if ($Global) { return }
  $dataDir = Get-DataDir
  if (-not (Test-SamePath (Get-UserPath) $dataDir)) { return }
  $previousPath = Join-Path $PersistDir $PreviousFile
  $previous = if (Test-Path -LiteralPath $previousPath) { (Get-Content -LiteralPath $previousPath -Raw).Trim() } else { '' }
  if ($previous -and (Test-Path -LiteralPath $previous -PathType Container)) {
    Set-ItemProperty -LiteralPath $RegistryKey -Name $ValueName -Value $previous
    New-Message 'info' "BYOND's user folder points back to '$previous'. Your data stays in '$dataDir' until 'scoop uninstall -p'."
    return
  }
  Remove-ItemProperty -LiteralPath $RegistryKey -Name $ValueName -ErrorAction SilentlyContinue
  New-Message 'info' "Removed BYOND's userpath value (BYOND falls back to Documents\BYOND). Your data stays in '$dataDir' until 'scoop uninstall -p'."
}

$actions = @{
  Check      = { Invoke-Check }
  Migrate    = { Invoke-Migrate }
  Register   = { Invoke-Register }
  Templates  = { Invoke-Templates }
  Unregister = { Invoke-Unregister }
}
& $actions[$Action]
