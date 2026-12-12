<#
.SYNOPSIS
  Extract the official cosmocc ZIP without requiring Windows symlink privileges.

.DESCRIPTION
  The archive contains POSIX symlinks, including compiler aliases and headers.
  Read the ZIP's Unix mode bits, extract regular files first, then materialise
  links to their regular-file targets. Keep the original APE names and add
  private Windows executable aliases. No upstream executable is run here.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [string] $Archive,
  [Parameter(Mandatory)] [string] $Destination
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = [IO.Path]::GetFullPath($Destination).TrimEnd('\', '/')
$prefix = $root + [IO.Path]::DirectorySeparatorChar
if ($root.Contains(' ')) {
  throw 'The upstream compiler requires a Scoop installation path without spaces.'
}
if (-not (Test-Path -LiteralPath $Archive -PathType Leaf)) {
  throw 'The verified cosmocc ZIP is missing.'
}

function Get-SafePath([string] $Base, [string] $Relative) {
  if ([string]::IsNullOrWhiteSpace($Relative) -or [IO.Path]::IsPathRooted($Relative) -or
      $Relative.Contains(':') -or $Relative.Contains('\')) {
    throw 'The ZIP contains an invalid relative path.'
  }
  $path = [IO.Path]::GetFullPath([IO.Path]::Combine($Base, $Relative))
  if (-not $path.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'An archive path or link target escapes the installation directory.'
  }
  return $path
}

function New-FileAlias([string] $Path, [string] $Target) {
  if (Test-Path -LiteralPath $Path) {
    throw 'A generated file alias would overwrite another entry.'
  }
  try {
    New-Item -ItemType HardLink -Path $Path -Target $Target -ErrorAction Stop | Out-Null
  } catch {
    if (Test-Path -LiteralPath $Path) { throw }
    [IO.File]::Copy($Target, $Path, $false)
  }
}

$links = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::OrdinalIgnoreCase)
$entries = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
$regular = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
$zip = [IO.Compression.ZipFile]::OpenRead($Archive)
try {
  foreach ($entry in $zip.Entries) {
    if ($entry.FullName -match '(^|/)\.\.?(/|$)') {
      throw 'The ZIP contains a dot or parent-directory entry.'
    }
    $path = Get-SafePath $root $entry.FullName.TrimEnd('/')
    if (-not $entries.Add($path)) { throw 'Duplicate archive entry (case-insensitive).' }
    $mode = ($entry.ExternalAttributes -shr 16) -band 0xF000
    if ($entry.FullName.EndsWith('/')) {
      if ($mode -eq 0xA000) { throw 'Directory symlinks are not supported.' }
      [IO.Directory]::CreateDirectory($path) | Out-Null
      continue
    }
    if (Test-Path -LiteralPath $path) { throw 'Archive entry would overwrite an existing file.' }
    $parent = [IO.Path]::GetDirectoryName($path)
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    if ($mode -eq 0xA000) {
      if ($entry.Length -gt 4096) { throw 'An archive symlink has an unexpectedly long target.' }
      $reader = [IO.StreamReader]::new($entry.Open(), [Text.Encoding]::UTF8)
      try { $target = $reader.ReadToEnd() } finally { $reader.Dispose() }
      $links.Add($path, (Get-SafePath $parent $target))
    } elseif ($mode -in @(0, 0x8000)) {
      [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $path, $false)
      [void] $regular.Add($path)
    } else {
      throw 'Unsupported special file in cosmocc archive.'
    }
  }
} finally {
  $zip.Dispose()
}

# Resolve link chains against the archive itself, not arbitrary pre-existing files.
foreach ($path in @($links.Keys)) {
  $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
  $target = $links[$path]
  while ($links.ContainsKey($target)) {
    if (-not $seen.Add($target)) { throw 'Cyclic archive symlink.' }
    $target = $links[$target]
  }
  if (-not $regular.Contains($target)) { throw 'An archive symlink target is not a regular file.' }
  New-FileAlias $path $target
}

# APE executables ship without a Windows executable suffix, or with .ape.
# Keep the original names for upstream scripts and add .com and .exe aliases
# for native process creation and Git Bash. These remain inside this package.
foreach ($file in @(Get-ChildItem -LiteralPath (Join-Path $root 'bin'), (Join-Path $root 'libexec') -File -Recurse)) {
  if ($file.Extension -notin @('', '.ape') -or $file.Length -lt 2) { continue }
  $stream = [IO.File]::OpenRead($file.FullName)
  try {
    $isPE = $stream.ReadByte() -eq 0x4D -and $stream.ReadByte() -eq 0x5A
  } finally { $stream.Dispose() }
  if (-not $isPE) { continue }
  $name = if ($file.Extension -eq '.ape') { [IO.Path]::Combine($file.DirectoryName, $file.BaseName) } else { $file.FullName }
  foreach ($suffix in @('.com', '.exe')) {
    $alias = $name + $suffix
    if (-not (Test-Path -LiteralPath $alias)) { New-FileAlias $alias $file.FullName }
  }
}

$required = @('bin/cosmocc', 'bin/cosmoc++', 'bin/cosmoar',
  'bin/cosmoranlib', 'bin/cosmoinstall', 'bin/cosmoaddr2line',
  'bin/x86_64-linux-cosmo-gcc', 'bin/aarch64-linux-cosmo-gcc',
  'include/stdio.h', 'include/libc/isystem/stdio.h')
foreach ($relative in $required) {
  if (-not (Test-Path -LiteralPath (Join-Path $root $relative) -PathType Leaf)) {
    throw 'The compiler archive is missing a required entry.'
  }
}
$utf8 = [Text.UTF8Encoding]::new($false)
$runner = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'run-cosmocc.sh'))
[IO.File]::WriteAllText((Join-Path $root 'run-cosmocc.sh'), ($runner -replace '\r\n', "`n"), $utf8)

