# UltraVNC Server

| | |
|---|---|
| Manifest | [`bucket/UltraVNC-Server.json`](../../bucket/UltraVNC-Server.json) |
| Upstream | [uvnc.com](https://uvnc.com/) ([ultravnc/UltraVNC](https://github.com/ultravnc/UltraVNC), GPL-3.0-or-later) |
| Install | `scoop install -g gesu/UltraVNC-Server` (elevated shell) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=UltraVNC-Server) (`unigetui://package?manager=scoop&source=gesu&id=UltraVNC-Server`) |

Remote desktop server from the same official x86/x64 ZIP as [UltraVNC Viewer](ultravnc-viewer.md). The package retains WinVNC, capture engine, authentication and hook DLLs, server languages and the matching SecureVNCPlugin. Viewer and repeater binaries and optional virtual display driver files are removed. No installer is run; no driver, firewall exception, service, scheduled task or startup entry is created. There are no file associations for the server role.

## First use

On a fresh install the package supplies an INI with VNC, HTTP and TLS listeners disabled, authentication required, loopback-only mode selected and file transfer disabled. No default password is installed. These settings are derived from the [upstream SettingsManager source](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/winvnc/winvnc/SettingsManager.cpp#L301-L355), not a runtime test of the release binary.

Open *UltraVNC Server - Settings* as administrator. Configure strong authentication and authenticated encryption, verify the intended network interface/port and only then enable the appropriate listener. Use a private VPN or restricted LAN and firewall rules limited to the intended peers. Do not expose VNC directly to the public internet. The *UltraVNC Server* shortcut or the unique command `ultravnc-server` launches the server when deliberately invoked. Configuration and listener behavior should be checked in a test VM before deploying.

## Configuration and migration

The empty `ultravnc.portable` marker beside WinVNC selects the application-folder INI in both [interactive mode](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/winvnc/winvnc/winvnc.cpp#L320-L339) and [service mode](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/winvnc/winvnc/UltraVNCService.cpp#L150-L175). Scoop persists `ultravnc.ini` (default global path `%ProgramData%\scoop\persist\UltraVNC-Server\ultravnc.ini`). Treat this file as sensitive: it contains authentication configuration. Existing persisted settings survive updates and reinstall; secure defaults are for a fresh configuration only.

A registered standalone/combined server, running WinVNC or an existing service blocks installation; no takeover switch is provided. Back up the standalone server configuration before removing it. Nothing is imported automatically from ProgramData, LocalAppData or another install folder. Review any copied settings before enabling a listener. Viewer and Repeater are separate roles and use different configuration files.

## Optional service (manual, not registered by Scoop)

The source registers `uvnc_service` with `winvnc.exe -service` as LocalSystem; its own `-install` command chooses automatic startup and an executable path determined at runtime ([source](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/winvnc/winvnc/UltraVNCService.cpp#L330-L350)). Do not use that command on this Scoop copy.

Service mode is optional and is not yet validated on Windows for this package. Before registering any SYSTEM service, verify that the global Scoop root, apps and persist trees, current junction, executable, DLLs and persisted INI can be modified or replaced only by trusted administrators and SYSTEM, including all parent directories and junction targets. A global install alone is not proof of safe ACLs. If this cannot be ensured, do not register the service. Configure authentication and encryption first.

For a standard secured global Scoop installation, from an elevated PowerShell, check that no other `uvnc_service` exists and use the exact stable current path (adjust for a custom secured Scoop global directory):

```powershell
$exe = Join-Path $env:ProgramData 'scoop\apps\UltraVNC-Server\current\winvnc.exe'
if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Server executable not found' }
if (Get-Service uvnc_service -ErrorAction SilentlyContinue) { throw 'Service already exists' }
New-Service -Name uvnc_service -BinaryPathName ('"' + $exe + '" -service') -StartupType Manual -DependsOn Tcpip
```

This registers but does not start the service. Verify the configuration, access controls and firewall before manually starting it. Do not change the service to automatic startup until it has been tested. Stop the service and close WinVNC before updating or uninstalling:

```powershell
Stop-Service uvnc_service
scoop update -g UltraVNC-Server
```

Only the exact package-owned service path is stopped/removed by the hooks; a foreign registration is not taken over. Updates leave the service stopped and retain registration pointing through current; a real uninstall removes that registration. If the service was manually registered with a different path inside the package, remove it manually before proceeding. No driver installation or removal is handled by this package.

## Updates and checks

Same release archive, SHA-256, version-check recipe and update URL as Viewer. The maintainer's download hash matches the official release page; its listing confirms the files. The archive has not been uploaded for independent binary or signature inspection. The analysis environment cannot resolve uvnc.eu. Source review used a pinned upstream commit, not a verified reproducible build of the ZIP. Live checkver/autoupdate, VirusTotal, Windows install, persisted INI behavior, secure ACLs, listeners and service lifecycle remain untested. No independently verified mirror.

[Extras' ultravnc](https://github.com/ScoopInstaller/Extras/blob/master/bucket/ultravnc.json) combines viewer and server and provides generic shims. This package separates the server, uses a dedicated shim and portable configuration marker, and does not automatically register or activate a service or driver.

[All packages](../../README.md#packages)
