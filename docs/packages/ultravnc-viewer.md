# UltraVNC Viewer

| | |
|---|---|
| Manifest | [`bucket/UltraVNC-Viewer.json`](../../bucket/UltraVNC-Viewer.json) |
| Upstream | [uvnc.com](https://uvnc.com/) ([ultravnc/UltraVNC](https://github.com/ultravnc/UltraVNC), GPL-3.0-or-later) |
| Install | `scoop install gesu/UltraVNC-Viewer` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=UltraVNC-Viewer) (`unigetui://package?manager=scoop&source=gesu&id=UltraVNC-Viewer`) |

Standalone Windows VNC viewer, built from the official combined [1.8.3.2 ZIP](https://sc.uvnc.com/downloads/ultravnc/175-ultravnc-1-8-3-2.html). It extracts the native x64 or x86 folder; there is no native ARM64 build in that archive. The viewer, its matching SecureVNCPlugin and viewer language DLLs remain. Server/repeater binaries, server-only DLLs and virtual display driver files are removed from the extracted copy. The archive does not contain UVNC_Launch.exe. No installer is run, no driver, service or firewall rule is registered, and no process starts during installation.

The Start menu shortcut is *UltraVNC Viewer*. Use the unique command `ultravnc-viewer` rather than the generic `vncviewer` shim. Connect only to trusted servers with authenticated encryption; listen mode is opt-in in the app.

## Settings and migration

The [Viewer source](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/vncviewer/VNCOptions.cpp#L259-L295) opens or creates `options.vnc` alongside its executable when writable, falling back to the user's AppData if that fails. The package creates the empty INI-style file before Scoop persists it. In a normal user installation it lives in `%USERPROFILE%\scoop\persist\UltraVNC-Viewer\options.vnc`. Read-only global installations may instead use `%APPDATA%\UltraVNC\options.vnc`.

Per-host configuration files live in `%APPDATA%\UltraVNC` ([source](https://github.com/ultravnc/UltraVNC/blob/c757708e83b6c8249a1cdc9b9c0427c4e72f1c21/vncviewer/sessiondialogLoadSave.cpp#L691-L723)) and are not managed or deleted by Scoop. A separate installed viewer may share them. No existing default options file is imported automatically; if moving from another copy, back up its settings and copy the desired options.vnc into persist while both viewers are closed. The install warns about registered standalone copies or Extras' combined package; coexistence is allowed because no service, generic shim or default association is taken over.

## File associations

Optional *Open with* registration for `.vnc` connection files uses upstream's `-config "%1"` command. It adds a package-specific ProgID without changing the existing default.

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\UltraVNC-Viewer\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\UltraVNC-Viewer\current\install-associations.reg"
```

Uninstall removes the package's own ProgID and OpenWith entry only. For a global install use the corresponding path in %ProgramData% from an elevated shell.

## Updates and checks

The maintainer downloaded the official ZIP from uvnc.eu and listed it with tar; the SHA-256 exactly matches the official release page. The measured archive size is 17,283,281 bytes (the release page lists 17,239,681 bytes). The archive itself was not uploaded, so the binaries and their signatures have not been independently inspected. No independent mirror verified. The version check reads the stable release from the official downloads page, verifies the ZIP entry in the public uvnc.eu download directory and finds its SHA-256 on the matching release page. Autoupdate takes the hash from that release page. On 25 December 2026 the official page, directory listing and published SHA-256 were retrieved and the checkver parser matched 1.8.3.2 against those responses. The full Windows Excavator update, VirusTotal, installation and registry/persist behavior remain unverified.

[Extras' ultravnc](https://github.com/ScoopInstaller/Extras/blob/master/bucket/ultravnc.json) was at 1.8.2.4 when compared. It installs viewer and server together with generic shims; this package separates the viewer, keeps only its settings and has a unique shim and optional association. The other roles remain in TODO pending review.

[All packages](../../README.md#packages)
