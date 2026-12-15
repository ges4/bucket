# Hardware and firmware coverage

Research date: 15 December 2026. Selection criteria: as many distinct working firmware and protocol families as possible, without imposing a keyboard, battery-life target or prior ownership constraint. A separate [pager study](accessible-pagers.md) addresses the opposite goal: reliable daily use without technical complexity.

## Catalogue observations

The initial discussion cited the [MeshCore Ninja device catalogue](https://meshcore.ninja/devices/) with 124 devices and the [compatibility matrix](https://meshcore.ninja/matrix/) with 105 devices. The reopened matrix describes 105 devices and distinguishes supported, partial, untested and unsupported. The views may differ in coverage or update date. The following numbers preserve the original device-catalogue comparison, not a fresh reproducible count of verified working binaries. Recount against a pinned snapshot before using the ranking as a purchase criterion.

| Device | MCU | Radio | Reported firmware entries |
| --- | --- | --- | ---: |
| Heltec WiFi LoRa 32 V4 | ESP32-S3 | SX1262 | 16 |
| Heltec WiFi LoRa 32 V3 | ESP32-S3 | SX1262 | 13 |
| LILYGO T-Deck (regular) | ESP32-S3 | SX1262 | 11 |
| Seeed XIAO ESP32-S3 + Wio | ESP32-S3 | SX1262 | 11 |
| Heltec Wireless Stick Lite V3 | ESP32-S3 | SX1262 | 10 |
| Heltec V4 + Expansion Kit | ESP32-S3 | SX1262 | 8 |
| RAK4631 | nRF52840 | SX1262 | 7 |
| LILYGO T-Beam (SX1262) | ESP32 | SX1262 | 6 |
| Heltec T114 | nRF52840 | SX1262 | 6 |
| Seeed XIAO nRF52840 + Wio | nRF52840 | SX1262 | 5 |
| LILYGO T3-S3 (SX1262) | ESP32-S3 | SX1262 | 4 |
| LILYGO T3-S3 (SX1276) | ESP32-S3 | SX1276 | 4 |
| LILYGO LoRa32 V2.1.6 | ESP32 | SX1276 variant | 4 |
| LILYGO T-Beam (SX1276) | ESP32 | SX1276 | 4 |
| Heltec V2 | ESP32 | SX127x variant | 3 |
| LILYGO T-Beam Supreme | ESP32-S3 | SX1262 variant | 3 |
| LILYGO T-Deck Pro | ESP32-S3 | verify variant | 3 |
| M5Stack Cardputer ADV + LoRa | ESP32-S3 | external module | 3 |
| Heltec Mesh Node T1 | nRF52840 | SX1262 | 2 |
| LILYGO T-Deck Max | verify variant | verify variant | 1 |

Do not sum counts across devices or assume one entry equals one independent protocol. Regular T-Deck counts do not establish Plus, Pro or Max support. The catalogue may include multiple roles, front ends and launchers for one underlying network. The ranking previously favored V4 for current firmware, V3 for earlier/current overlap and regular T-Deck for handheld experiments; these are hypotheses until the target-by-target audit is complete.

## Independent firmware matrix (screening record)

`L` = a positive compatibility lead from the discussion, not revalidated for this exact revision; `?` = not established; `—` = no target found during the original screening, not proof of incompatibility. `L*` = conditional lead. Original checkmarks have deliberately been downgraded to leads where there is no pinned board target and binary evidence. This includes the claims about newer Reticulum and experimental ports.

| Firmware or system | Heltec V2 | Heltec V3 | Heltec V4 | T-Deck Plus | T-Beam | T1 |
| --- | :---: | :---: | :---: | :---: | :---: | :---: |
| Meshtastic | L | L | L | L | L | L |
| MeshCore | L | L | L | L | L | L* |
| Reticulum RNode | L | L | L | L | L | ? |
| ScotMesh | L | L | L | ? | L | ? |
| MeshCom 4.0 | ? | L | L | L | L | ? |
| LoRa APRS iGate | L | L | L | ? | L | ? |
| LoRa APRS Tracker | L | L | ? | L | L | ? |
| MeshTRX | — | L | L | ? | ? | ? |
| MeshStar | — | L | ? | ? | ? | ? |
| Må:rse | — | ? | L | ? | ? | ? |
| OSHI Mesh | ? | L | L | ? | ? | ? |
| Ripple Classic | L | ? | ? | ? | L* | ? |
| Ripple QWERTY | L* | ? | ? | ? | ? | ? |
| RTNode | ? | L | L | ? | ? | ? |
| RetiMesh | ? | L | L* | ? | ? | ? |
| Ratspeak Handheld | — | — | — | L | — | ? |
| Platy APRS | — | — | — | L | ? | ? |
| Tacdeck | — | — | — | L | — | ? |
| RippleCore examples | ? | documented | ? | ? | ? | ? |

Ripple QWERTY's reopened upstream instructions explicitly identify TTGO V1.6–V2.1 builds with M5 keyboard or BlackBerry Q10 via a LILYGO I2C board. Do not assume the Heltec V2 lead is a verified QWERTY target merely because Ripple supports Heltec generally. Likewise, T-Beam variants must be distinguished by MCU, radio and pin mapping.

Sources to use when auditing: [Meshtastic hardware](https://meshtastic.org/docs/hardware/), [MeshCore Ninja](https://meshcore.ninja/matrix/), [RNode](https://github.com/markqvist/RNode_Firmware), [MeshCom](https://github.com/icssw-org/MeshCom-Firmware), [ScotMesh](https://github.com/ScotMesh/microReticulum_Firmware), [APRS tracker](https://github.com/richonguzman/LoRa_APRS_Tracker), [APRS iGate](https://github.com/richonguzman/LoRa_APRS_iGate), [Ripple](https://github.com/spleenware/ripple) and the project links in [alternatives](alternatives.md).

## Platform comparison without a keyboard constraint

| MCU / radio | Modern software | Historical software | Development |
| --- | --- | --- | --- |
| ESP32-S3 + SX1262 | Strong screening candidate | Limited by pin/radio/architecture changes | Arduino, PlatformIO, ESP-IDF |
| ESP32 + SX1276/SX1278 | Good | Strongest historical candidate | Arduino, PlatformIO, ESP-IDF |
| Raspberry Pi / Linux + LoRa | Broad host-stack coverage | Not a drop-in MCU target | Linux drivers, Python, C/C++, containers |
| ESP32 + SX1262 | Good | Mixed | Arduino, PlatformIO, ESP-IDF |
| nRF52840 + SX1262 | Good | Limited | Low-power, BLE, Nordic/Zephyr ecosystems |
| RP2040 + SX1262 | Mixed | Limited | Pico SDK / Arduino / MicroPython |
| ESP32-C6 + SX1262 | Mixed | Limited | RISC-V, ESP-IDF |
| STM32 + LoRa | Mixed | Varies | STM32 toolchains |

These are qualitative estimates based on discussed software, not counts. ESP32-S3/SX1262 maximizes many contemporary targets, while classic ESP32/SX127x covers older builds. Linux plus interchangeable radios extends research beyond MCU firmware. nRF52840 is valuable for power efficiency but not necessarily for maximum firmware count.

## Concrete candidates

| Hardware | Rationale / caveat |
| --- | --- |
| [Heltec V4](https://heltec.org/project/wifi-lora-32-v4/) | Current ESP32-S3/SX1262 family; 16 MB flash claimed in discussion; verify exact revision and boot layout. |
| [Heltec V3](https://heltec.org/project/wifi-lora-32-v3/) | Earlier ESP32-S3/SX1262 platform, explicit RippleCore examples and many experimental leads. |
| Heltec V2 | Classic ESP32/SX127x, useful for older Ripple and APRS. Match actual board frequency and pinout. |
| [LILYGO LoRa32 / T3 V2.1.6](https://wiki.lilygo.cc/products/t3-series/t3-lora32/) | Strong historical Ripple candidate, including TTGO QWERTY builds with external keyboard. Check V1.6/V2.1 naming and exact PCB. |
| [LILYGO T-Beam V1.1 SX1276](https://meshtastic.org/docs/hardware/devices/community-supported/lilygo/tbeam/) | Classic ESP32 with GPS and 18650 holder; historical and contemporary network targets. Do not confuse SX1262 variant. |
| [Seeed XIAO ESP32-S3 + Wio-SX1262](https://wiki.seeedstudio.com/wio_sx1262_with_xiao_esp32s3_kit/) | Compact modern development candidate. |
| Seeed XIAO nRF52840 + Wio; RAK4631; Heltec T114 | Low-power platform comparison. |
| [LILYGO T3-S3](https://wiki.lilygo.cc/products/t3-series/t3-s3-v1.3/) | SX1262, SX1276 and LR1121 variants; LR1121 allows additional band experiments with appropriate RF hardware, including 2.4 GHz LoRa. |
| ESP32-S3 DevKitC N16R8 | Modular development target; not itself a LoRa radio. |
| Raspberry Pi 5 / Zero 2 W | Host-based experiments with LoRa HAT or USB radios; see [development](development.md). |

## Keyboard-equipped and portable terminals

[LILYGO T-Deck Plus](https://lilygo.cc/products/t-deck-plus-1): ESP32-S3/SX1262, physical QWERTY, touchscreen, trackball, GNSS and microSD as discussed; verify exact SKU and interfaces. Candidate for portable experimentation with [Launcher](https://github.com/bmorcelli/Launcher). Regular T-Deck, Pro and Max are not interchangeable. M5Stack Cardputer ADV + LoRa and ArmaChat are further candidates. T-Echo Plus, Wio Tracker L1 Pro, MeshPager X2 and WisMesh TAP V2 are considered separately for accessibility rather than number of firmware images.

The original T-Deck checklist (all untested): MeshCore Reference, Ripple UI, MeshOS, OpenMeshOS, MatterMesh OS, Wadamesh, Saitama, SigurdOS, MeshCoreTerm, MeshDeck, Fennek, RNode, Ratspeak Handheld, Reticulum T-Deck, Meshtastic, MeshCom 4.0, LoRa APRS Tracker, Platy APRS, Tacdeck, Bruce and Launcher. Some names still need upstream identification; do not infer Plus compatibility, a separate network protocol, or even a released build from inclusion. Bruce is a multipurpose security/utility firmware, not a mesh protocol; use only authorized testing.

## Laboratory tiers and selection

- One ready-made modern development board: Heltec V4 is a provisional favorite; compare V3 and XIAO ESP32-S3/Wio before purchase.
- Small cross-generation bench: Heltec V2 or LILYGO LoRa32 V2.1.6, Heltec V3, Heltec V4, plus T-Deck Plus only if a portable UI or Launcher is desired. T-Beam SX1276 is an alternative legacy board.
- Expanded bench from scratch: V4, V3, LoRa32 V2.1.6, XIAO S3/Wio, XIAO nRF52840/Wio, Raspberry Pi 5 + LoRaHAM HAT, ESP32-S3 DevKitC N16R8 and T3-S3 LR1121. Include T1 or RAK4631 for low-power comparisons if needed.
- General-purpose host station: Raspberry Pi or x86 Linux plus supported SPI/USB radios. See [LoRaHAM](development.md#loraham-pi-control).

433 MHz and 868 MHz variants were discussed for legacy/amateur and contemporary networks respectively. Select the permitted band and RF hardware for the actual deployment location; there is no universal frequency recommendation. A firmware setting cannot change RF front-end filtering, antenna suitability or local law. Verify 915 MHz and 2.4 GHz variants separately where relevant.

## Reproducible testing plan

For each candidate record manufacturer, PCB revision, MCU/radio, band, flash and PSRAM, pin map, bootloader, firmware repository URL, release/tag/commit, build environment, artefact hash, licence and source availability. Distinguish published native image, source build, port needed, untested lead and observed pass/fail. Count independent protocol families separately from UI forks and roles. Record whether standalone messaging, Cyrillic display/input, alerts, addressing, relay and delivery work. Test two nodes, lost messages, reboot and recovery. Archive sanitized logs without keys or private content. Do not flash mismatched binaries, erase calibration data or transmit outside permitted settings. Keep a known-good recovery image and USB recovery procedure.

[Back to mesh radio research](README.md)
