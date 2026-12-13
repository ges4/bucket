# osmo-fl2k

| | |
|---|---|
| Manifest | [`bucket/osmo-fl2k.json`](../../bucket/osmo-fl2k.json) |
| Upstream | [Osmocom](https://osmocom.org/projects/osmo-fl2k/wiki) ([GitHub mirror](https://github.com/osmocom/osmo-fl2k), GPL-2.0-or-later) |
| Install | `scoop install gesu/osmo-fl2k` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=osmo-fl2k) (`unigetui://package?manager=scoop&source=gesu&id=osmo-fl2k`) |

The official Windows binaries of osmo-fl2k, a library and command-line tools for using FL2000-based USB 3.0 VGA adapters as software-controlled DACs. The package extracts the matching x86 or x64 archive; no native ARM64 archive was found.

**Commands.** `fl2k_file`, `fl2k_fm`, `fl2k_tcp` and `fl2k_test` are on the PATH through Scoop shims. The Scoop Apps shortcut lists the tools without opening hardware. Even the clock accuracy test outputs a signal; use the tools only in a controlled and authorised test environment.

**Libraries and drivers.** The upstream archives contain `libosmo-fl2k.dll`, `libusb-1.0.dll` and `libwinpthread-1.dll`; x86 also contains `libgcc_s_sjlj-1.dll`. They stay beside the executables rather than replacing DLLs in other packages. [Zadig](zadig.md) is suggested for compatible USB driver installation. No driver is installed automatically. The actual PE imports and hardware operation have not been tested.

**Conflicts and data.** Another Scoop app owning any of these shims stops a fresh install; an outside executable on the PATH only gets a warning. No application settings directory or file associations are known; no persist entries are created.

**Version and updates.** The fixed version `2026.10.18` represents the archive date (18 October 2026), not a verified software version. Upstream reported stale Windows binaries being repackaged with new dates; see [issue #6706](https://osmocom.org/issues/6706). The current source CMake version does not establish the version of these binaries. `checkver` and `autoupdate` remain disabled pending reliable upstream builds. Switching to semantic versioning later may require a documented migration because the date-based version sorts higher.

The maintainer downloaded both archives from the [official directory](https://ftp.osmocom.org/binaries/windows/osmo-fl2k/), listed their contents and computed SHA-256. Sizes: x86 346,673 bytes; x64 268,834 bytes. No independently published upstream digest or verified mirror was found. The archive bytes were not available for independent PE inspection, and VirusTotal and Windows installation checks remain pending. No package was found in Scoop Main or Extras; the all-bucket search was inconclusive.

[All packages](../../README.md#packages)
