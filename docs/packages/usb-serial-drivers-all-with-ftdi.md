# USB-Serial-Drivers-All-With-FTDI

| | |
|---|---|
| Manifest | [`bucket/USB-Serial-Drivers-All-With-FTDI.json`](../../bucket/USB-Serial-Drivers-All-With-FTDI.json) |
| Upstream | Existing driver packages in this bucket |
| Install | `scoop install -g gesu/USB-Serial-Drivers-All-With-FTDI` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=USB-Serial-Drivers-All-With-FTDI) (`unigetui://package?manager=scoop&source=gesu&id=USB-Serial-Drivers-All-With-FTDI`) |

**Explicit opt-in; genuine FTDI only.** Adds FTDI CDM to the existing serial bundle without changing its dependencies. Use only if your FTDI components are genuine; FTDI warns that non-genuine components may be irretrievably damaged. A competing FT2232 channel A WinUSB INF blocks FTDI staging. Windows x86, x64, ARM64 subject to all dependencies and their downloader support.

## Dependencies

- [`USB-Serial-Drivers-All`](usb-serial-drivers-all.md)
- [`FTDI-CDM-Driver`](ftdi-cdm-driver.md)

Install globally from an elevated shell. The only download belonging to the metapackage is the pinned bucket LICENSE. Uninstalling this metapackage leaves dependencies installed. No independent settings, data, shortcuts or associations. Windows runtime is untested. Existing bundles are unchanged.

[Driver matrix](../research/board-driver-bundles.md) · [FTDI research](../research/ftdi-cdm.md) · [All packages](../../README.md#packages)
