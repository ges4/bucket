# Heltec-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Heltec-Drivers-All.json`](../../bucket/Heltec-Drivers-All.json) |
| Upstream | Silicon Labs and Espressif |
| Install | `scoop install -g gesu/Heltec-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-Drivers-All`) |

A metapackage for the documented USB interfaces of Heltec ESP32 boards. It downloads only the bucket's pinned LICENSE and installs the two existing driver packages as dependencies; their INF files remain separate and unmodified.

| Package | Interface | Example |
|---|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x USB-to-UART VCP | WiFi LoRa 32 V3 |
| [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md) | ESP32 USB JTAG (WinUSB, MI_02) | WiFi LoRa 32 V4 |

Windows x86 and x64 only, limited by the JTAG package. Native serial CDC on modern Windows uses its inbox driver; nRF52840 boards (T1, T114, T096) do not need either driver for normal UF2/CDC operation. WCH bridges, external debuggers and custom USB IDs are outside this bundle. This is not a universal driver for every Heltec board. Install individual packages when only one interface is needed.

Global install from an elevated shell; uninstalling the metapackage leaves both drivers installed. Remove the individual packages only when no device or other application needs them. No independent data, settings, associations or shortcuts.

See the [USB driver compatibility research](../research/heltec-usb-drivers.md) for board-specific details and hardware IDs.

[All packages](../../README.md#packages)
