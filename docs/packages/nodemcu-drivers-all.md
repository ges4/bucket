# NodeMCU-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/NodeMCU-Drivers-All.json`](../../bucket/NodeMCU-Drivers-All.json) |
| Upstream | Silicon Labs and WCH |
| Install | `scoop install -g gesu/NodeMCU-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=NodeMCU-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=NodeMCU-Drivers-All`) |

The ESP8266 community wiki documents CP2102 and CH340 variants; see [NodeMCU hardware reference](https://github.com/nodemcu/nodemcu-devkit-v1.0) and [ESP8266 community wiki](https://esp8266.com/wiki/doku.php?id=nodemcu). Verify clone revisions. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART bridge |
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART bridge |

**Architecture:** Windows x86, x64 and ARM64. Install globally from an elevated shell. Windows chooses matching drivers; do not force a binding. Native CDC/UF2, FTDI VCP, ST-LINK and J-Link are outside this bundle. No generic FT2232 WinUSB dependency.

Uninstalling this metapackage leaves its dependencies installed. No independent settings, data, shortcuts or associations. Maintainer Windows x64 installation confirmed on 14 December 2026: LICENSE hash and Scoop install succeeded after aria2 fallback. Device binding, upgrade, removal and other architectures remain untested; see [test evidence](../research/embedded-board-coverage.md).

[All packages](../../README.md#packages)
