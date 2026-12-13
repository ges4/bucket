# RTL-SDR Blog

| | |
|---|---|
| Manifest | [`bucket/RTL-SDR-Blog.json`](../../bucket/RTL-SDR-Blog.json) |
| Upstream | [rtlsdrblog/rtl-sdr-blog](https://github.com/rtlsdrblog/rtl-sdr-blog) (GPL-2.0-or-later) |
| Install | `scoop install gesu/RTL-SDR-Blog` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=rtl-sdr-blog) (`unigetui://package?manager=scoop&source=gesu&id=rtl-sdr-blog`) |

Windows binaries of the RTL-SDR Blog fork of Osmocom RTL-SDR, with support for RTL-SDR Blog V3, V4 and V4L. The official release ZIP contains separate x86 and x64 folders; the package extracts the matching folder and leaves its DLL next to the eight executables. There is no native ARM64 build in this release.

**Commands.** `rtl_adsb`, `rtl_biast`, `rtl_eeprom`, `rtl_fm`, `rtl_power`, `rtl_sdr`, `rtl_tcp` and `rtl_test` are on the PATH through Scoop shims. The Scoop Apps shortcut lists them without opening the receiver. `rtl_test` can test an attached receiver (Ctrl+C to stop). EEPROM writes and Bias-T power changes are not performed during installation.

**Drivers.** A compatible USB driver is required; see the [upstream quick start guide](https://www.rtl-sdr.com/rtl-sdr-quick-start-guide/) and [`Zadig`](zadig.md). The package suggests Zadig but does not install or replace a system driver. It does not replace DLLs in any other SDR software or add the library folder to the global PATH.

**Conflicts and data.** Another Scoop package owning any of these shims stops a fresh install; an executable of the same name outside Scoop on the PATH only gets a warning. The utilities do not have a known shared application settings directory; output files belong to the user and are not managed by Scoop. No file associations are registered.

**Updates.** `checkver` reads the latest GitHub release tag (`V` followed by the version); autoupdate downloads the corresponding `Release.zip` and uses the GitHub asset digest. For 1.4.1, the maintainer's Windows download was 986,279 bytes, the ZIP listing included both architectures and its SHA-256 matched the GitHub API. Windows installation, executable imports and VirusTotal results have not yet been verified. No independent download mirror was confirmed. No matching package was found in Scoop Main or Extras; the all-bucket search was inconclusive.

[All packages](../../README.md#packages)
