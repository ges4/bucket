# Development, firmware switching and host radio stacks

Research date: 15 December 2026. Tools and architectures raised in the discussion; not all are alternatives to Meshtastic in their own right.

## Toolchains and libraries

| Project | Role |
| --- | --- |
| [Arduino IDE](https://www.arduino.cc/en/software), [Arduino CLI](https://github.com/arduino/arduino-cli) | Embedded development and command-line board/core management; verify exact board package. |
| [PlatformIO](https://platformio.org/) | Build environments, dependency management, serial monitor and debugging; used by Meshtastic and RippleCore. |
| [ESP-IDF](https://github.com/espressif/esp-idf) | Espressif native SDK for ESP32 family; board support and pin maps still required. |
| [MicroPython](https://micropython.org/), CircuitPython | Embedded Python ecosystems; not automatic LoRa mesh implementations. |
| [Zephyr RTOS](https://github.com/zephyrproject-rtos/zephyr) | Embedded OS, requires suitable board and drivers. |
| [LoRaMesher](https://github.com/LoRaMesher/LoRaMesher) | C++ LoRa routing library; verify version-specific routing, scheduling and reliability features. |
| [RadioHead](https://www.airspayce.com/mikem/arduino/RadioHead/) | C++ packet radio library, includes routing managers. |
| [RadioLib](https://github.com/jgromes/RadioLib) | C++ radio driver library; not a complete mesh network. |
| [MeshCore](https://github.com/meshcore-dev/MeshCore), [RippleCore](https://github.com/ripplebiz/RippleCore) | C++ routing/embedded firmware building blocks. |
| [openHop Core](https://github.com/openhop-dev/openhop_core), [Reticulum](https://github.com/markqvist/Reticulum) | Python/host-side protocol implementations. |
| [painlessMesh](https://gitlab.com/painlessMesh/painlessMesh), ESP-WIFI-MESH, ESP-NOW | ESP local networking; not LoRa by themselves. |

The bucket already tracks Arduino, CircuitPython, esptool and mesh client work in [TODO.md](../../../TODO.md); this inventory does not create manifests or assert that all packages are missing. Review existing packages, licence, release artefacts, isolated dependencies, configuration persistence and Windows validation before any future packaging.

## Ripple, Ripple QWERTY, RippleCore and ArmaChat

The original [Ripple repository](https://github.com/spleenware/ripple) describes Arduino firmware, ready-made binaries and several roles: pager/messenger, repeater, sensor, GPS tracker, GeoPager (superseded by Tactical), QWERTY pager and Android Messenger/Commander clients. QWERTY is an actual standalone messaging option, unlike Arduino IDE, PlatformIO and ESP-IDF.

The reopened README explicitly describes standalone QWERTY-to-QWERTY and Android Messenger communication through optional repeaters. For TTGO V1.6–V2.1 it provides distinct binary sets for an M5Stack keyboard and a BlackBerry Q10 keyboard using a LILYGO I2C adapter. It documents older esptool and ESP32 Arduino tooling. Heltec WiFi LoRa 32 and other boards are listed for Ripple in general; that does not prove a dedicated QWERTY build for every board. Earlier examples mentioned message acknowledgments, GPS and CardKB; verify exact role and build. Complete editable QWERTY source and stock Cyrillic support were not established. See the [original QWERTY project](https://hackaday.io/project/174019-lora-qwerty-messenger) and [later build](https://www.hackster.io/scottpowell69/an-even-better-lora-qwerty-messenger-bf1cd2).

[RippleCore](https://github.com/ripplebiz/RippleCore) (R2) explicitly identifies itself as the successor routing engine to Ripple, under MIT. The README documents C++ / Arduino / PlatformIO and Heltec V3 secure-chat Alice/Bob example environments. It is an engine, not automatically a finished end-user UI. Repeater and remote administration examples were raised for inspection. Start with two separately flashed V3 boards and verify message delivery via serial monitor. Ripple -> RippleCore/R2 -> MeshCore is a useful historical research hypothesis: early MeshCore naming reportedly included RippleCore; inspect the early repository history before claiming exact code ancestry or on-air compatibility. R2's documented succession to Ripple is stronger evidence than the later lineage hypothesis.

[ArmaChat](https://github.com/bobricius/armachat) is a DIY standalone LoRa communicator with display and physical keyboard (30/40-key designs discussed). It is a hardware/software candidate, not established as a multihop network compatible with the others.

## Launcher and multi-boot

**Packaging, 23 Dec 2026:** stable [3.1.0](https://github.com/bmorcelli/Launcher/releases/tag/3.1.0), 103 official binary assets (137,859,408 bytes total), each downloaded and independently verified against its published SHA-256 and size. All have ESP app magic at `0x10000`; 56 also at `0x0`, 33 at `0x1000`, 14 at `0x2000`. This is evidence of image headers only, not a verified flashing layout. Each upstream target has an independent `Launcher-*` data package, [Launcher-All](../../packages/launcher-all.md) aggregates them and [bmorcelli-Launcher](../../packages/bmorcelli-launcher.md) aliases the aggregate. Package naming keeps the release asset ID, replacing underscores with hyphens; URL names remain unchanged. No board writes, auto-flashing, host executable, driver installation or physical test. No icon by maintainer choice. Exact-asset checkver and digest-based autoupdate; future new/renamed/removed assets require review. The 103 version checks may increase Excavator/API traffic; monitor scheduled runs before claiming unattended updates at scale. Main and Extras tree name search found no matching Launcher manifest; Scoop.sh all-bucket index returned zero hits for `bmorcelli`, `Launcher-lilygo`, `Launcher-t-deck` and `Launcher-esp32` (HTTP 200). No verified alternative mirror. VirusTotal GUI access returned HTTP 403 for the T-Deck Plus sample; no verdict claimed for any image. Windows install/update/uninstall, shortcuts and actual Scoop/Excavator test remain pending.


[bmorcelli/Launcher](https://github.com/bmorcelli/Launcher) ([web flasher](https://bmorcelli.github.io/Launcher/), [catalogue](https://bmorcelli.github.io/Launcher/catalog.html)) is an ESP32 firmware manager, conceptually similar to a firmware installation menu, not a universal Ventoy-style live boot from SD. The upstream changelog explicitly includes T-Deck regular, Plus and Pro work, OTA and SD functionality. It also lists other supported ESP32 devices, including Cardputer ADV and T-LoRaPager.

Investigate SD-card installation, catalogue, direct URLs, web UI, serial/USB workflows, partition management and application data backups on the exact board. Do not assume all images can coexist: firmware can overwrite partitions, bootloader, NVS, settings or Launcher itself, and app offsets and sizes must match. Verify whether an operation flashes an image, switches an existing slot or restores an application, rather than describing all operations as multi-boot. Save settings, keys and a known-good complete recovery image securely before trying another firmware; do not include backups in the bucket.

[Heltec V4.2 Multi-Boot](https://meshcore.ninja/matrix/) is separately listed in the MeshCore Ninja matrix. Investigate the exact project, PCB V4.2 and supported Meshtastic/MeshCore/RNode images before attempting installation. Do not generalize to all V4 revisions.

## LoRaHAM Pi Control

[LoRaHAM Pi Control (LHPC)](https://github.com/makrohard/loraham-pi-control) is a Linux controller for multiple radio stacks, with CLI/web management, GPS and documented client-certificate/firewall protection. This is the most interesting candidate for a host-side multi-stack bench, not a claim of universal radio support.

| Stack / role | Research scope |
| --- | --- |
| Meshtastic | Native host stack with radio backend; check supported hardware and UI. |
| MeshCore / openHop | Host-side network implementation; verify exact backend. |
| Reticulum | Daemon-backed or direct SPI according to upstream. |
| MeshCom 4.0 | Emulated firmware in QEMU connected to daemon. |
| Graywolf LoRa APRS | APRS station/digipeater/iGate. |
| KISS TNC | TCP interface for other packet-radio clients. |
| LoRaHAM Chat | Terminal chat. |
| LoRaHAM Voice | Voice application. |
| LoRaHAM Daemon | Shared radio service, not a ninth independent protocol. |

The reopened upstream documentation explicitly warns about conflicts between direct SPI radio ownership and the daemon. Independent concurrent radio operation generally needs separate radio hardware or a supported arbitration mechanism. Amateur-radio modes and unlicensed ISM modes have distinct legal restrictions; follow local rules and do not assume encryption or voice airtime is permitted.

Hardware leads from the discussion: Raspberry Pi Zero 2 W/Pi 5, dual-radio LoRaHAM Pi HAT, Uputronics LoRa Expansion Board, Waveshare SX1262 LoRa HAT, Elecrow Meshstick and PineDio USB LoRa. An x86 Debian 13 image for PC/VM with USB radio passthrough was also discussed; confirm image release, checksum, supported architecture and USB interface before deployment. Review firewall exposure, mTLS provisioning, service users, container/VM networking, updates, backups and logs before putting the controller on a home network. Do not expose a management console to the public Internet by default.

## Modular bench concept

Use interchangeable development controllers and radios rather than one fixed product when source porting is acceptable:

```text
ESP32 (classic)     ESP32-S3 (N16R8)     nRF52840
       \                   |                /
          Board-specific wiring / adapters
                    SPI, GPIO, UART, I2C
        /           |         |            \
   SX1276/78    SX1262/68   SX1280       LR1121
```

This is a conceptual arrangement, not a wiring schematic. Each radio has different power, reset, IRQ/BUSY, oscillator, RF switch, SPI and antenna requirements. Choose band-specific breakout modules, known schematics, adequate power, legal RF power settings and the correct antenna. Never transmit without a suitable load. Connect OLED SSD1306, GNSS, microSD, buttons, keyboard or sensors only as supported by the selected firmware. A bare MCU board does not become binary-compatible with Heltec or LILYGO by attaching the same LoRa chip; board target, partitions, pin map and peripheral drivers must match. A Linux host with SPI/USB modules is an alternative bench, not the same firmware execution model.

## Open checks

- Obtain pinned source/release links and supported targets for each shortlisted firmware; record hashes and licences.
- Check whether a tool is already packaged or in TODO before proposing a new Windows package; firmware binaries, libraries, PC flashers and Linux-only services are different artefacts.
- Test clean builds, backup and recovery on disposable hardware, no private keys in logs, and two-node interoperability; do not infer packet compatibility from matching modulation settings.
- Verify exact Launcher partitions and persistence and LHPC radio arbitration, then test on isolated host with no public listener.

[Back to mesh radio research](README.md)
