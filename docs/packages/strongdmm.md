# StrongDMM

| | |
|---|---|
| Manifest | [`bucket/StrongDMM.json`](../../bucket/StrongDMM.json) |
| Upstream | [SpaiR/StrongDMM](https://github.com/SpaiR/StrongDMM) (GPL-3.0-only) |
| Install | `scoop install gesu/StrongDMM` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=StrongDMM` |

StrongDMM is a map editor for BYOND, an alternative to Dream Maker's own: it opens a `.dme` environment almost at once and edits its `.dmm` maps, with TGM support and a built-in map merger (no external scripts or pre-commit hooks), layer filters, search, a variables editor and a screenshot tool. Space Station 13 codebases use it widely. Upstream still marks its releases *alpha* (2.18.0.alpha in December 2026), and so does the version here.

The package is the single 64-bit executable of the GitHub release, saved as `StrongDMM.exe` and checked against upstream's `.sha256` file (which `autoupdate` reads too). It needs only the Universal CRT and OpenGL. *Scoop Apps* gets **StrongDMM**; `strongdmm` is on the `PATH` and takes a `.dme` or `.dmm` to open (`strongdmm C:\code\tgstation\tgstation.dme`). It reads the environment's DM source itself and does not need BYOND, which the manifest only suggests ([`BYOND`](byond.md)).

## Updates

StrongDMM checks for updates on start and, with *Auto Update* on (the default), replaces its own executable. With Scoop that is the file in the version folder, which the next `scoop update` replaces anyway. Turn *Auto Update* off in Preferences > Application and update with `scoop update StrongDMM`; *Check for Updates* can stay on as a reminder. `scoop update` and `scoop uninstall` stop while StrongDMM runs ([Programs that are running](../conventions.md#programs-that-are-running-or-have-files-open)).

## Settings and data

Preferences, window layout, logs and map backups go into `%APPDATA%\StrongDMM`, a path fixed in the program (`internal/app/app.go`), so they are not in `persist` and survive `scoop uninstall`. Nothing is written next to the executable.

## File associations

Upstream registers none. The package writes optional templates that add StrongDMM to *Open with* for `.dme` and `.dmm` (own ProgIDs `StrongDMM.Scoop.<ext>`) without changing the extensions' defaults, since [`BYOND`](byond-516.md#file-associations-and-byond-links)'s templates make Dream Maker the default for both; choose StrongDMM as the default in *Open with* if you prefer it for maps:

```cmd
reg import "%USERPROFILE%\scoop\apps\StrongDMM\current\install-associations.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\StrongDMM\current\install-associations.reg"
```

`scoop uninstall` removes them again (when they were imported).

## Other buckets

None of Scoop's buckets has StrongDMM (checked on scoop.sh, 13 Dec 2026).

[All packages](../../README.md#packages)
