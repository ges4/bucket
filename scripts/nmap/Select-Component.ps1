param(
  [Parameter(Mandatory)][string]$Directory,
  [Parameter(Mandatory)][ValidateSet('Nmap-CLI','Ncat','Nping','Ndiff','Zenmap')][string]$Component,
  [Parameter(Mandatory)][string]$Action
)

# Only prune a version directory containing a complete extracted distribution.
$folder = Get-Item -LiteralPath $Directory -ErrorAction Stop
if ($folder.Parent.Name -ne $Component -or $folder.Name -notmatch '^\d+(\.\d+)+$' -or ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
  throw "Unexpected Scoop directory: $Directory"
}
foreach ($entry in 'nmap.exe','ncat.exe','nping.exe','ndiff.py','zenmap\bin\pythonw.exe') {
  if (!(Test-Path -LiteralPath (Join-Path $Directory $entry) -PathType Leaf)) {
    throw "Incomplete Nmap distribution: $entry"
  }
}

# A pre-split Scoop install owns the same shims and shortcuts.
$old = Join-Path (Split-Path (Split-Path $Directory -Parent) -Parent) 'Nmap\current\nmap.exe'
if (Test-Path -LiteralPath $old) {
  throw 'Remove the old Scoop bundle with scoop uninstall Nmap before installing the split packages. Keep Npcap.'
}
if ($Action -eq 'install') {
  $roots = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall'
  $copy = Get-ChildItem $roots -ErrorAction SilentlyContinue | Get-ItemProperty -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match '^Nmap( |$)' } | Select-Object -First 1
  if ($copy) {
    if ($env:GESU_ALLOW_EXISTING -ne '1') {
      throw 'Nmap is installed outside Scoop. Remove it in Settings > Apps and keep Npcap. To keep both copies, see docs/migrating.md.'
    }
    Write-Warning 'The system PATH may select the standalone Nmap tools first.'
  }
}

# Keep the selected NSIS section, legal notices and shared native libraries.
$files = @{
  'Nmap-CLI' = @('nmap.exe','nmap-*','nmap.xsl','nmap_performance.reg','nse_main.lua','nselib','scripts','*.dll')
  Ncat = @('ncat.exe','ca-bundle.crt','*.dll')
  Nping = @('nping.exe','*.dll')
  Ndiff = @('ndiff.py','NDIFF_README')
  Zenmap = @('zenmap','ZENMAP_README','COPYING_HIGWIDGETS','icon1.ico')
}
$keep = $files[$Component] + @('LICENSE','licenses','3rd-party-licenses.txt','CHANGELOG','README-WIN32')
foreach ($item in (Get-ChildItem -LiteralPath $Directory -Force -ErrorAction Stop)) {
  if (!($keep | Where-Object { $item.Name -like $_ })) {
    Remove-Item -LiteralPath $item.FullName -Recurse -Force -ErrorAction Stop
  }
}
$required = @{
  'Nmap-CLI' = @('nmap.exe','nmap-services','scripts','nselib')
  Ncat = @('ncat.exe','ca-bundle.crt')
  Nping = @('nping.exe')
  Ndiff = @('ndiff.py')
  Zenmap = @('zenmap\bin\pythonw.exe')
}
foreach ($file in $required[$Component]) {
  if (!(Test-Path -LiteralPath (Join-Path $Directory $file))) { throw "Missing $Component file: $file" }
}
if ($Component -eq 'Zenmap') { return }

# Use the Python 3 shim instead of looking for Zenmap's private interpreter.
if ($Component -eq 'Ndiff') {
  $wrapper = @('@ECHO OFF','python3.exe "%~dp0ndiff.py" %*','EXIT /B %ERRORLEVEL%')
  [IO.File]::WriteAllLines((Join-Path $Directory 'ndiff.bat'), [string[]]$wrapper)
}
$name = if ($Component -eq 'Nmap-CLI') { 'Nmap' } else { $Component }
$target = if ($Component -eq 'Ndiff') { 'ndiff.bat' } else { "$name.exe" }
$help = @('@ECHO OFF',"ECHO $name command line help",('CALL "%~dp0' + $target + '" -h'),'PAUSE')
[IO.File]::WriteAllLines((Join-Path $Directory "$name-help.cmd"), [string[]]$help)
