# Heltec-Wireless-Tracker-V1.1-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-Wireless-Tracker-V1.1-USB-Driver.json`](../../bucket/Heltec-Wireless-Tracker-V1.1-USB-Driver.json) |
| Upstream | [Heltec Wireless Tracker V1.1](https://docs.heltec.org/en/node/esp32/wireless_tracker/frequently_asked_questions.html); [Espressif](https://github.com/espressif/esp-win-usb-drivers) |
| Install | `scoop install -g gesu/Heltec-Wireless-Tracker-V1.1-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-Wireless-Tracker-V1.1-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-Wireless-Tracker-V1.1-USB-Driver`) |

An alias of [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md) for the Heltec Wireless Tracker V1.1 native USB JTAG debug interface, only if USB VID_303A&PID_1001&MI_02 enumerates. Heltec documents native USB; actual hardware binding has not been tested. Native USB CDC serial normally works through the inbox Windows driver. This is not a COM-port driver and is not required for ordinary flashing on modern Windows.

Global elevated Windows x86/x64 only. The alias downloads only the pinned bucket LICENSE. Uninstalling it leaves the target installed. No independent settings, data, shortcuts or associations. Alias runtime is untested.

[Heltec board compatibility](../research/heltec-usb-drivers.md) · [All packages](../../README.md#packages)
