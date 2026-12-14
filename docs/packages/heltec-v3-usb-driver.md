# Heltec-V3-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-V3-USB-Driver.json`](../../bucket/Heltec-V3-USB-Driver.json) |
| Upstream | [Silicon Labs CP210x](https://www.silabs.com/software-and-tools/usb-to-uart-bridge-vcp-drivers); [Heltec V3](https://heltec.org/project/wifi-lora-32-v3) |
| Install | `scoop install -g gesu/Heltec-V3-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-V3-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-V3-USB-Driver`) |

An alias of [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md), for the CP2102 USB-to-UART bridge on Heltec WiFi LoRa 32 V3 (standard USB VID_10C4&PID_EA60). Alias version 1.0 follows the target, currently 11.6.0.420, without an independent version pin. Downloads only the pinned bucket LICENSE.

Install globally from an elevated shell. Windows 10 1803 or later, x86/x64/ARM64 subject to target and downloader support. The V3 ROM serial bootloader is not USB DFU. For V4 native debug see [Heltec-V4-USB-JTAG-Driver](heltec-v4-usb-jtag-driver.md).

Uninstalling the alias leaves the target and dependencies installed. No independent settings, data, shortcuts or associations. Target x64 update and active INF were confirmed earlier; alias installation and non-x64 downloader remain untested.

[Heltec V3 research](../research/heltec-v3-usb.md) · [Board compatibility](../research/heltec-usb-drivers.md) · [All packages](../../README.md#packages)
