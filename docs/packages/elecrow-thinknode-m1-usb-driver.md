# Elecrow-ThinkNode-M1-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Elecrow-ThinkNode-M1-USB-Driver.json`](../../bucket/Elecrow-ThinkNode-M1-USB-Driver.json) |
| Upstream | [Elecrow ThinkNode M1](https://static-cdn.elecrow.com/wiki/ThinkNode-M1_Transceiver_Device%28Meshtastic%29_Power_By_nRF52840.html) |
| Install | `scoop install -g gesu/Elecrow-ThinkNode-M1-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Elecrow-ThinkNode-M1-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Elecrow-ThinkNode-M1-USB-Driver`) |

Alias of [Microsoft-USB-CDC-MSC-Drivers](microsoft-usb-cdc-msc-drivers.md), for optional Windows inbox CDC and MSC validation. Vendor programming USB and official model-specific UF2 target.

Windows 10/11 intended. Native data wiring and the appropriate firmware/bootloader are required; CDC and UF2 need not be active at the same time. No board firmware, driver binaries, settings, associations, shortcut or uninstall hook. The only download is the pinned bucket LICENSE. Version 1.0 is a marker, not a Windows component version. Force-update the individual CDC and MSC checks to rerun them; uninstall leaves dependency markers and Windows drivers unchanged. Existing checker standalone AMD64 test passed, but this alias and actual hardware binding have not been tested.

If the previous bundle is installed, install Microsoft-USB-CDC-MSC-Drivers globally, force-update any installed board aliases, and uninstall the retired bundle; see [CHANGELOG](../../CHANGELOG.md).

[Mesh node USB driver research](../research/mesh-node-usb-drivers.md) · [All packages](../../README.md#drivers)
