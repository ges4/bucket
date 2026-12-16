# Embedded boards: vendor coverage and Windows installation evidence

Research date: 14 December 2026. This is a staged coverage plan, not a universal compatibility certification. Existing signed packages are reused; a board name is not a hardware ID.

## Maintainer's Windows x64 test

PowerShell 7.7.1, Scoop global installation, 14 December 2026. The supplied console log records successful download/hash verification, extraction, pre-install checks and PnPUtil addition for three packages.

| Package | Version | Published INF | Result |
|---|---|---|---|
| WCH-CH341SER-Driver | 3.9.2024.9 | oem61.inf | Added |
| WCH-CH343SER-Driver | 2.2.2026.05 | oem64.inf | Added |
| Espressif-ESP32-S2-Driver | 1.0.0.0 | oem65.inf | Added |

LILYGO-Drivers-All, Seeed-Drivers-All, ESP32-Drivers-All, WCH-Drivers-All and USB-Serial-Drivers-All all installed successfully at version 1.0. The log does not show a new CP210x or native JTAG installation; it cannot establish their current installed versions. No ESP-Prog installation, physical device binding, serial/DFU session, update or uninstall was tested.

Six aria2 downloads returned error 1: the five pinned LICENSE files from raw.githubusercontent.com and the ESP32-S2 ZIP from github.com. Scoop's standard downloader succeeded for all six, and the hashes passed. Both WCH downloads succeeded directly with aria2. The generic error does not establish a DNS, TLS, firewall or proxy cause. Do not change all manifests or disable aria2 globally on this evidence alone. To isolate the issue, compare aria2 and curl against the same pinned URL and capture aria2 debug logging; do not publish personal paths or proxy credentials.

The WCH current vendor URL, archive hash, manifest Authenticode gate and x64 driver-store installation are now confirmed by the maintainer's log. This is not a separate full catalog membership audit or proof of hardware operation. ARM64/x86 and removal remain untested.

## Second Windows x64 test

The second maintainer log confirms successful installation of Espressif-Drivers-All, NodeMCU-Drivers-All, WEMOS-Drivers-All and M5Stack-Drivers-All (all 1.0). Each pinned LICENSE download failed under aria2 with error 1, succeeded via Scoop's default downloader, and passed the hash check. No new dependency installation is shown. Combined with the first run, nine bundles are confirmed installed and ten aria2 attempts failed and recovered (nine LICENSE files and one ESP32-S2 ZIP). No physical device binding, update or uninstall was tested. The raw console log is not published because it contains local user paths.

## Third Windows x64 test

The maintainer's third log confirms Arduino-Drivers-All, DFRobot-Drivers-All and Adafruit-Drivers-All (all 1.0) installed successfully. The three pinned LICENSE downloads failed with aria2 error 1, recovered via Scoop fallback and passed SHA-256. No new dependency installation is shown; this does not establish FTDI driver-store addition or hardware binding. Cumulative result: twelve successful bundle installs and thirteen recovered aria2 errors (twelve LICENSE files and one S2 ZIP). Physical binding, fresh dependency installation, upgrades and removal remain untested. Raw logs are not published.

## Manufacturer matrix and decisions

