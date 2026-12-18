# CKAN-NetFx-Dev

| | |
|---|---|
| Manifest | [`bucket/CKAN-NetFx-Dev.json`](../../bucket/CKAN-NetFx-Dev.json) |
| Upstream | [KSP-CKAN/CKAN](https://github.com/KSP-CKAN/CKAN) (MIT) |
| Install | `scoop install gesu/CKAN-NetFx-Dev` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=CKAN-NetFx-Dev) |

Official development channel, small .NET Framework 4.8.1 build (AnyCPU). These are upstream binaries, not locally compiled builds. Stable counterpart: [CKAN-NetFx](ckan-netfx.md).

## Updates and switching

`checkver` reads the full version from upstream's [version.json](https://ksp-ckan.s3-us-west-2.amazonaws.com/version.json). Downloads use the same S3 host as [CKAN's own dev updater](https://github.com/KSP-CKAN/CKAN/blob/master/Core/AutoUpdate/S3BuildCkanUpdate.cs). S3 filenames are rolling, not immutable archives. The version query parameter separates Scoop's cached downloads; it does not pin the server object. SHA256 rejects replaced files until the manifest is updated. Installation also checks the executable's version resource against the manifest. Historical versions cannot reliably be reinstalled from S3.

Update with `scoop update CKAN-NetFx-Dev`. Decline CKAN's own update checks: its updater overwrites Scoop's executable. The upstream filename is preserved. No updater or metadata request is needed during installation beyond Scoop's normal download.

All four bucket variants and `ksp-ckan` conflict. Close CKAN and KSP, back up `%LOCALAPPDATA%\CKAN` and each game's `CKAN` folder, uninstall the old variant, then install the chosen one. Both channels share those folders; uninstall leaves them intact. Switching back does not guarantee that an older stable build can read data modified by dev. A separate portable copy outside Scoop also shares these settings; do not run it concurrently.

## Launch and data

The command is `ckan`; Scoop Apps has dev-labelled normal and `--asroot` shortcuts. `--asroot` is for deliberately elevated sessions. `Play-KSP.cmd` is reused for Steam and CKAN play-time counting. See [the stable package page](ckan.md) for launching, administrator rights, the optional `ckan://` registration and its guarded removal. No registry association is imported on install.

Settings and cache remain in `%LOCALAPPDATA%\CKAN`, installed-mod state in each game's `CKAN` folder; none is covered by Scoop persist. The framework prerequisite is the same as [CKAN-NetFx](ckan-netfx.md).

## Verification

Binary evidence and outstanding Windows, update and VirusTotal checks are tracked in [CKAN dev research](../research/ckan-dev.md). Full unattended lifecycle support is not yet verified on Windows.
