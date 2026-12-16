# Board USB driver bundles and aliases

Research date: 14 December 2026. This catalog groups the verified and already packaged USB driver families by interface rather than assuming that a board brand determines its driver. Read the actual board revision, USB Hardware ID and selected Windows driver before installing. The bundles are convenience packages, not universal compatibility certifications.

## Real driver packages

| Package | Interface | Hardware ID examples | Architectures |
|---|---|---|---|
| [SiLabs-CP210x-Driver](../packages/silabs-cp210x-driver.md) | CP210x UART/VCP | 10C4:EA60 | x86, x64, ARM64 |
| [WCH-CH341SER-Driver](../packages/wch-ch341ser-driver.md) | CH340/CH341 UART/VCP | 1A86:7523, 5523 | x86, x64, ARM64 |
| [WCH-CH343SER-Driver](../packages/wch-ch343ser-driver.md) | CH343/CH9102 and other enhanced UART/VCP | 1A86:55D3, 55D4; 7523 REV_8234 for CH343C | x86, x64, ARM64 |
| [FTDI-CDM-Driver](../packages/ftdi-cdm-driver.md) | Genuine FTDI D2XX/VCP, stage only | 0403:6001, 6010 MI_00/01 | x86, x64, ARM64 |
| [Espressif-USB-JTAG-Driver](../packages/espressif-usb-jtag-driver.md) | Native USB JTAG WinUSB | 303A:1001 MI_02 | x86, x64 |
| [Espressif-ESP32-S2-Driver](../packages/espressif-esp32-s2-driver.md) | Native ESP32-S2 DFU WinUSB | 303A:0002 MI_02 | x64 |
| [Espressif-ESP-Prog-Driver](../packages/espressif-esp-prog-driver.md) | FT2232 channel A JTAG WinUSB, stage only | 0403:6010 MI_00 | x64 |

See [embedded driver archives](embedded-usb-drivers.md) for the four Espressif releases and the generic FT2232 ID overlap, and [WCH archive review](wch-ch343ser.md) for the new CH343SER 2.2 package. The board-specific source links and photographs are in [Heltec USB compatibility](heltec-usb-drivers.md).

## Search aliases

| Alias | Target | Scope |
|---|---|---|
| [CP210x-Driver](../packages/cp210x-driver.md) | SiLabs-CP210x-Driver | CP210x VCP |
| [CH341SER-Driver](../packages/ch341ser-driver.md) | WCH-CH341SER-Driver | CH340/CH341 VCP |
| [CH343SER-Driver](../packages/ch343ser-driver.md) | WCH-CH343SER-Driver | Enhanced WCH VCP |
| [Heltec-V1-USB-Driver](../packages/heltec-v1-usb-driver.md) | SiLabs-CP210x-Driver | V1 documented CP2102 bridge |
| [Heltec-V2-USB-Driver](../packages/heltec-v2-usb-driver.md) | SiLabs-CP210x-Driver | V2 CP2102 bridge |
| [Heltec-WiFi-Kit-32-V3-USB-Driver](../packages/heltec-wifi-kit-32-v3-usb-driver.md) | SiLabs-CP210x-Driver | WiFi Kit 32 V3 CP2102 bridge |
| [Heltec-V4-USB-Driver](../packages/heltec-v4-usb-driver.md) | Espressif-USB-JTAG-Driver | Native V4 JTAG only |
| [Heltec-Wireless-Tracker-V1.1-USB-Driver](../packages/heltec-wireless-tracker-v1.1-usb-driver.md) | Espressif-USB-JTAG-Driver | Native Tracker JTAG only; verify ID |
| [Heltec-Wireless-Tracker-V2-USB-Driver](../packages/heltec-wireless-tracker-v2-usb-driver.md) | Espressif-USB-JTAG-Driver | Native Tracker V2 JTAG only; verify ID |
| [FTDI-VCP-Driver](../packages/ftdi-vcp-driver.md) | FTDI-CDM-Driver | Both CDM components |
| [FTDI-D2XX-Driver](../packages/ftdi-d2xx-driver.md) | FTDI-CDM-Driver | Both CDM components |
| [CH343-Driver](../packages/ch343-driver.md) | WCH-CH343SER-Driver | CH343 VCP |
| [CH9102-Driver](../packages/ch9102-driver.md) | WCH-CH343SER-Driver | CH9102 VCP |
| [ESP32-S2-DFU-Driver](../packages/esp32-s2-dfu-driver.md) | Espressif-ESP32-S2-Driver | Native S2 DFU, x64 |
| [ESP-Prog-Driver](../packages/esp-prog-driver.md) | Espressif-ESP-Prog-Driver | Optional FT2232 debug interface, x64 |
| [ESP32-USB-JTAG-Driver](../packages/esp32-usb-jtag-driver.md) | Espressif-USB-JTAG-Driver | Native JTAG |
| [Heltec-V3-USB-Driver](../packages/heltec-v3-usb-driver.md) | SiLabs-CP210x-Driver | V3 CP2102 serial bridge |
| [Heltec-V4-USB-JTAG-Driver](../packages/heltec-v4-usb-jtag-driver.md) | Espressif-USB-JTAG-Driver | Native V4 JTAG |
| [Heltec-USB-Driver](../packages/heltec-usb-driver.md) | Heltec-Drivers-All | Existing two-driver Heltec bundle |

