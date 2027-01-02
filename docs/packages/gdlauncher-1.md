# GDLauncher-1

| | |
|---|---|
| Manifest | [`bucket/GDLauncher-1.json`](../../bucket/GDLauncher-1.json) |
| Upstream | [gorilla-devs/GDLauncher](https://github.com/gorilla-devs/GDLauncher) |
| Install | `scoop install gesu/GDLauncher-1` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=GDLauncher-1) (`unigetui://package?manager=scoop&source=gesu&id=GDLauncher-1`) |

The [original launcher](https://github.com/gorilla-devs/GDLauncher#readme) is discontinued. Upstream reports game-breaking bugs and recommends [GDLauncher-2](gdlauncher-2.md). This package pins the final portable ZIP without automatic updates. The source is GPLv3 with [separate asset terms](https://github.com/gorilla-devs/GDLauncher/blob/HEAD/COPYING.md).

Install per user. The portable build uses `data` beside the executable, linked to `%USERPROFILE%\scoop\persist\GDLauncher-1\data`. Back up instances before purging with `scoop uninstall -p`. The release channel file in `%APPDATA%\gdlauncher_next` stays outside Scoop.

## Other installations and links

Back up game data before removing a standalone installation. Setup checks Windows uninstall entries and the usual per-user install path. No profiles are copied or migrated. The two Scoop editions have separate shortcuts and data folders. Both use GDLauncher.exe and can register `gdlauncher://` at startup. Launching either may change which opens links. Close both before updating or removing one. The manifest adds no file associations.

## Verification

Checked the download hash, extracted x64 executable and packaged version. Windows installation, sign-in, shortcut handling, updates and removal remain untested. No VirusTotal verdict was available.
