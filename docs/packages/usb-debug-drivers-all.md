# USB-Debug-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/USB-Debug-Drivers-All.json`](../../bucket/USB-Debug-Drivers-All.json) |
| Upstream | Existing driver packages in this bucket |
| Install | `scoop install -g gesu/USB-Debug-Drivers-All` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=USB-Debug-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=USB-Debug-Drivers-All`) |

**Initial debug coverage only.** Initial coverage is the two packaged Espressif native interfaces. ST-LINK and SEGGER J-Link are not included yet; their separate packages are pending. Generic ESP-Prog FT2232 WinUSB is intentionally excluded. Native x64 only due to S2 DFU. Native CDC/UF2 may already work with Windows inbox drivers.

## Dependencies

- [`Espressif-Drivers-All`](espressif-drivers-all.md)

Install globally from an elevated shell. The only download belonging to the metapackage is the pinned bucket LICENSE. Uninstalling this metapackage leaves dependencies installed. No independent settings, data, shortcuts or associations. Windows runtime is untested. Existing bundles are unchanged.

[Driver matrix](../research/board-driver-bundles.md) · [FTDI research](../research/ftdi-cdm.md) · ## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/USB-Debug-Drivers-All.json` (version `1.0`):

> Initial coverage is the two packaged Espressif native interfaces. ST-LINK and SEGGER J-Link are not included yet; their separate packages are pending. Generic ESP-Prog FT2232 WinUSB is intentionally excluded. Native x64 only due to S2 DFU. Native CDC/UF2 may already work with Windows inbox drivers.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
