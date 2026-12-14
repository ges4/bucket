# Geo-Aggregator

| | |
|---|---|
| Manifest | [`bucket/Geo-Aggregator.json`](../../bucket/Geo-Aggregator.json) |
| Upstream | [Ground-Zerro/Geo-Aggregator](https://github.com/Ground-Zerro/Geo-Aggregator) (GPL-3.0) |
| Install | `scoop install gesu/Geo-Aggregator` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Geo-Aggregator) (`unigetui://package?manager=scoop&source=gesu&id=Geo-Aggregator`) |

Daily aggregated GeoIP and GeoSite routing data from global and Russian sources, including Loyalsoldier, v2fly, runetfreedom, itdoginfo, antifilter.download and b4geoip. Data only: no program or command.

## Files

| File | Size (bytes) | Verified contents in `20261213-1701` |
|---|---:|---|
| `geoip_GA.dat` | 35,158,834 | 310 distinct category names; 2,128,794 CIDR entries |
| `geosite_GA.dat` | 3,002,832 | 1,491 distinct category names; 143,867 domain entries |

Both files were downloaded by the maintainer; their SHA-256 values were independently recomputed from the supplied files and matched the GitHub release asset digests. The complete protobuf structure was parsed, including IP address lengths and prefix bounds, and domain entry types and UTF-8 strings. This is a structural check, not an audit of every routing entry. The Git blob IDs also match the upstream `main` tree for this build.

The package keeps the two original names. The text category lists, JSON catalog and index published separately by upstream are not included. No installer executable, file associations, user settings or persisted data are needed. The Scoop Apps shortcut opens a generated `Geo-Aggregator.cmd` listing the files and their location.

## Using the files

The default installation folder is `%USERPROFILE%\scoop\apps\Geo-Aggregator\current`. Copy the two files into the asset directory of your Xray or V2Ray client when you want to use them; select external lists explicitly (for example `ext:geosite_GA.dat:youtube` in Xray). No other packages or client configuration are modified, and existing `geoip.dat` and `geosite.dat` files are not overwritten. The package does not automatically integrate into 3X-UI.

## Updates and mirrors

The version is the UTC date and time from the GitHub tag `geodat-YYYYMMDD-HHMM`. The [upstream workflow](https://github.com/Ground-Zerro/Geo-Aggregator/blob/main/.github/workflows/update.yml) is scheduled daily at 03:00 UTC and also supports manual runs. `checkver` reads the latest release tag; autoupdate uses the release-specific GitHub API and matches the digest by asset name. The existing Excavator handles updates; no new workflow is needed.

**Upstream deletes older releases and tags.** An older manifest may therefore return 404 until Excavator publishes the current one. The raw mirror in [`mirrors.psd1`](../../mirrors.psd1) points to the moving `main` branch, so it only works when the content matches the manifest's hashes. Never bypass hash verification. The upstream workflow also force-pushes generated data; old builds are not guaranteed to remain reachable. A local Scoop download cache may retain them.

## Conflicts and verification

Data only, installed to its own directory: no conflicts with other geo databases are expected. No matching manifest was found in Scoop Main or Extras. The Windows Scoop install/update/uninstall and Excavator execution have not yet been tested. VirusTotal verdicts have not been verified: [GeoIP](https://www.virustotal.com/gui/file/1d3838f06f3937ee3a05bf569dcfdc8b7b232567f03ea82583a191860afeb129), [GeoSite](https://www.virustotal.com/gui/file/84cee47c58008978d5e5ce3102b1ec8f6b144d7fc1e76be8bb69b2e34d22a559).

[All packages](../../README.md#packages)
