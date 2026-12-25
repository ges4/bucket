@ECHO OFF
:: Launch with the real Google ADB binary, not a Scoop shim.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Start-ADBExplorer.ps1"
IF ERRORLEVEL 1 PAUSE