# Invoke the Git installation belonging to the current Scoop root first.
# The alternative roots handle a dependency installed in the other scope.
$template = @'
@ECHO OFF
SETLOCAL
SET "GITROOT="
FOR %%G IN ("%~dp0..\..\Git\current" "%GIT_INSTALL_ROOT%" "%SCOOP%\apps\Git\current" "%SCOOP_GLOBAL%\apps\Git\current" "%USERPROFILE%\scoop\apps\Git\current" "%ProgramData%\scoop\apps\Git\current") DO (
  IF NOT DEFINED GITROOT IF EXIST "%%~fG\bin\bash.exe" SET "GITROOT=%%~fG"
)
IF NOT DEFINED GITROOT (
  ECHO Git Bash was not found. Install gesu/Git or repair the Git dependency. 1>&2
  EXIT /B 1
)
SET "PATH=%GITROOT%\usr\bin;%~dp0bin;%PATH%"
"%GITROOT%\bin\bash.exe" --noprofile --norc "%~dp0run-cosmocc.sh" __TOOL__ %*
EXIT /B %ERRORLEVEL%
'@
foreach ($command in @('cosmocc', 'cosmoc++', 'cosmoar', 'cosmoranlib', 'cosmoinstall', 'cosmoaddr2line')) {
  $content = ($template.Replace('__TOOL__', $command) -replace '\r?\n', "`r`n") + "`r`n"
  [IO.File]::WriteAllText((Join-Path $root "$command.cmd"), $content, $utf8)
}

$info = @'
@ECHO OFF
:: cosmocc: show the compiler version and common commands.
ECHO Cosmopolitan C/C++ toolchain
ECHO.
CALL "%~dp0cosmocc.cmd" --version
ECHO.
ECHO Examples:
ECHO   cosmocc -O2 -o hello.exe hello.c
ECHO   cosmoc++ -O2 -o hello.exe hello.cpp
ECHO   cosmocc --help
ECHO.
ECHO Use paths without spaces. Output is written to your working directory.
ECHO Update the toolchain with scoop update cosmocc.
PAUSE
'@
[IO.File]::WriteAllText((Join-Path $root 'cosmocc-info.cmd'), (($info -replace '\r?\n', "`r`n") + "`r`n"), $utf8)
Remove-Item -LiteralPath $Archive -Force
Write-Host "Restored $($links.Count) archive links."

