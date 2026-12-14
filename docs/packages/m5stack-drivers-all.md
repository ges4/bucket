# M5Stack-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/M5Stack-Drivers-All.json`](../../bucket/M5Stack-Drivers-All.json) |
| Upstream | Silicon Labs, WCH and Espressif |
| Install | `scoop install -g gesu/M5Stack-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=M5Stack-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=M5Stack-Drivers-All`) |

[M5Stack Basic](https://docs.m5stack.com/en/core/Basic) documents CP2104 and CH9102 revisions; [CoreS3-SE](https://docs.m5stack.com/en/core/CoreS3-SE) documents USB Serial/JTAG. Check actual device and interface before installing. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART bridge |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |
| [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md) | Native ESP32 USB Serial/JTAG debug interface, not CDC |

**Architecture:** Windows x86 and x64 only, limited by native ESP32 JTAG. Install globally from an elevated shell. Windows chooses matching drivers; do not force a binding. Native CDC/UF2, FTDI VCP, ST-LINK and J-Link are outside this bundle. No generic FT2232 WinUSB dependency.

Uninstalling this metapackage leaves its dependencies installed. No independent settings, data, shortcuts or associations. Maintainer Windows x64 installation confirmed on 14 December 2026: LICENSE hash and Scoop install succeeded after aria2 fallback. Device binding, upgrade, removal and other architectures remain untested; see [test evidence](../research/embedded-board-coverage.md).

[All packages](../../README.md#packages)
