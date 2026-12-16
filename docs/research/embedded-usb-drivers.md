# Embedded USB drivers: Espressif and WCH archive review

Research date: 14 December 2026. The maintainer downloaded the five archives from the official Espressif release URLs and the Seeed documentation mirror. The uploaded ZIPs were independently hashed and CRC-tested; all ZIP, INF and CAT SHA-256 values match the Windows report. All six catalog signatures were reported Valid on the maintainer's Windows installation. No driver was installed.

## Archive evidence

| Archive | Bytes | SHA-256 |
|---|---:|---|
| [ESP-PROG](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP-PROG_v1.0.0.0) | 13,712 | `b8992e8e06dd4cf228a0509da5f1b096ecf439cfd90697acf3152bb37ae3a8c5` |
| [ESP32-S2](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP32-S2_v1.0.0.0) | 9,366 | `5878e019324d3ecb57f60b46caa102e2ab01f560f8fef09e33ca31d87ef950a4` |
| [ESP32-S2 Kaluga](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP32-S2-KALUGA-KIT_v1.0.0.0) | 9,437 | `7a48d4a350c5398dc8d3f65e8890357ffcd89fe3bfffbb35b159ff25e0bd8041` |
| [ESP WROVER Kit](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP-WROVER-KIT_v1.0.0.0) | 9,434 | `ce6564ed62150417d979eb7bb2b6d947c2c4a602ecf672344cf85e140a84f5c0` |
| [CH343SER Seeed reference](https://files.seeedstudio.com/wiki/grove-vision-ai-v2/res/CH343SER.ZIP) | 566,894 | `f57328f58769899aecda4b4192a8c288ab3bfd2198f1e157f4ef14a1b6020b35` |

The four Espressif CATs have the reported signer Espressif Systems (Shanghai) Co., Ltd., certificate thumbprint A29AF09D98CC733E44C9F358D147F3246A574BEE, DigiCert chain and timestamp. Their raw INF SHA-256 digests are present in the corresponding CAT bytes. This byte-level observation is not a full catalog membership or Windows kernel-policy signature verification. WCH's two catalogs have Microsoft Windows Hardware Compatibility Publisher signatures. No VirusTotal lookup or installation was performed in this review.

## Interface overlap

| INF | Driver date / version | USB hardware ID | Architecture |
|---|---|---|---|
| esp-prog.inf | 2024-07-26 / 1.0.0.0 | 0403:6010 MI_00 | amd64 |
| esp32s2-kaluga.inf | 2024-07-01 / 1.0.0.0 | 0403:6010 MI_00 | amd64 |
| esp-wrover-kit.inf | 2024-07-01 / 1.0.0.0 | 0403:6010 MI_00 | amd64 |
| esp32s2.inf | 2024-07-08 / 1.0.0.0 | 303A:0002 MI_02 | amd64 |

All four use the inbox WinUSB service and device interface GUID {9f543223-cede-4fa3-b376-a25ce9a30e74}. The three FT2232 INF files were decoded and diffed line by line: differences are CatalogFile, DriverVer date, DiskName and DeviceName. Install sections, services, hardware ID and interface GUID match. Their separate signatures and catalog files must remain intact.

```mermaid
flowchart TD
    A["FT2232 0403:6010"] --> B["MI_00: channel A"]
    A --> C["Channel B: leave existing UART driver"]
    B --> D["Choose one driver"]
    D --> E["FTDI driver, normal use"]
    D --> F["WinUSB for intended JTAG use"]
    F --> G["ESP-PROG / Kaluga / WROVER alternatives"]
```

The generic ID does not identify a board brand. Staging without /install avoids asking PnPUtil to immediately update matched devices, but Windows may still select the new driver during later enumeration. Do not combine the three alternatives, automatically bind unrelated FTDI hardware, or replace channel B. The [ESP-PROG package](../packages/espressif-esp-prog-driver.md) uses stage-only installation and rejects known alternate catalog names; the other two archives are documented alternatives, not separately installed packages. Their names are not asserted to be interchangeable for all software. The [ESP32-S2 package](../packages/espressif-esp32-s2-driver.md) targets the distinct DFU interface; [native Serial/JTAG](../packages/espressif-usb-jtag-driver.md) is a different ID (303A:1001).

## WCH CH343SER: reference versus current

The Seeed archive contains identical CH343SER.INF files in Driver and Driver/WIN 1X, version 1.8.2023.09 dated 2023-09-09, with different catalogs and binaries in the two layouts. PE machine inspection confirms x86, amd64 and ARM64 SYS files. Some ARM64 models in the INF refer to undecorated sections; actual support per ID must be checked with the current package. Do not blindly install both layouts or run bundled setup executables.

| Chip | Selected ID in old INF |
|---|---|
| CH342 | 1A86:55D2, MI_00/02 |
| CH343 | 1A86:55D3 |
| CH344 | 1A86:55D5, MI_00/02/04/06 |
| CH9101 | 1A86:55D8 |
| CH9102 | 1A86:55D4 |
| CH9103 | 1A86:55D7, MI_00/02 |
| CH9104 | 1A86:55DF, MI_00/02/04/06 |
| CH9143 | 1A86:55D6 |
| CH347 UART modes | 1A86:55DA/55DB/55DD/55DE, matching interfaces only |

WCH's [official download page](https://www.wch-ic.com/downloads/CH343SER_ZIP.html) now lists package 2.2 dated 2026-06-26. [Independent archive review](https://techbenchlab.com/ch9102-ch343-driver/) reports INF 2.2.2026.05, 635,034 bytes, SHA-256 `6084fd47cc2a6bf27eb3df3a6f57430ec8a3fa69d8f32dc9c6f6807816a15e57`. This is a third-party reference, not a locally verified hash. The maintainer subsequently supplied the current archive, which matches the cited hash. See [WCH 2.2 archive review](wch-ch343ser.md) and [package](../packages/wch-ch343ser-driver.md). The older Seeed archive is not used. CH347 SPI/I2C/JTAG is separate from UART interfaces.

## Remaining checks

- Windows disposable VM: install, upgrade, exact device binding, existing driver ownership and removal; test ESP-PROG generic-ID conflict and FTDI rollback. Check kernel policy and full catalog membership with Windows tools.
- VirusTotal existing reports for the exact public hashes; no detections is not proof of safety.
- Main and Extras tree name search returned no matching packages. Broader bucket search, mirror equivalence, live Scoop wrappers and PowerShell lint remain unverified due to environment limits.
- FTDI CDM, ST-LINK and SEGGER remain in TODO until official downloads can be validated. The subsequent x64 Scoop log confirms WCH current URL, signature gate and driver-store addition; S2 DFU was also added. See [test evidence](embedded-board-coverage.md). Physical binding and removal remain pending.

[Board driver bundles and aliases](board-driver-bundles.md) · [Heltec USB research](heltec-usb-drivers.md) · [Research index](README.md)

## Remaining tasks

Requested on 14 Dec 2026 after the [Heltec USB driver compatibility research](heltec-usb-drivers.md). Package by exact USB interface, not by board brand; reuse the existing CP210x, CH341SER and ESP32 USB JTAG packages. Native CDC/UF2 on modern Windows generally needs no additional driver (e.g. [RAK4631](https://docs.rakwireless.com/product-categories/wisblock/rak4631/bootloader-update/), [Adafruit nRF52840](https://learn.adafruit.com/adafruit-itsybitsy-nrf52840-express/advanced-serial-console-on-windows)).

- [ ] **Espressif-ESP32-S2-Driver — validation**: Maintainer x64 log confirms hash, signature gate and PnPUtil addition (oem65.inf). Remaining: DFU session, binding, upgrade/removal and VirusTotal. See [Windows test evidence](embedded-board-coverage.md).
- [ ] **Espressif-ESP-Prog-Driver — validation**: verified supplied ZIP, INF and catalog hashes; Windows catalog signature reported Valid. Test kernel-policy installation, driver binding, upgrade, ownership-based removal and VirusTotal. Check generic FT2232 ID selection, alternative INF conflicts and restoration of FTDI VCP.
- [ ] **WCH-CH347-Driver**: [CH347 vendor page](https://www.wch-ic.com/products/CH347.html), investigate non-serial interfaces (SPI/I2C/JTAG) separately from CH343SER, exact mode-dependent IDs, signed vendor INF, archive and architecture.

Research limits: exact upstream Espressif releases and tagged source INFs inspected via GitHub API; ZIP asset digests are absent, release archives could not be downloaded in the current environment (DNS/network restrictions on github.com, wch.cn, ftdichip.com, scoop.sh). No new binary hashes or signature results, Windows installation tests or VirusTotal results. Do not create real driver manifests until archives have been verified. Complete Main/Extras and wider bucket comparison for the selected packages.
