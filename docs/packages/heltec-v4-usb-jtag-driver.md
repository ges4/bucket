# Heltec-V4-USB-JTAG-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-V4-USB-JTAG-Driver.json`](../../bucket/Heltec-V4-USB-JTAG-Driver.json) |
| Upstream | [espressif/esp-win-usb-drivers](https://github.com/espressif/esp-win-usb-drivers) |
| Install | `scoop install -g gesu/Heltec-V4-USB-JTAG-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-V4-USB-JTAG-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-V4-USB-JTAG-Driver`) |

An alias of [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md). The V4 no longer has the V3's CP2102 bridge. This alias is for its native JTAG interface, not for serial flashing or for every Heltec board.

The only download is the bucket's pinned LICENSE; no duplicate driver or installer is shipped. Install globally from an elevated x86/x64 Windows shell. `scoop uninstall -g Heltec-V4-USB-JTAG-Driver` removes only the alias, leaving the target installed. No independent settings, file associations or shortcuts.

See the [USB driver compatibility research](../research/heltec-usb-drivers.md) for board-specific details and hardware IDs.

[All packages](../../README.md#packages)
