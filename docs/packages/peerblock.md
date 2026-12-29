# PeerBlock

| | |
|---|---|
| Manifest | [`bucket/PeerBlock.json`](../../bucket/PeerBlock.json) |
| Upstream | [Google Code downloads](https://code.google.com/archive/p/peerblock/downloads) ([Zlib](https://github.com/PeerBlock/peerblock/blob/HEAD/license.txt)) |
| Install | `scoop install -g gesu/PeerBlock` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=PeerBlock) (`unigetui://package?manager=scoop&source=gesu&id=PeerBlock`) |

Run Scoop in an elevated shell. The package uses the Vista and later x86 or x64 ZIP for the last stable release, r693 (January 2014). The archived release is fixed, with no live update feed or automatic version checks.

## Driver and compatibility

Installation extracts the files without starting the filter. Open **PeerBlock** as administrator and configure lists on first use. The [WFP implementation](https://github.com/PeerBlock/peerblock/blob/HEAD/src/peerblock/pbfilter_wfp.cpp) loads `pbfilter.sys` on demand and normally removes its service at exit. An installed package alone does not establish that filtering works. Windows [driver signing policy](https://support.microsoft.com/en-us/windows/hardware/drivers/the-windows-driver-policy) may prevent loading. Keep security features enabled. The built-in list and update addresses use HTTP. Prefer independently verified local lists.

Exit via the tray before running `scoop uninstall -g PeerBlock`. A running instance or an existing `pbfilter` registration blocks installation and removal. If registration remains after exit, check the driver path with `sc.exe qc pbfilter` and resolve it through the owning installation. Scoop never deletes a service by name alone.

## Data

Back up any standalone or `extras/peerblock` profile and remove that copy first. No data is imported automatically. The default global profile is shared by administrators. Treat it as sensitive because it can contain list credentials and connection history.

Lists and archives persist under `%ProgramData%\scoop\persist\PeerBlock`. The [configuration writer](https://github.com/PeerBlock/peerblock/blob/HEAD/src/peerblock/configuration.cpp) replaces files on save. Settings, backup files, history, logs, the cache and crash dump are copied from the application directory to `state` under that persist folder before normal removal and restored on reinstall. Purging removes persisted data.

## Verification

Both ZIPs matched the archived sizes and SHA-1 values. Their programs and drivers matched the r693 installer byte for byte. The manifest uses SHA-256. PowerShell 7 on Linux parsed both hooks and restored sample settings, history and logs without copying executables. Windows installation, driver loading, filtering, shutdown and profile recovery require testing on Windows. VirusTotal results were unavailable for both ZIPs.
