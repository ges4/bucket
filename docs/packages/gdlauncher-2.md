# GDLauncher-2

| | |
|---|---|
| Manifest | [`bucket/GDLauncher-2.json`](../../bucket/GDLauncher-2.json) |
| Upstream | [gorilla-devs/GDLauncher-Carbon](https://github.com/gorilla-devs/GDLauncher-Carbon) |
| Install | `scoop install gesu/GDLauncher-2` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=GDLauncher-2) (`unigetui://package?manager=scoop&source=gesu&id=GDLauncher-2`) |

The x64 package extracts the nested archive from the [official Windows installer](https://gdlauncher.com/download/windows). Scoop reads the version and SHA-512 from the [stable feed](https://cdn-raw.gdl.gg/launcher/latest.yml). The package omits `resources\app-update.yml` to prevent Electron from running a standalone update. In-app checks may report an error. Use `scoop update GDLauncher-2`.

The distributed desktop app lists all rights reserved. See the [software terms](https://gdlauncher.com/terms-of-service) and the [separate source license](https://github.com/gorilla-devs/GDLauncher-Carbon/blob/HEAD/LICENSE) (BUSL-1.1).

Carbon uses `%APPDATA%\gdlauncher_carbon` and defaults to its `data` subfolder for game files. Existing Carbon data there is reused. Even `scoop uninstall -p` leaves it in place. Carbon also registers `curseforge://` and `modrinth://` links on launch.

## Other installations and links

Back up game data before removing a standalone installation. Setup checks Windows uninstall entries and the usual per-user install path. No profiles are copied or migrated. The two Scoop editions have separate shortcuts and data folders. Both use GDLauncher.exe and can register `gdlauncher://` at startup. Launching either may change which opens links. Close both before updating or removing one. The manifest adds no file associations.

## Verification

Checked the download hash, extracted x64 executable and packaged version. Windows installation, sign-in, shortcut handling, updates and removal remain untested. No VirusTotal verdict was available.
