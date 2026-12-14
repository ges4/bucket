# Counter-Strike-Source

| | |
|---|---|
| Manifest | [`bucket/Counter-Strike-Source.json`](../../bucket/Counter-Strike-Source.json) |
| Upstream | [Steam app 240](https://store.steampowered.com/app/240/CounterStrike_Source/) (Valve, paid, proprietary) |
| Install | `scoop install gesu/Counter-Strike-Source` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Counter-Strike-Source) |

Like [Spacewar](spacewar.md), this package downloads only a small pinned CMD launcher. Steam downloads, installs and updates the actual game. You must own the game and be signed in to Steam.

- Install opens `steam://install/240` unless Steam reports the game already installed.
- The `Counter-Strike-Source` command and **Counter-Strike Source** shortcut open `steam://rungameid/240`.
- Uninstall opens `steam://uninstall/240` for confirmation, including for a previously installed game.
- The manifest version is `steam`; no checkver or autoupdate is needed.

## Settings and data

Steam manages the chosen library. Back up local configurations and custom content under `steamapps\common\Counter-Strike Source\cstrike` (including `cfg`) before uninstalling. Scoop does not persist or migrate Steam's game files. Set launch options in Steam's game properties.

References: [SteamDB](https://steamdb.info/app/240/), [PCGamingWiki](https://www.pcgamingwiki.com/wiki/Counter-Strike:_Source).

## Validation

The launcher is pinned and its SHA-256 recorded. Windows installation, launch and removal still require a real Steam account that owns the game. The original icon could not be retrieved in the current environment; no icon is claimed. VirusTotal status is unverified.

[All packages](../../README.md#packages)
