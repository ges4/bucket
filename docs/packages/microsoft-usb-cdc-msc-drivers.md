# Microsoft-USB-CDC-MSC-Drivers

| | |
|---|---|
| Manifest | [`bucket/Microsoft-USB-CDC-MSC-Drivers.json`](../../bucket/Microsoft-USB-CDC-MSC-Drivers.json) |
| Upstream | [Microsoft USB classes](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/supported-usb-classes) |
| Install | `scoop install -g gesu/Microsoft-USB-CDC-MSC-Drivers` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Microsoft-USB-CDC-MSC-Drivers) (`unigetui://package?manager=scoop&source=gesu&id=Microsoft-USB-CDC-MSC-Drivers`) |

Dependency-only bundle for [CDC](microsoft-usb-cdc-driver.md) and [MSC](microsoft-usb-msc-driver.md) inbox validation. It does not include UASP or WinUSB. UF2 is a firmware format, not a driver. Native data wiring and compatible firmware/bootloader are required. No independent settings, data, shortcuts or associations. Only the pinned bucket LICENSE is downloaded. Force-update the individual checks to rerun them; uninstall leaves dependency markers and Windows drivers unchanged. Existing checker standalone AMD64 test passed, but this bundle and physical binding have not been tested.

If Microsoft-USB-UF2-Drivers is already installed, install Microsoft-USB-CDC-MSC-Drivers globally, force-update any installed board aliases, and uninstall the retired bundle; see [CHANGELOG](../../CHANGELOG.md).

[Mesh node USB driver research](../research/mesh-node-usb-drivers.md) · [All packages](../../README.md#drivers)
