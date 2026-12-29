# qBittorrent Enhanced Edition

| | |
|---|---|
| Manifest | [`bucket/qBittorrent-Enhanced-Edition.json`](../../bucket/qBittorrent-Enhanced-Edition.json) |
| Upstream | [c0re100/qBittorrent-Enhanced-Edition](https://github.com/c0re100/qBittorrent-Enhanced-Edition) (GPL-3.0-or-later for binaries) |
| Install | `scoop install gesu/qBittorrent-Enhanced-Edition` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=qBittorrent-Enhanced-Edition) (`unigetui://package?manager=scoop&source=gesu&id=qBittorrent-Enhanced-Edition`) |

BitTorrent client with additional peer filtering and automatic tracker updates. Scoop extracts the x64 installer without running it. Launch **qBittorrent Enhanced Edition** from Scoop Apps or run `qbittorrent-enhanced`. Close both editions before changing packages. Use `scoop update qBittorrent-Enhanced-Edition` instead of the built-in installer.

The portable `profile` directory under `%USERPROFILE%\scoop\persist\qBittorrent-Enhanced-Edition` in a default user installation holds settings and resume data. Ordinary uninstall preserves it. Keep downloads outside the app directory. No standalone AppData profile is imported and the package leaves magnet and torrent associations unchanged.

## Moving from [extras/qbittorrent-enhanced](https://github.com/ScoopInstaller/Extras/blob/master/bucket/qbittorrent-enhanced.json)

Use separate profile directories. To migrate from Extras, close the client, back up its persisted `profile`, uninstall without `-p`, then install this package. Copy the backup into the new, empty profile before first launch. Keep the backup until all transfer paths have been checked. Avoid starting the same transfers in both editions.

[All packages](../../README.md#packages)
