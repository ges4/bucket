# UrTUpdater

| | |
|---|---|
| Manifest | [`bucket/UrTUpdater.json`](../../bucket/UrTUpdater.json) |
| Upstream | [FrozenSand](https://github.com/FrozenSand/UrTUpdater) |
| Install | `scoop install gesu/UrTUpdater` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=UrTUpdater) (`unigetui://package?manager=scoop&source=gesu&id=UrTUpdater`) |

## Installation and data

Scoop installs the [full game](urban-terror.md) as a per-user dependency and copies the [official updater](https://github.com/FrozenSand/UrTUpdater/tree/master/binaries/win32) beside `Quake3-UrT.exe`. The **UrTUpdater** shortcut starts that copy so it finds the existing `q3ut4` directory. No external installation is imported. A pre-existing updater blocks installation.

Use **Urban Terror** in Scoop Apps to play with the persisted profile. The updater can modify game files without changing Scoop's recorded version. A Scoop game update replaces shipped files and restores the updater executable and its `updater-cfg.xml` settings from the previous installation. The settings backup belongs to the game's persist directory.

Close the client, dedicated server and updater before package changes. Uninstall UrTUpdater first. Removal deletes the deployed executable only if it matches the package copy and leaves the game and settings intact. No associations are registered.

## Verification

Checked the [ZIP](https://raw.githubusercontent.com/FrozenSand/UrTUpdater/master/binaries/win32/UrTUpdater-v4.0.3.zip), SHA-256, x86 PE header and version pattern for 4.0.3. Windows lifecycle and VirusTotal checks remain [open](../research/games.md#remaining-tasks).
