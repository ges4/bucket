# v2fly-domain-list-community

| | |
|---|---|
| Manifest | [`bucket/v2fly-domain-list-community.json`](../../bucket/v2fly-domain-list-community.json) |
| Upstream | [v2fly/domain-list-community](https://github.com/v2fly/domain-list-community) (MIT) |
| Install | `scoop install gesu/v2fly-domain-list-community` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=v2fly-domain-list-community) (`unigetui://package?manager=scoop&source=gesu&id=v2fly-domain-list-community`) |

The upstream release calls the compiled database `dlc.dat`; this package renames it to `geosite.dat` at installation. It contains the binary routing database only, not redundant compressed copies or the plain YAML export. Pair it with a separate GeoIP database in an asset directory.

Data only: no executable, command, file associations or persisted user settings. Each package can coexist with other geo databases and does not modify a standalone or Scoop-installed client.

## Files

| Upstream download | Installed file | Contents |
|---|---|---|
| `dlc.dat` | `geosite.dat` | 1,561 domain categories |

The counts above describe release `20261212083538`. The Scoop Apps shortcut opens a micro-launcher that lists the files and folder.

## Using the files

Copy the files you need from `%USERPROFILE%\scoop\apps\v2fly-domain-list-community\current` to your client's asset directory. Use a separate GeoIP and GeoSite file together for a complete set. No global environment variable is changed.

## Updates and checks

The version is the upstream GitHub release tag. Excavator follows the latest release and reads each original download's `.sha256sum`. The maintainer downloaded the original files and matched their sizes, SHA256 sums and GitHub asset digests; the supplied files were independently rehashed and their top-level Protobuf framing checked. This does not establish semantic accuracy of all routing rules. Windows Scoop installation, TLS, VirusTotal and autoupdate execution are not yet tested.

## Mirrors

The upstream `release` branch is listed in [`mirrors.psd1`](../../mirrors.psd1). Its checksum files matched this release at packaging time; the raw downloads themselves were not checked. The branch is mutable, so it may no longer match the manifest after a new upstream build.

## Other buckets

No matching standalone package was found in Scoop Main or Extras. The all-bucket search was unavailable; other unofficial buckets may have similar manifests.

[All packages](../../README.md#packages)
