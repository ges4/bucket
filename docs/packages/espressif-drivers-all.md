# Espressif-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Espressif-Drivers-All.json`](../../bucket/Espressif-Drivers-All.json) |
| Upstream | Espressif |
| Install | `scoop install -g gesu/Espressif-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Espressif-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Espressif-Drivers-All`) |

Native Espressif interfaces only. External UART bridges are separate; ESP-Prog/FT2232 WinUSB is excluded because its generic ID may affect unrelated hardware. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md) | Native ESP32 USB Serial/JTAG debug interface, not CDC |
| [`Espressif-ESP32-S2-Driver`](espressif-esp32-s2-driver.md) | ESP32-S2 native USB DFU interface |

**Architecture:** Native x64 Windows only, limited by ESP32-S2 DFU. Install globally from an elevated shell. Windows chooses matching drivers; do not force a binding. Native CDC/UF2, FTDI VCP, ST-LINK and J-Link are outside this bundle. No generic FT2232 WinUSB dependency.

Uninstalling this metapackage leaves its dependencies installed. No independent settings, data, shortcuts or associations. Maintainer Windows x64 installation confirmed on 14 December 2026: LICENSE hash and Scoop install succeeded after aria2 fallback. Device binding, upgrade, removal and other architectures remain untested; see [test evidence](../research/embedded-board-coverage.md).

[All packages](../../README.md#packages)
