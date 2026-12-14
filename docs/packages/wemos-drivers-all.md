# WEMOS-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/WEMOS-Drivers-All.json`](../../bucket/WEMOS-Drivers-All.json) |
| Upstream | Silicon Labs, WCH and Espressif |
| Install | `scoop install -g gesu/WEMOS-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=WEMOS-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=WEMOS-Drivers-All`) |

[D1 mini](https://docs.wemos.cc/en/latest/d1/d1_mini.html) and [D32](https://www.wemos.cc/en/latest/d32/d32.html) document CH340. [S2 series DFU](https://docs.wemos.cc/en/latest/tutorials/s2/get_started_with_arduino_s2.html) is covered when the native hardware ID matches. [S3 MINI PRO](https://docs.wemos.cc/en/latest/s3/s3_mini_pro.html) has native USB; verify JTAG mode and ID. CP210x and CH343SER are broad bridge coverage for mixed or third-party revisions, not verified requirements for every official board. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART bridge |
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART bridge |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |
| [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md) | Native ESP32 USB Serial/JTAG debug interface, not CDC |
| [`Espressif-ESP32-S2-Driver`](espressif-esp32-s2-driver.md) | ESP32-S2 native USB DFU interface |

**Architecture:** Native x64 Windows only, limited by ESP32-S2 DFU. Install globally from an elevated shell. Windows chooses matching drivers; do not force a binding. Native CDC/UF2, FTDI VCP, ST-LINK and J-Link are outside this bundle. No generic FT2232 WinUSB dependency.

Uninstalling this metapackage leaves its dependencies installed. No independent settings, data, shortcuts or associations. Maintainer Windows x64 installation confirmed on 14 December 2026: LICENSE hash and Scoop install succeeded after aria2 fallback. Device binding, upgrade, removal and other architectures remain untested; see [test evidence](../research/embedded-board-coverage.md).

[All packages](../../README.md#packages)
