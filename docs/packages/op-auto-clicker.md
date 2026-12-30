# OP Auto Clicker

| | |
|---|---|
| Manifest | [`bucket/OP-Auto-Clicker.json`](../../bucket/OP-Auto-Clicker.json) |
| Upstream | [OP Auto Clicker](https://www.opautoclicker.com/) · [SourceForge](https://sourceforge.net/projects/orphamielautoclicker/) · [CC-BY-NC-2.0](https://creativecommons.org/licenses/by-nc/2.0/) |
| Install | `scoop install gesu/OP-Auto-Clicker` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=OP-Auto-Clicker) (`unigetui://package?manager=scoop&source=gesu&id=OP-Auto-Clicker`) |

Launch **OP Auto Clicker** from **Scoop Apps**. The package uses the Windows x64 executable directly. No file associations or URL protocols are registered by this package.

## Settings and migration

Scoop persists the entire `ACLib` directory under `%USERPROFILE%\scoop\persist\OP-Auto-Clicker` for a default per-user installation. Files saved elsewhere are outside this directory. Uninstalling with `-p` removes the persisted copy.

Back up `ACLib\ACA_conf.ini` before removing a standalone installation or `extras/autoclicker`. The latter uses the same Scoop shortcut and persists the INI under `%USERPROFILE%\scoop\persist\autoclicker\ACLib`. A standalone installation may keep it under `%APPDATA%\OP Auto Clicker\ACLib`. After installing, close the program and copy the INI into the new persisted `ACLib` folder. No files are imported automatically.

## Updates and verification

The Windows link on the developer's homepage selects the release. The [Windows directory](https://sourceforge.net/projects/orphamielautoclicker/files/Windows/) supplies the matching SHA-256. The older 4.1 path tracked by Extras on 30 December 2026 does not match the 4.2 naming scheme.

The 4.2 executable identifies itself as OP Auto Clicker 4.2 for x64. Its SHA-256 matched SourceForge and three mirrors. Windows installation, recorder settings, update and removal still need runtime verification. No VirusTotal verdict was available during packaging.
