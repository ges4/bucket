# Firestorm Viewer

| | |
|---|---|
| Manifest | [`bucket/Firestorm-Viewer.json`](../../bucket/Firestorm-Viewer.json) |
| Upstream | [FirestormViewer/phoenix-firestorm](https://github.com/FirestormViewer/phoenix-firestorm) (LGPL-2.1-only source; bundled component licenses are in `licenses.txt`) |
| Install | `scoop install gesu/Firestorm-Viewer` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Firestorm-Viewer) |

Third-party graphical client for Second Life. This package uses the stable AVX2 x64 distribution, not the separately built OpenSim edition.

## Installation and updates

Scoop extracts the official NSIS installer with 7-Zip, removes installer-only files and creates a Start Menu shortcut. It does not execute the vendor installer, register its URL protocols, or accept service terms for the user. Requires an AVX2-capable CPU; the guard uses the same Windows processor-feature identifier as the upstream installer. The application includes Visual C++ runtime DLLs. A supported Windows installation and graphics drivers are still required.

Version selection uses numerically sorted exact upstream release tags and requires the corresponding x64 AVX2 asset on the official CDN. It ignores beta and other tags. Autoupdate hashes the official file. Update through Scoop, not a third-party installer.

## Data

Firestorm uses `%APPDATA%\Firestorm_x64` and `%LOCALAPPDATA%\Firestorm_x64`. These directories are outside Scoop. Existing settings are not automatically moved or deleted, even with `scoop uninstall -p`. Back up data before switching viewers. Fresh installation checks registered standalone Firestorm releases and running viewer processes; Scoop does not adopt external installs. URL protocols remain with any existing handler until explicitly imported.

## URL handlers

Optional registry template registers the three protocols registered by the SL vendor installer: `secondlife://`, `x-grid-location-info://`, and `x-grid-info://`. It targets the stable Scoop junction. Import only to replace the current handler. Removal deletes only registrations whose command still points to this package.

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\Firestorm-Viewer\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Firestorm-Viewer\current\install-associations.reg"
```

For global installations substitute the global Scoop apps path and use an elevated shell.

## Verification

- [Pinned source tag](https://github.com/FirestormViewer/phoenix-firestorm/tree/Firestorm_Release_7.2.5.81788).
- Official [installer](https://downloads.firestormviewer.org/release/windows/Phoenix-Firestorm-Releasex64_AVX2-7-2-5-81788_Setup.exe), 226889240 bytes; independent SHA-256 `faac17c3507e14f9a26f6cec2568df00b7e93a8af792522f72b4a4421236b0f0`, matching [Chocolatey](https://community.chocolatey.org/packages/firestorm-secondlife/7.2.5.81788).
- Full 7-Zip extraction passed; main executable is PE x64. No Vivox AUP or SLVoice binary in the Second Life distribution. Upstream NSIS licence page is conditional on OpenSim.
- Scoop schema validation and PowerShell parsing passed. Live Scoop checkver and forced autoupdate rediscovered the version and recomputed the same SHA-256.
- [VirusTotal](https://www.virustotal.com/gui/file/faac17c3507e14f9a26f6cec2568df00b7e93a8af792522f72b4a4421236b0f0): report not retrieved.
- Windows install, launch, login, update and uninstall remain to be validated; see [research](../research/second-life-viewer.md).

[All packages](../../README.md#packages)
