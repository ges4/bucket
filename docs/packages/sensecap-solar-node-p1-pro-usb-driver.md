# SenseCAP-Solar-Node-P1-Pro-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/SenseCAP-Solar-Node-P1-Pro-USB-Driver.json`](../../bucket/SenseCAP-Solar-Node-P1-Pro-USB-Driver.json) |
| Upstream | [SenseCAP Solar Node P1-Pro](https://wiki.seeedstudio.com/get_started_with_meshtastic_solar_node/) |
| Install | `scoop install -g gesu/SenseCAP-Solar-Node-P1-Pro-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SenseCAP-Solar-Node-P1-Pro-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=SenseCAP-Solar-Node-P1-Pro-USB-Driver`) |

Alias of [Microsoft-USB-CDC-MSC-Drivers](microsoft-usb-cdc-msc-drivers.md), for optional Windows inbox CDC and MSC validation. Vendor P1-Pro DFU/UF2; use exact firmware.

Windows 10/11 intended. Native data wiring and the appropriate firmware/bootloader are required; CDC and UF2 need not be active at the same time. No board firmware, driver binaries, settings, associations, shortcut or uninstall hook. The only download is the pinned bucket LICENSE. Version 1.0 is a marker, not a Windows component version. Force-update the individual CDC and MSC checks to rerun them; uninstall leaves dependency markers and Windows drivers unchanged. Existing checker standalone AMD64 test passed, but this alias and actual hardware binding have not been tested.

If the previous bundle is installed, install Microsoft-USB-CDC-MSC-Drivers globally, force-update any installed board aliases, and uninstall the retired bundle; see [CHANGELOG](../../CHANGELOG.md).

[Mesh node USB driver research](../research/mesh-node-usb-drivers.md) · [All packages](../../README.md#drivers)
