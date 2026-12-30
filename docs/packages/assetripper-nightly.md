# AssetRipper Nightly

| | |
|---|---|
| Manifest | [`AssetRipper-Nightly.json`](../../bucket/AssetRipper-Nightly.json) |
| Upstream | [AssetRipper/AssetRipper](https://github.com/AssetRipper/AssetRipper) |
| Install | `scoop install gesu/AssetRipper-Nightly` |
| License | [GPL-3.0-only](https://github.com/AssetRipper/AssetRipper/blob/HEAD/LICENSE.md) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=AssetRipper-Nightly) (`unigetui://package?manager=scoop&source=gesu&id=AssetRipper-Nightly`) |

The version is the run ID of the latest successful [Publish workflow](https://github.com/AssetRipper/AssetRipper/actions/workflows/publish.yml) triggered by a push to master. Both Windows ZIPs use the same run through [nightly.link](https://nightly.link/). GitHub Actions artifacts expire. If a download expires, run `scoop update` and check for a newer build.

Launch **AssetRipper Nightly** from Scoop Apps. The local web interface opens in a browser. Close the console to stop the server before updating or uninstalling either channel.

## Data

Scoop persists the default `Ripped` export directory under `%USERPROFILE%\scoop\persist\AssetRipper-Nightly`. Exports saved elsewhere stay in the selected folder. Back up important exports before reusing a destination.

AssetRipper writes logs and saved settings beside the executable. Before an update or uninstall, Scoop synchronizes them to `State` in the same persistence folder and restores them on installation. Disabling settings storage in AssetRipper also clears the saved copy at the next synchronization. Each channel has separate data. The package imports nothing from standalone copies.
