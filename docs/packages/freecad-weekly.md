# FreeCAD Weekly

| | |
|---|---|
| Manifest | [`bucket/FreeCAD-Weekly.json`](../../bucket/FreeCAD-Weekly.json) |
| Upstream | [FreeCAD/FreeCAD](https://github.com/FreeCAD/FreeCAD) (LGPL-2.1-or-later) |
| Install | `scoop install gesu/FreeCAD-Weekly` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=FreeCAD-Weekly) (`unigetui://package?manager=scoop&source=gesu&id=FreeCAD-Weekly`) |

Free and open-source parametric 3D CAD modeler. Weekly development builds may be unstable.

Uses upstream Windows 7z archives for x64 and experimental ARM64, not the installer. Both SHA-256 values and archive layout were checked from the maintainer's downloads on 13 December 2026. Scoop's GitHub hash mode uses release digests. No alternate mirror verified.

The version check selects the newest weekly release at or above the manifest version with both Windows archives and their SHA-256 release digests. Incomplete releases are skipped; if no eligible release exists, checkver reports a failure without downgrading the manifest.

## Portable mode

The Start menu shortcut uses `Launch-FreeCAD.vbs` (Windows Script Host); the CLI shim is `freecadcmd-weekly`. Both set process-local `FREECAD_USER_HOME`, `FREECAD_USER_DATA` and `FREECAD_USER_TEMP` to subdirectories of `profile` before starting FreeCAD ([upstream source](https://github.com/FreeCAD/FreeCAD/blob/26.3/src/App/Application.cpp)). The profile lives in `%USERPROFILE%\scoop\persist\FreeCAD-Weekly\profile` (default Scoop paths); it survives updates and is removed by `scoop uninstall -p`. Launching the raw executables bypasses this setup. External plugins or system components may still write outside the profile. No automatic migration is performed. Stable and Weekly have distinct profile folders and shims.

## File associations

The upstream installer registers .FCStd. Here registration is optional and adds a distinct Open with ProgID without changing the existing default.

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\FreeCAD-Weekly\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\FreeCAD-Weekly\current\install-associations.reg"
```

The association launches the portable GUI. The uninstall hook removes only this package's ProgID and OpenWithProgIDs value. Explorer thumbnail DLL registration is not included.

## Other installs

A standalone install can stay alongside this package; the launchers use different data folders. Scoop is case-insensitive, so uninstall `versions/freecad-weekly` before switching. No settings are copied.

## Verification

Windows installation, launchers, association registration, update/uninstall, ARM64 execution and VirusTotal results have not yet been verified. Hash matching confirms the release files, not their safety.

[All packages](../../README.md#packages)