## Bundle matrix

The architectures below describe the common supported subset of all dependencies, not every board's MCU. All packages install globally in an elevated shell. They download only the pinned bucket LICENSE themselves.

| Bundle | CP210x | CH341SER | CH343SER | FTDI CDM | Native JTAG | S2 DFU | Windows |
|---|---|---|---|---|---|---|---|
| [Heltec-Drivers-All](../packages/heltec-drivers-all.md) | Yes | — | — | — | Yes | — | x86/x64 |
| [LILYGO-Drivers-All](../packages/lilygo-drivers-all.md) | Yes | Yes | Yes | — | Yes | — | x86/x64 |
| [Seeed-Drivers-All](../packages/seeed-drivers-all.md) | Yes | Yes | Yes | — | Yes | — | x86/x64 |
| [ESP32-Drivers-All](../packages/esp32-drivers-all.md) | Yes | Yes | Yes | — | Yes | Yes | x64 |
| [WCH-Drivers-All](../packages/wch-drivers-all.md) | — | Yes | Yes | — | — | — | x86/x64/ARM64 |
| [USB-Serial-Drivers-All](../packages/usb-serial-drivers-all.md) | Yes | Yes | Yes | — | — | — | x86/x64/ARM64 |
| [Espressif-Drivers-All](../packages/espressif-drivers-all.md) | — | — | — | — | Yes | Yes | x64 |
| [NodeMCU-Drivers-All](../packages/nodemcu-drivers-all.md) | Yes | Yes | — | — | — | — | x86/x64/ARM64 |
| [WEMOS-Drivers-All](../packages/wemos-drivers-all.md) | Yes | Yes | Yes | — | Yes | Yes | x64 |
| [M5Stack-Drivers-All](../packages/m5stack-drivers-all.md) | Yes | — | Yes | — | Yes | — | x86/x64 |
| [Arduino-Drivers-All](../packages/arduino-drivers-all.md) | Yes | Yes | Yes | Yes* | Optional | Optional | x86/x64/ARM64 |
| [DFRobot-Drivers-All](../packages/dfrobot-drivers-all.md) | Yes | Yes | Yes | Yes* | Optional | Optional | x86/x64/ARM64 |
| [Adafruit-Drivers-All](../packages/adafruit-drivers-all.md) | Yes | Yes | Yes | Yes* | Optional | Optional | x86/x64/ARM64 |
| [USB-Serial-Drivers-All-With-FTDI](../packages/usb-serial-drivers-all-with-ftdi.md) | Yes | Yes | Yes | Yes* | — | — | x86/x64/ARM64 |
| [USB-Debug-Drivers-All](../packages/usb-debug-drivers-all.md) | — | — | — | — | Yes | Yes | x64 |
| [Embedded-Drivers-All](../packages/embedded-drivers-all.md) | Yes | Yes | Yes | Yes* | Yes | Yes | x64 |

No bundle includes ESP-Prog/FT2232 WinUSB. FTDI CDM is available separately, in three opt-in vendor bundles and the two new opt-in serial/embedded bundles. **Yes*** means genuine FTDI components only: the upstream licence warns of irreversible damage to non-genuine components. Optional JTAG/DFU are suggestions, not dependencies. Existing USB-Serial-Drivers-All dependencies are unchanged; its documentation and suggestion now point to the optional FTDI path. WCH-Drivers-All covers the two packaged serial driver families, not every WCH product. The LILYGO and Seeed bundles have the same dependencies intentionally; they are independent search-friendly metapackages for different audiences.

```mermaid
flowchart LR
    L["LILYGO / Seeed bundles"] --> C["CP210x"]
    L --> W["CH341SER"]
    L --> N["CH343SER"]
    L --> J["Native ESP32 JTAG"]
    E["ESP32 bundle (x64)"] --> C
    E --> W
    E --> N
    E --> J
    E --> D["S2 DFU"]
    U["USB-Serial bundle"] --> C
    U --> W
    U --> N
    H["WCH bundle"] --> W
    H --> N
    P["ESP-Prog: optional, separate"] --> F["FT2232 MI_00"]
```

*Figure 1. Original dependency diagram; the real drivers retain their upstream signed files.*

## Umbrella bundles: actual dependency graph

```mermaid
flowchart TD
    E["Embedded-Drivers-All (x64; genuine FTDI only)"] --> S["USB-Serial-Drivers-All-With-FTDI"]
    E --> D["USB-Debug-Drivers-All (initial coverage)"]
    S --> B["USB-Serial-Drivers-All"]
    S --> F["FTDI-CDM-Driver"]
    B --> C["CP210x / CH341SER / CH343SER"]
    D --> P["Espressif-Drivers-All"]
    P --> J["Native ESP32 JTAG / ESP32-S2 DFU"]
    D -. pending .-> T["ST-LINK / J-Link"]
```

