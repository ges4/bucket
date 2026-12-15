# Heltec-Mesh-Node-T1-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-Mesh-Node-T1-USB-Driver.json`](../../bucket/Heltec-Mesh-Node-T1-USB-Driver.json) |
| Upstream | [Heltec Mesh Node documentation](https://meshtastic.org/docs/hardware/devices/heltec-automation/mesh-node/); [Microsoft Learn](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/supported-usb-classes) |
| Install | `scoop install -g gesu/Heltec-Mesh-Node-T1-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-Mesh-Node-T1-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-Mesh-Node-T1-USB-Driver`) |

Board-specific validation bundle for the nRF52840-based Heltec Mesh Node T1. USB CDC supports compatible serial firmware and USB Mass Storage supports the UF2 bootloader. UF2 is a firmware format, not a separate Windows driver. UASP, WinUSB and CP210x are not dependencies.

Dependencies:

- [`Microsoft-USB-CDC-Driver`](microsoft-usb-cdc-driver.md)
- [`Microsoft-USB-MSC-Driver`](microsoft-usb-msc-driver.md)

This dependency-only metapackage downloads the pinned bucket LICENSE and has no independent payload, settings, associations, shortcut or uninstall hook. To rerun validation, force-update each dependency individually; existing dependency markers do not certify present-day driver health. Windows 10/11 intended; standalone checks passed on AMD64 Windows build 26100 on 15 Dec 2026, but actual Scoop bundle lifecycle and physical binding remain untested. Uninstall leaves the dependencies and Windows drivers unchanged.

[Windows inbox USB driver research](../research/windows-inbox-usb-drivers.md) · [All packages](../../README.md#packages)
