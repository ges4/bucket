# SteamCMD

| | |
|---|---|
| Manifest | [`bucket/SteamCMD.json`](../../bucket/SteamCMD.json) |
| Upstream | [SteamCMD](https://developer.valvesoftware.com/wiki/SteamCMD) (Valve, proprietary freeware) |
| Install | `scoop install gesu/SteamCMD` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SteamCMD) (`unigetui://package?manager=scoop&source=gesu&id=SteamCMD`) |

SteamCMD is Valve's command-line Steam client. It downloads and updates applications and dedicated servers without the graphical Steam client. The command is `steamcmd`; *Scoop Apps* gets a usage shortcut.

## Installation and updates

Scoop downloads the versioned Windows bootstrapper directly from Valve over HTTPS. The `steam_cmd_win32` metadata publishes the version, archive name, size and SHA-256. `checkver` and `autoupdate` use that metadata. Valve's archive has a 20-byte prefix before its ZIP data, so Scoop uses 7-Zip via `#/dl.7z`.

On 15 Dec 2026 the maintainer's Windows download matched the metadata: version `1769731548`, 2,147,641 bytes, SHA-256 `b7b934ee23952c5ffb5b83451efb3570f4a721c230b3b61e05bbc32b5a89e771`. 7-Zip reported that all archive data was OK, with an offset warning, and listed one file, `steamcmd.exe` (4,407,448 bytes). The installed client self-updates on startup; the bootstrapper hash does not verify subsequent self-updated files.

## Usage

Open the interactive console with `steamcmd`. For example, install the Counter-Strike: Source dedicated server with an explicit destination (change the path as needed):

```powershell
steamcmd +force_install_dir D:\Servers\CSS +login anonymous +app_update 232330 validate +quit
```

This downloads server files; it does not start a server. Some applications require a Steam account and an entitlement instead of anonymous login. Avoid embedding passwords in scripts or command-line arguments.

## Data and conflicts

Scoop persists `appcache`, `config`, `steamapps`, `userdata` and `logs` under `%USERPROFILE%\scoop\persist\SteamCMD` for a default per-user installation. Prefer explicit `+force_install_dir` paths outside Scoop for dedicated servers. External server directories are not removed by uninstalling SteamCMD. A normal uninstall keeps persisted folders; `scoop uninstall -p SteamCMD` deletes them. Other files (including self-update files and any credentials outside the listed folders) are not guaranteed to persist. Close SteamCMD and servers using these files before updating or removing the package.

`extras/steamcmd` is the same app to Scoop (names are case-insensitive). Uninstall the other package without `-p` before switching. The four original persist folders have the same names; this package also persists logs. A standalone executable found on PATH is reported, not taken over; copy needed data explicitly after closing the program. There are no intended file associations or URL protocol registrations in this package.

## Validation

The archive and metadata were verified using the maintainer's Windows output. Scoop installation, first-run self-update, persistence, shortcuts, autoupdate execution and uninstall still require Windows testing. [VirusTotal archive report](https://www.virustotal.com/gui/file/b7b934ee23952c5ffb5b83451efb3570f4a721c230b3b61e05bbc32b5a89e771): result not yet verified. No file was submitted. Icon pending approval and extraction.

[All packages](../../README.md#packages)
