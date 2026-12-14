# Embedded-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Embedded-Drivers-All.json`](../../bucket/Embedded-Drivers-All.json) |
| Upstream | Existing driver packages in this bucket |
| Install | `scoop install -g gesu/Embedded-Drivers-All` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Embedded-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Embedded-Drivers-All`) |

**Explicit opt-in; genuine FTDI only.** Initial coverage: CP210x, CH341SER, CH343SER, FTDI CDM, native ESP32 JTAG and ESP32-S2 DFU. ST-LINK and J-Link are pending and not installed. Use only if your FTDI components are genuine; FTDI warns of possible irreversible damage to non-genuine components. A competing FT2232 channel A WinUSB INF blocks FTDI staging. Generic ESP-Prog is excluded. Native x64 only, the intersection of included drivers.

## Dependencies

- [`USB-Serial-Drivers-All-With-FTDI`](usb-serial-drivers-all-with-ftdi.md)
- [`USB-Debug-Drivers-All`](usb-debug-drivers-all.md)

Install globally from an elevated shell. The only download belonging to the metapackage is the pinned bucket LICENSE. Uninstalling this metapackage leaves dependencies installed. No independent settings, data, shortcuts or associations. Windows runtime is untested. Existing bundles are unchanged.

[Driver matrix](../research/board-driver-bundles.md) · [FTDI research](../research/ftdi-cdm.md) · [All packages](../../README.md#packages)
