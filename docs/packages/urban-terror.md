# Urban Terror

| | |
|---|---|
| Manifest | [`bucket/Urban-Terror.json`](../../bucket/Urban-Terror.json) |
| Upstream | [FrozenSand](https://www.urbanterror.info/) |
| Install | `scoop install gesu/Urban-Terror` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Urban-Terror) (`unigetui://package?manager=scoop&source=gesu&id=Urban-Terror`) |

## Installation and data

Review the [game terms](../../licenses/Urban-Terror.txt) before installing. The [full archive](https://status.urbanterror.info/) includes the Windows x86 client, dedicated server and game data. Quake III Arena is optional. No updater runs during installation. Use `scoop update Urban-Terror`.

Use **Urban Terror** in Scoop Apps. The shortcut sets `fs_homepath` to the persisted `profile` folder. Settings, downloaded maps and demos belong under `%USERPROFILE%\scoop\persist\Urban-Terror\profile\q3ut4`. Launching the executable directly omits that option. Edits to the installed game assets can be lost on update. The archive includes the SDK agreement in `q3ut4\QIIIA_Game_Source_License.doc`.

The [Games manifest](https://github.com/ScoopInstaller/Games/blob/HEAD/bucket/urbanterror.json) uses the same shortcut and persists the entire game data directory. Back up personal files, uninstall `urbanterror` without purging and copy only personal settings, maps and demos into the new profile. No files are imported automatically. Registered standalone copies remain separate.

The optional [UrTUpdater](urtupdater.md) uses this same per-user installation. Remove the updater first when uninstalling the game.

Close the client, the dedicated server and the updater before changes. Ordinary uninstall keeps persisted files. `scoop uninstall -p Urban-Terror` removes them. No file or URL associations are registered.

## Verification

Checked the [ZIP](https://cdn.urbanterror.info/urt/43/releases/zips/UrbanTerror434_full.zip), SHA-256, x86 PE header and version pattern for 4.3.4. Windows lifecycle and VirusTotal checks remain [open](../research/games.md#remaining-tasks).
