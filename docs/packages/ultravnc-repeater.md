# UltraVNC Repeater

| | |
|---|---|
| Manifest | [`bucket/UltraVNC-Repeater.json`](../../bucket/UltraVNC-Repeater.json) |
| Upstream | [uvnc.com](https://uvnc.com/) ([ultravnc/UltraVNC](https://github.com/ultravnc/UltraVNC), GPL-3.0-or-later) |
| Install | `scoop install gesu/UltraVNC-Repeater` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=UltraVNC-Repeater) (`unigetui://package?manager=scoop&source=gesu&id=UltraVNC-Repeater`) |

Standalone Windows relay from the same official x86/x64 ZIP as [Viewer](ultravnc-viewer.md) and [Server](ultravnc-server.md). Only repeater.exe is retained. The [project file](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/repeater.vcxproj) uses the static release C runtime; executable dependencies still need verification on Windows. The shortcut is *UltraVNC Repeater* and the unique shim is `ultravnc-repeater`. No file associations.

## Network exposure and first launch

This package is per-user and interactive only. It does not launch Repeater, register a service, create firewall rules or configure autostart. Do not use the upstream `-install` or `-service` options: the [source](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/gui.cpp) registers an automatic-start interactive SYSTEM service; that mode is not supported by this package.

**Before launching**, restrict inbound traffic to intended peers in Windows Firewall or an isolated test network. Upstream's relay defaults are TCP 5901 (viewer) and 5500 (server); the HTTP administration interface defaults to TCP 80 and may select another port if busy. The [relay listener](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/mode12_listener.cpp), [server listener](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/mode2_listener_server.cpp) and [web listener](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/webgui/webio.c) bind to INADDR_ANY. A localhost URL in the GUI is not a loopback-only binding. Do not expose the plain HTTP administration interface or an unrestricted relay to the internet. Prefer a private network or VPN; review access controls before allowing remote peers.

On first launch upstream [creates settings2.txt and a random 12-character administrator password](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/webgui/settings.c#L200-L264) and displays it once. Keep it private. Do not create a blank file or share the binary configuration; the password is written to it. The initial format is 3176 bytes (eight 32-bit integers, three 1024-byte fields, one 64-byte password field, two 32-bit integers), per the [writer](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/repeater/webgui/settings.c#L323-L362). The size guard rejects obvious truncation, not every malformed configuration.

## Data and updates

The program reads and writes data beside the executable: settings2.txt, comment.txt, server_access.txt, viewer_access.txt, connections.txt and numbered text logs. Standard Scoop file persistence would create a placeholder before first run, which prevents upstream's missing-file initialization. Instead the package copies top-level .txt and .log files into the usual Scoop persist directory during pre_uninstall, after checking the process and open files, and restores them in pre_install. No dummy settings file is generated. This is a snapshot on update/uninstall, not live persistence; a crash or manual deletion/cleanup of an active version can lose recent changes. Back up the live files yourself. Files in an older snapshot that are not in the live folder are retained; to intentionally reset a setting or log, remove its live and saved copies while Repeater is closed. `scoop uninstall -p UltraVNC-Repeater` purges the saved data.

Default live path: `%USERPROFILE%\scoop\apps\UltraVNC-Repeater\current`; saved data: `%USERPROFILE%\scoop\persist\UltraVNC-Repeater`. Protect both from other users. Do not upload settings or logs containing credentials or connection details.

Close the Repeater completely, including its tray process, before updating or uninstalling. A registered repeater_service, running Repeater or detected combined/standalone installation blocks a fresh installation; no existing service or data is taken over. Back up your previous copy and uninstall it before installing this one. Migration is manual: copy only desired configuration/data files from a trusted copy into the new app directory while it is closed. Review settings before starting.

## Verification

Same official release URL, maintainer-verified SHA-256 and version-check recipe as Viewer. The ZIP itself has not been uploaded for independent inspection, and the analysis environment cannot resolve uvnc.eu. Source review used a pinned upstream commit, not a verified reproducible build of the ZIP. Live checkver/autoupdate, VirusTotal, executable dependencies, first launch, snapshot restore, network restrictions and Windows installation/uninstallation remain untested. No independently verified mirror. Extras' combined ultravnc package retains repeater.exe in its extracted archive but does not expose a dedicated repeater shortcut or preserve these files.

[All packages](../../README.md#packages)
