# Heltec-Mesh-Node-T114-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-Mesh-Node-T114-USB-Driver.json`](../../bucket/Heltec-Mesh-Node-T114-USB-Driver.json) |
| Upstream | [Heltec Mesh Node T114](https://meshtastic.org/docs/hardware/devices/heltec-automation/mesh-node/) |
| Install | `scoop install -g gesu/Heltec-Mesh-Node-T114-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-Mesh-Node-T114-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-Mesh-Node-T114-USB-Driver`) |

Alias of [Microsoft-USB-UF2-Drivers](microsoft-usb-uf2-drivers.md), for optional Windows inbox CDC and MSC validation. Documented UF2 target; verify exact revision and firmware.

Windows 10/11 intended. Native data wiring and the appropriate firmware/bootloader are required; CDC and UF2 need not be active at the same time. No board firmware, driver binaries, settings, associations, shortcut or uninstall hook. The only download is the pinned bucket LICENSE. Version 1.0 is a marker, not a Windows component version. Force-update the individual CDC and MSC checks to rerun them; uninstall leaves dependency markers and Windows drivers unchanged. Existing checker standalone AMD64 test passed, but this alias and actual hardware binding have not been tested.

[Mesh node USB driver research](../research/mesh-node-usb-drivers.md) · [All packages](../../README.md#drivers)
