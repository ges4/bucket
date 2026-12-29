# AyuGram

| | |
|---|---|
| Manifest | [`bucket/AyuGram.json`](../../bucket/AyuGram.json) |
| Upstream | [AyuGram/AyuGramDesktop](https://github.com/AyuGram/AyuGramDesktop) ([GPL-3.0](https://github.com/AyuGram/AyuGramDesktop/blob/HEAD/LICENSE)) |
| Install | `scoop install gesu/AyuGram` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=AyuGram) (`unigetui://package?manager=scoop&source=gesu&id=AyuGram`) |

AyuGram is an unofficial Telegram Desktop client with ghost mode, custom fonts and local message history. Scoop extracts the upstream Windows x64 ZIP and adds **AyuGram** to Scoop Apps. Install per user to keep sign-in data out of shared folders.

## Profile and updates

The [Windows client](https://github.com/AyuGram/AyuGramDesktop/blob/v7.2.9/Telegram/SourceFiles/logs.cpp) uses the writable application directory. Scoop persists `tdata` under `%USERPROFILE%\scoop\persist\AyuGram`. This includes the signed-in session, `ayu_settings.json` and the local [message database](https://github.com/AyuGram/AyuGramDesktop/blob/v7.2.9/Telegram/SourceFiles/ayu/data/ayu_database.cpp). Keep this folder private. No profile is imported from standalone copies or Telegram Desktop.

Exit AyuGram from the tray before updating or uninstalling. Scoop checks for running copies and locked profile files. The shortcut passes `-noupdate` to skip startup updates and the manifest removes `Updater.exe`. Use `scoop update AyuGram` for stable releases. Autoupdate reads the GitHub release asset digest.

## Switching from Extras

Both manifests use the same Scoop app name and persist `tdata`. Back up the profile with the client closed, run `scoop uninstall ayugram` without `-p`, then run `scoop install gesu/AyuGram` under the same Windows account. Purging the app deletes the persisted session and local history.