Dotted dependencies are not installed. ST-LINK and J-Link require standalone packages first. The new aliases and three umbrella bundles have only static validation; no Windows test has been recorded.

## Examples and exclusions

| Board or device | Documented or expected interface | Appropriate package or next check |
|---|---|---|
| [Heltec WiFi LoRa 32 V3](https://heltec.org/project/wifi-lora-32-v3) | CP2102 bridge | CP210x |
| [Heltec WiFi LoRa 32 V4](https://docs.heltec.org/en/node/esp32/wifi_lora_32/index.html) | Native Serial/JTAG | Native JTAG only for debug; CDC for normal serial |
| [LILYGO T3 LoRa32](https://wiki.lilygo.cc/products/t3-series/t3-lora32/) | CH9102 on documented revision | CH343SER; confirm other revisions separately |
| [Seeed Grove Vision AI V2](https://wiki.seeedstudio.com/grove_vision_ai_v2a/) | Vendor documents CH343SER | CH343SER |
| [Seeed XIAO ESP32-C6](https://wiki.seeedstudio.com/xiao_esp32c6_getting_started/) | Native USB; verify mode | Native JTAG if matching interface enumerates |
| [Classic Arduino Nano](https://support.arduino.cc/hc/en-us/articles/4405107443986-Classic-Nano-is-detected-as-unknown-FT232R-USB-UART-Windows) | FT232R on original board; clones may differ | FTDI CDM for genuine FTDI; CH341SER only for a matching clone |
| [RAK4631](https://docs.rakwireless.com/product-categories/wisblock/rak4631/bootloader-update/) | nRF52840 UF2/CDC where supported | Device-specific bootloader and Windows class driver |
| [ESP32-S2](https://docs.espressif.com/projects/esp-idf/en/latest/esp32s2/api-guides/dfu.html) | Native DFU | S2 DFU x64 package |
| ESP-PROG, Kaluga and WROVER kits | Generic FT2232 debug channel A | Select one explicitly; no generic bundle |

Native CDC/UF2 can work with inbox Windows class drivers. Do not install a third-party driver solely because the board brand matches the name of a bundle. Uninstalling an alias or bundle leaves dependencies installed. Remove individual drivers only after checking other matching devices and the driver's ownership record.

## Verification limits

The supplied ZIP hashes and CRC were checked; see the linked archive research for the differing signature verification methods. Three subsequent maintainer x64 tests confirmed installation of twelve bundles and PnPUtil addition of CH341SER, CH343SER and S2 DFU, including the live WCH URL. All thirteen aria2 failures recovered through the standard downloader. Physical binding, upgrade and removal remain pending; see [test evidence and expanded vendor matrix](embedded-board-coverage.md). The alias and bundle JSON and dependency graph are statically checked; no new driver binaries are introduced by metapackages. No fresh VirusTotal results or all-bucket comparison are claimed. The three FTDI-inclusive bundles installed on x64, but fresh FTDI CDM staging remains unverified; ST-LINK, J-Link and WCH CH347 non-UART support remain in TODO.

[Research index](README.md) · [All packages](../../README.md#packages)

## Remaining tasks

### Embedded boards and USB bridges

- [ ] **USB-Serial-Drivers-All-With-FTDI — validation**: initial bundle implemented; Windows installation, dependency staging and removal untested. Verify genuine FTDI and all supported architectures. See [board driver matrix](board-driver-bundles.md).

- [ ] **Arduino-Drivers-All — validation**: maintainer x64 install confirmed (1.0, hash and fallback OK); no new dependency install shown. Verify clean dependency installation with genuine FTDI hardware, binding, removal and other architectures. FTDI standalone runtime validation remains pending. See [research](embedded-board-coverage.md).
- [ ] **DFRobot-Drivers-All — validation**: maintainer x64 install confirmed (1.0, hash and fallback OK); no new dependency install shown. Verify clean dependency installation with genuine FTDI hardware, binding, removal and other architectures. FTDI standalone runtime validation remains pending. See [research](embedded-board-coverage.md).
- [ ] **Adafruit-Drivers-All — validation**: maintainer x64 install confirmed (1.0, hash and fallback OK); no new dependency install shown. Verify clean dependency installation with genuine FTDI hardware, binding, removal and other architectures. FTDI standalone runtime validation remains pending. See [research](embedded-board-coverage.md).
- [ ] **USB-Debug-Drivers-All — validation**: initial bundle implemented; Windows installation, dependency staging and removal untested. Add ST-LINK and J-Link only after standalone signed-driver packages and architecture checks are complete. See [board driver matrix](board-driver-bundles.md).
- [ ] **Embedded-Drivers-All — validation**: initial bundle implemented; Windows installation, dependency staging and removal untested. Add ST-LINK and J-Link only after standalone signed-driver packages and architecture checks are complete. See [board driver matrix](board-driver-bundles.md).
- [ ] **Board driver bundles — validation**: twelve bundles installed successfully on maintainer x64 Windows across three test runs; thirteen aria2 failures recovered via Scoop fallback (twelve pinned LICENSE downloads and one S2 ZIP). Test physical board binding, upgrades and removal, and diagnose aria2 separately. See [test evidence](embedded-board-coverage.md).
