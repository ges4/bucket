# Heltec-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-USB-Driver.json`](../../bucket/Heltec-USB-Driver.json) |
| Upstream | Silicon Labs and Espressif |
| Install | `scoop install -g gesu/Heltec-USB-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-USB-Driver`) |

An alias of [`Heltec-Drivers-All`](heltec-drivers-all.md). Search-friendly name for the two-driver bundle, not a separate Heltec-authored driver. It does not cover every Heltec board or replace Windows CDC/UF2 support.

The only download is the bucket's pinned LICENSE; no duplicate driver or installer is shipped. Install globally from an elevated x86/x64 Windows shell. `scoop uninstall -g Heltec-USB-Driver` removes only the alias, leaving the target installed. No independent settings, file associations or shortcuts.

See the [USB driver compatibility research](../research/heltec-usb-drivers.md) for board-specific details and hardware IDs.

[All packages](../../README.md#packages)