| Proposed bundle | Documented devices and paths | Decision |
|---|---|---|
| Espressif-Drivers-All | Native USB JTAG and S2 DFU, distinct interfaces; [ESP32-S2 DFU](https://docs.espressif.com/projects/esp-idf/en/latest/esp32s2/api-guides/dfu.html) | Native drivers only, x64; exclude generic FT2232 |
| NodeMCU-Drivers-All | [NodeMCU DevKit v1.0](https://github.com/nodemcu/nodemcu-devkit-v1.0); [ESP8266 community wiki](https://esp8266.com/wiki/doku.php?id=nodemcu) documents CP2102 and CH340 variants | CP210x + CH341SER; x86/x64/ARM64 |
| WEMOS-Drivers-All | [D1 mini](https://docs.wemos.cc/en/latest/d1/d1_mini.html) and [D32](https://www.wemos.cc/en/latest/d32/d32.html) CH340; [S3 MINI PRO](https://docs.wemos.cc/en/latest/s3/s3_mini_pro.html) native USB candidate; [S2 series DFU guide](https://docs.wemos.cc/en/latest/tutorials/s2/get_started_with_arduino_s2.html) | Include CH341SER, native JTAG and S2 DFU (x64); CP210x for older/third-party LOLIN32 revisions and CH343SER as optional broad bridge coverage, not confirmed for every official board |
| M5Stack-Drivers-All | [Basic](https://docs.m5stack.com/en/core/Basic) CP2104 or CH9102; [CoreS3-SE](https://docs.m5stack.com/en/core/CoreS3-SE) USB Serial/JTAG | CP210x + CH343SER + native JTAG; x86/x64 |
| Arduino-Drivers-All | [Classic Nano](https://support.arduino.cc/hc/en-us/articles/4405107443986-Classic-Nano-is-detected-as-unknown-FT232R-USB-UART-Windows) FT232R; [Uno Rev3](https://docs.arduino.cc/retired/boards/arduino-uno-rev3-with-long-pins/) ATmega16U2; clones may use CH340/CH9102 | Implemented opt-in serial bundle with FTDI CDM; CDC does not need a separate generic driver on modern Windows |
| DFRobot-Drivers-All | [FireBeetle ESP32](https://wiki.dfrobot.com/dfr0478/docs/19899) CH340; [DFRduino Nano](https://wiki.dfrobot.com/dfr0010/docs/19997) FT232RL; [robot arm documentation](https://wiki.dfrobot.com/rob0182/docs/23129) CP2104/CH9102 | Implemented opt-in serial bundle with FTDI; native JTAG/DFU optional only for matching hardware. Robot arm documentation is not evidence for every DFRobot board |
| Adafruit-Drivers-All | [WCH guide](https://learn.adafruit.com/how-to-install-drivers-for-wch-usb-to-serial-chips-ch9102f-ch9102) CH9102/CP210x revisions; [Windows driver guide](https://learn.adafruit.com/adafruit-arduino-ide-setup/windows-driver-installation) FTDI and older Windows board INFs | Implemented opt-in serial bundle with FTDI; old Windows INFs are excluded on modern Windows |
| RAK-Drivers-All | [RAK4631 UF2 bootloader](https://docs.rakwireless.com/product-categories/wisblock/rak4631/bootloader-update/) | No blanket vendor package yet; native UF2/CDC generally inbox on Windows 10/11. Identify other RAK board/adapter IDs before adding dependencies |
| STM32-Drivers-All | [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html) ST-LINK/V2/V2-1/V3, Nucleo/Discovery | Wait for signed ST package, review other STM32 DFU/CDC paths |
| Nordic-Drivers-All | [nRF Util prerequisites](https://docs.nordicsemi.com/r/bundle/nrfutil/page/guides/installing.html/prerequisites) legacy J-Link probe driver and separate nrf-device-lib driver for dongle | Wait for verified driver archives; do not confuse SWD probes with nRF52840 UF2/CDC |
| USB-Debug-Drivers-All | Native Espressif JTAG/S2 DFU, future ST-LINK and J-Link | Initial bundle implemented with Espressif native drivers; ST and SEGGER remain pending; generic FT2232 excluded |
| Embedded-Drivers-All | Serial and debug umbrella | Initial x64 umbrella implemented with the opt-in FTDI serial bundle and native debug bundle; ST and SEGGER remain pending |

The four ready bundles above are now implemented: [Espressif](../packages/espressif-drivers-all.md), [NodeMCU](../packages/nodemcu-drivers-all.md), [WEMOS](../packages/wemos-drivers-all.md) and [M5Stack](../packages/m5stack-drivers-all.md). Their manifests and direct dependency names were statically checked, and a second maintainer x64 Windows run on 14 December confirmed successful installation of all four at version 1.0. See the [updated bundle matrix](board-driver-bundles.md).

## Remaining upstream driver research

| Candidate | Official source / findings | Next action |
|---|---|---|
| FTDI-CDM-Driver | [VCP downloads](https://ftdichip.com/drivers/vcp-drivers/) have inconsistent indexed snapshots; newer listing gives 2.12.36.20 Desktop and Universal (2025-03-04), including ARM64; D2XX/VCP use bus and port drivers | Obtain official x86/x64 and ARM64 archives, compare newer Microsoft Catalog variants by exact IDs, not just version. Check both INFs/CATs and license. Never force a switch of FT2232 JTAG interfaces |
| ST-LINK-USB-Driver | [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html) currently lists 2.0.2 | Windows 10/11 x86/x64 per vendor; supplied original candidate ZIP verified offline (3 INFs, 6 ST catalogs); Windows trust, kernel policy and binding pending. See [ST-LINK research](st-link-usb.md) |
| SEGGER-J-Link | [Downloads](https://www.segger.com/downloads/jlink), [installer](https://kb.segger.com/J-Link_Installer), [Windows ARM](https://kb.segger.com/J-Link_on_Windows_ARM) | NSIS installer with optional driver installation; ARM64 requires WinUSB mode. Confirm license, current installer hashes and separate legacy driver vs full tooling before declaring dependencies |
| WCH-CH347-Driver | [CH347](https://www.wch-ic.com/products/CH347.html) | UART is already covered by CH343SER matching IDs; verify separate SPI/I2C/JTAG interfaces and signed downloads |

A candidate FTDI desktop archive URL is https://ftdichip.com/wp-content/uploads/2023/09/CDM-v2.12.36.4-WHQL-Certified.zip (reported by a third-party link; host is official, live download not verified). Local DNS resolution for ftdichip.com failed. The maintainer's direct request for that older ZIP returned HTTP 403. Newer indexed [FTDI listing](https://ftdichip.com/drivers/vcp-drivers/?x=6805) gives 2.12.36.20 dated 2025-03-04; direct access could not be verified and older indexed snapshots remain inconsistent. [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=usb+serial+converter+ftdi+10) independently lists USB driver 2.12.36.20 (2024-10-27). [ATAC's FTDI download page](https://atac.com.tw/de/5203/ftdi-vcp-driver/) lists these alternative desktop archive candidates:

| Architecture | Unverified third-party copy |
|---|---|
| x86/x64 | [CDM-v2.12.36.20-WHQL-Certified.zip](https://www.atac.com.tw/wp-content/uploads/CDM-v2.12.36.20-WHQL-Certified.zip) |
| ARM64 | [CDM-v2.12.36.20-for-ARM64-WHQL-Certified.zip](https://www.atac.com.tw/wp-content/uploads/CDM-v2.12.36.20-for-ARM64-WHQL-Certified.zip) |

These are linked by an adapter vendor, not established byte-identical FTDI mirrors. Prefer FTDI's official source or appropriately matched Microsoft Catalog packages for the final manifest. Download for inspection only; verify both bus and port INFs/CATs, trust, architecture, licence, hardware IDs and hashes before installation. Both ATAC archives have subsequently been supplied and inspected offline. See [FTDI CDM archive review](ftdi-cdm.md) for hashes, catalog content signature results, hardware IDs and the genuine-component licence warning. The maintainer subsequently reported Valid Windows Authenticode status for all four catalogs. Official byte equivalence, full catalog membership, VirusTotal and runtime remain pending. The separate FTDI package uses maintainer-approved, hash-pinned ATAC archives. Arduino, DFRobot and Adafruit are now explicit opt-in bundles with FTDI CDM, CP210x, CH341SER and CH343SER. They require genuine FTDI components; debug/DFU suggestions are not automatic dependencies. Existing USB-Serial-Drivers-All and other previously installed bundle dependencies are unchanged. The new opt-in serial variant and Embedded-Drivers-All explicitly include FTDI; both remain untested. The third x64 test confirms the three metapackages installed, but not a fresh FTDI installation. See [bundle matrix](board-driver-bundles.md).

```mermaid
flowchart TD
    A["Embedded-Drivers-All (x64; opt-in)"] --> B["USB-Serial-Drivers-All-With-FTDI"]
    A --> C["USB-Debug-Drivers-All"]
    B --> U["USB-Serial-Drivers-All"]
    U --> D["CP210x / CH341SER / CH343SER"]
    B --> E["FTDI CDM (genuine only)"]
    C --> F["Native JTAG / S2 DFU"]
    C -. pending .-> G["ST-LINK / J-Link"]
    H["ESP-Prog (separate)"] --> I["Generic FT2232 MI_00"]
```

*Current initial dependency graph; dotted edges are not installed dependencies. Product photos and diagrams are available in linked manufacturer pages.*

[Existing bundle matrix](board-driver-bundles.md) · [Research index](README.md)

## Remaining tasks

- [ ] **RAK-Drivers-All**: Identify actual non-inbox USB interfaces across RAK boards; avoid empty bundle. See [vendor coverage research](embedded-board-coverage.md).

- [ ] **STM32-Drivers-All**: Verify STSW-LINK009 signed archive and STM32 DFU scope. See [vendor coverage research](embedded-board-coverage.md).
- [ ] **Nordic-Drivers-All**: Verify SEGGER and Nordic nrf-device-lib driver requirements. See [vendor coverage research](embedded-board-coverage.md).
