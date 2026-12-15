# Microsoft-USB-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Microsoft-USB-Drivers-All.json`](../../bucket/Microsoft-USB-Drivers-All.json) |
| Upstream | [Microsoft Learn](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/supported-usb-classes) |
| Install | `scoop install -g gesu/Microsoft-USB-Drivers-All` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Microsoft-USB-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Microsoft-USB-Drivers-All`) |

A convenience bundle of the four independent Windows inbox validation packages.

Dependencies:

- [`Microsoft-USB-CDC-Driver`](microsoft-usb-cdc-driver.md)
- [`Microsoft-USB-MSC-Driver`](microsoft-usb-msc-driver.md)
- [`Microsoft-USB-UASP-Driver`](microsoft-usb-uasp-driver.md)
- [`Microsoft-WinUSB-Driver`](microsoft-winusb-driver.md)

This dependency-only metapackage downloads the pinned bucket LICENSE and has no independent payload, settings, associations, shortcut or uninstall hook. To rerun validation, force-update each dependency individually; existing dependency markers do not certify present-day driver health. Windows 10/11 intended; standalone checks passed on AMD64 Windows build 26100 on 15 Dec 2026, but actual Scoop bundle lifecycle and physical binding remain untested. Uninstall leaves the dependencies and Windows drivers unchanged.

[Windows inbox USB driver research](../research/windows-inbox-usb-drivers.md) · [All packages](../../README.md#packages)
