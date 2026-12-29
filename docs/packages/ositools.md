# Norbyte's Divinity Script Extender updater

| | |
|---|---|
| Manifest | [`bucket/ositools.json`](../../bucket/ositools.json) |
| Upstream | [Norbyte/ositools](https://github.com/Norbyte/ositools) (MIT) |
| Install | `scoop install gesu/ositools` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ositools) (`unigetui://package?manager=scoop&source=gesu&id=ositools`) |

## Installation

Close the game. Install the Windows x64 Definitive Edition through Steam or GOG first. The package checks Steam library records for app 435150, GOG registry entries and Windows uninstall records. It requires exactly one distinct writable game directory containing `DefEd\bin\EoCApp.exe`. The Classic edition is ignored.

Scoop copies the [updater](https://github.com/Norbyte/ositools/releases/tag/updater_v5) to `DefEd\bin\dxgi.dll`. An existing DLL blocks installation even if identical. Back it up and move it out of the game directory before retrying. There is no override or automatic migration. The Scoop Apps shortcut shows the destination. Launch the game normally to fetch the extender. The first download requires network access.

## Updates and removal

Scoop tracks the updater version. The updater manages the extender independently. Close the game before updating or uninstalling. Scoop records the destination in `target.txt` in the package directory and removes a regular DLL only if its SHA-256 matches the packaged copy. A changed DLL remains in place and blocks redeployment. Uninstall before moving the game.

The extender cache under `%LOCALAPPDATA%\DOS2ScriptExtender`, optional `OsirisExtenderSettings.json` in the game bin directory and game saves stay outside Scoop. No file associations, system DLLs or PATH entries change.

## Verification

The v5 ZIP contains one x64 DLL. The archive, SHA-256, manifest schema and release pattern were checked. PowerShell tests with simulated registry entries covered discovery, conflicts and removal. [Windows and VirusTotal checks](../research/game-launchers.md#remaining-tasks) remain open.
