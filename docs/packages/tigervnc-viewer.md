# TigerVNC Viewer

| | |
|---|---|
| Manifest | [`bucket/TigerVNC-Viewer.json`](../../bucket/TigerVNC-Viewer.json) |
| Upstream | [tigervnc.org](https://tigervnc.org/) ([TigerVNC/tigervnc](https://github.com/TigerVNC/tigervnc), GPL-2.0-or-later) |
| Install | `scoop install gesu/TigerVNC-Viewer` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=TigerVNC-Viewer) (`unigetui://package?manager=scoop&source=gesu&id=TigerVNC-Viewer`) |

Standalone VNC client for remote desktops. Upstream's [SourceForge release](https://sourceforge.net/projects/tigervnc/files/stable/1.16.2/) offers x64 and x86 EXEs, no native Windows ARM64 build. No installer is run and no service or firewall rule is registered. The Start menu shortcut is *TigerVNC Viewer*; the command is `tigervnc-viewer` to avoid taking the generic `vncviewer` shim from another VNC client. The Windows server is separate and upstream warns it is unmaintained; it is not included.

## Settings and file associations

Viewer settings and connection history are in `HKCU\Software\TigerVNC\vncviewer`; upstream also uses `%APPDATA%\TigerVNC` for user data. These are outside Scoop, survive updates and uninstallation and are shared with an upstream standalone copy. No files need to be moved into persist.

To add the viewer to *Open with* for `.tigervnc` connection configuration files, import the optional registry template (no default is changed).

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\TigerVNC-Viewer\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\TigerVNC-Viewer\current\install-associations.reg"
```

Uninstall removes only the package's own ProgID and OpenWith entry. For a global install use the corresponding path in %ProgramData% and an elevated shell.

## Updates and verification

`checkver` follows stable SourceForge releases. SourceForge itself selects download mirrors; no independently verified additional mirror is configured. Both supplied Viewer files match the SHA-1 recorded by [Extras](https://github.com/ScoopInstaller/Extras/blob/master/bucket/tigervnc-viewer.json) for 1.16.2. SHA-256 was computed from the original EXEs downloaded by the maintainer. Both PE digests, signed content, RSA signatures and RFC 3161 timestamp signatures were verified offline (signer Brian Hinz, 26 March 2026); full certificate trust, revocation and VirusTotal results were not verified. Windows installation, association import, update and uninstall have not been tested yet. The analysis environment could not resolve the download host independently.

Extras uses SHA-1 and supplies the generic `vncviewer` shim; this package uses SHA-256, a unique shim and optional file associations. Scoop ignores case, so uninstall the Extras copy before installing this one; registry settings remain. Prefer authenticated encrypted VNC connections and do not expose an unprotected VNC server to the internet.

[All packages](../../README.md#packages)
