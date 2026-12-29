# qBittorrent

| | |
|---|---|
| Manifest | [`bucket/qBittorrent.json`](../../bucket/qBittorrent.json) |
| Upstream | [qbittorrent/qBittorrent](https://github.com/qbittorrent/qBittorrent) (GPL-3.0-or-later for binaries) |
| Install | `scoop install gesu/qBittorrent` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=qBittorrent) (`unigetui://package?manager=scoop&source=gesu&id=qBittorrent`) |

BitTorrent client with magnet links, RSS feeds and a web interface. Scoop extracts the x64 installer without running it. Launch **qBittorrent** from Scoop Apps or run `qbittorrent`. Close both editions before changing packages. Use `scoop update qBittorrent` instead of the built-in installer.

The portable `profile` directory under `%USERPROFILE%\scoop\persist\qBittorrent` in a default user installation holds settings and resume data. Ordinary uninstall preserves it. Keep downloads outside the app directory. No standalone AppData profile is imported and the package leaves magnet and torrent associations unchanged.

## Moving from [extras/qbittorrent](https://github.com/ScoopInstaller/Extras/blob/master/bucket/qbittorrent.json)

Scoop treats both package names as identical. Close the client, back up the entire persisted profile and uninstall the Extras package without `-p` before installing this one. Scoop reuses the existing profile. Review any file associations registered by Extras. Avoid starting the same transfers in both editions.

[All packages](../../README.md#packages)
