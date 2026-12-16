# Mesh node USB driver coverage

Research date: 15 December 2026. Scope: Meshtastic and MeshCore USB-capable LoRa devices; not an exhaustive catalog or physical compatibility certification. Reviewed against ges4/bucket main at 807d06d. Sources: [Meshtastic hardware](https://meshtastic.org/docs/hardware/devices/), [firmware flashing](https://meshtastic.org/docs/getting-started/flashing-firmware/nrf52/), [nightly index](https://nightly.meshtastic.org/) (observed v2.8.4.21db3c8), [MeshCore flasher](https://flasher.meshcore.io/), [MeshCore OTAFix](https://blog.meshcore.io/2026/04/06/otafix-bootloader). Firmware images are evidence of supported build targets, not proof of device USB wiring. No firmware or Windows driver binary is distributed.

## USB interface policy

| Interface | Windows component | Package | Limits |
|---|---|---|---|
| CDC ACM (class 02/subclass 02) | usbser.sys | [Microsoft-USB-CDC-Driver](../packages/microsoft-usb-cdc-driver.md) | Compatible serial function must enumerate |
| MSC bulk-only | usbstor.sys | [Microsoft-USB-MSC-Driver](../packages/microsoft-usb-msc-driver.md) | UF2 is a file format, not a driver |
| UASP | uaspstor.sys | [Microsoft-USB-UASP-Driver](../packages/microsoft-usb-uasp-driver.md) | Not a normal UF2 requirement |
| WinUSB | winusb.sys | [Microsoft-WinUSB-Driver](../packages/microsoft-winusb-driver.md) | Matching descriptor/INF required; not universal JTAG/DFU binding |

Sources: [Microsoft USB classes](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/supported-usb-classes), [CDC binding](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/usb-driver-installation-based-on-compatible-ids), [USBSTOR IDs](https://learn.microsoft.com/en-us/windows-hardware/drivers/install/identifiers-generated-by-usbstor-sys). nRF52840 requires a compatible installed bootloader, e.g. [Adafruit CDC/MSC UF2](https://github.com/adafruit/Adafruit_nRF52_Bootloader); RP2040/RP2350 ROM BOOTSEL supports USB mass storage on supported hardware, while application CDC is firmware-dependent. Do not generalize to all nRF52 or all ESP32 devices.

## Selected aliases

The [Microsoft-USB-CDC-MSC-Drivers](../packages/microsoft-usb-cdc-msc-drivers.md) bundle depends only on CDC and MSC checks. Existing [Heltec Mesh Node T1](../packages/heltec-mesh-node-t1-usb-driver.md) remains unchanged (direct CDC + MSC dependencies). All names below target the same opt-in checks. They do not download board firmware, install drivers, guarantee a COM port, or assert physical binding. Family aliases are explicitly conditional; board aliases are scoped to documented UF2 variants. Documentation or firmware targets are not hardware tests.

| Alias | Model / scope | Source | Evidence |
|---|---|---|---|
| [Nordic-nRF52840-USB-Driver](../packages/nordic-nrf52840-usb-driver.md) | Nordic nRF52840 with native USB and compatible CDC/MSC bootloader | [Source](https://github.com/adafruit/Adafruit_nRF52_Bootloader) | Conditional family alias; native USB data wiring and installed UF2 bootloader required. |
| [Raspberry-Pi-RP2040-USB-Driver](../packages/raspberry-pi-rp2040-usb-driver.md) | RP2040 boards exposing native USB and BOOTSEL | [Source](https://www.raspberrypi.com/products/rp2040/specifications/) | ROM mass storage; application CDC is firmware-dependent. |
| [Raspberry-Pi-RP2350-USB-Driver](../packages/raspberry-pi-rp2350-usb-driver.md) | RP2350 boards exposing native USB and BOOTSEL | [Source](https://www.raspberrypi.com/documentation/microcontrollers/pico-series.html) | ROM mass storage; application CDC and boot configuration are conditional. |
| [Heltec-Mesh-Node-T114-USB-Driver](../packages/heltec-mesh-node-t114-usb-driver.md) | Heltec Mesh Node T114 | [Source](https://meshtastic.org/docs/hardware/devices/heltec-automation/mesh-node/) | Documented UF2 target; verify exact revision and firmware. |
| [Heltec-Mesh-Node-T096-USB-Driver](../packages/heltec-mesh-node-t096-usb-driver.md) | Heltec Mesh Node T096 | [Source](https://meshtastic.org/docs/hardware/devices/heltec-automation/mesh-node/) | Documented model-specific UF2 firmware. |
| [Heltec-MeshPocket-USB-Driver](../packages/heltec-meshpocket-usb-driver.md) | Heltec MeshPocket 5000/10000 | [Source](https://wiki.heltec.org/docs/devices/open-source-hardware/nrf52840-series/meshpocket/Usage) | Vendor UF2 workflow; excludes V2 pending data-port verification. |
| [Heltec-MeshSolar-USB-Driver](../packages/heltec-meshsolar-usb-driver.md) | Heltec MeshSolar | [Source](https://wiki.heltec.org/docs/devices/open-source-hardware/nrf52840-series/mesh-solar/usage-guide) | Vendor UF2 workflow; use actual programming connector, not merely PD input. |
| [Heltec-RadioCore-RC52-USB-Driver](../packages/heltec-radiocore-rc52-usb-driver.md) | Heltec RadioCore RC52 | [Source](https://wiki.heltec.org/docs/devices/open-source-hardware/radio_core_series/meshtastic) | Vendor USB/UF2 guide and separate RC52 target; excludes RC32/RCC6. |
| [RAK4631-USB-Driver](../packages/rak4631-usb-driver.md) | RAK4631 WisBlock Core | [Source](https://docs.rakwireless.com/product-categories/wisblock/rak4631/bootloader-update/) | Native USB on a compatible base; RAK4631-R stock RUI3 is excluded. |
| [RAK11310-USB-Driver](../packages/rak11310-usb-driver.md) | RAK11310 WisBlock Core | [Source](https://docs.rakwireless.com/Knowledge-Hub/Learn/Getting-Started-with-WisBlock-and-Edge-Impulse/) | RP2040 ROM USB mass storage on compatible base. |
| [RAK-WisMesh-Pocket-V2-USB-Driver](../packages/rak-wismesh-pocket-v2-usb-driver.md) | RAK WisMesh Pocket V2 | [Source](https://docs.rakwireless.com/product-categories/meshtastic/wismesh-pocket-v2/quickstart/) | Vendor USB firmware update; use exact V2 image. |
| [RAK-WisMesh-Pocket-V3-USB-Driver](../packages/rak-wismesh-pocket-v3-usb-driver.md) | RAK WisMesh Pocket V3 RAK10727 | [Source](https://docs.rakwireless.com/product-categories/meshtastic/wismesh-pocket-v3/firmware-upgrade/) | Vendor documents copying the exact UF2 to a USB drive. |
| [LILYGO-T-Echo-USB-Driver](../packages/lilygo-t-echo-usb-driver.md) | LILYGO T-Echo | [Source](https://meshtastic.org/docs/hardware/devices/lilygo/techo/) | Official model-specific UF2 target. |
| [LILYGO-T-Echo-Plus-USB-Driver](../packages/lilygo-t-echo-plus-usb-driver.md) | LILYGO T-Echo Plus | [Source](https://meshtastic.org/docs/hardware/devices/lilygo/techo/) | Separate UF2 target; not interchangeable with T-Echo firmware. |
| [Seeed-XIAO-nRF52840-USB-Driver](../packages/seeed-xiao-nrf52840-usb-driver.md) | Seeed XIAO nRF52840 + Wio-SX1262 | [Source](https://wiki.seeedstudio.com/xiao_nrf52840%26_wio_SX1262_kit_for_meshtastic/) | Vendor documents mounting the XIAO UF2 drive. |
| [Seeed-XIAO-RP2040-USB-Driver](../packages/seeed-xiao-rp2040-usb-driver.md) | Seeed XIAO RP2040 | [Source](https://wiki.seeedstudio.com/XIAO-RP2040-with-MicroPython/) | Vendor documents UF2 USB mass storage; mesh requires matching LoRa hardware. |
| [Seeed-XIAO-RP2350-USB-Driver](../packages/seeed-xiao-rp2350-usb-driver.md) | Seeed XIAO RP2350 | [Source](https://wiki.seeedstudio.com/getting-started-xiao-rp2350/) | Vendor USB BOOT/UF2; mesh requires matching LoRa hardware. |
| [SenseCAP-T1000-E-USB-Driver](../packages/sensecap-t1000-e-usb-driver.md) | SenseCAP Card Tracker T1000-E mesh edition | [Source](https://wiki.seeedstudio.com/sensecap_t1000_e/) | Vendor UF2 using a data-capable magnetic cable; do not cross-flash LoRaWAN variants. |
| [SenseCAP-MeshTracker-X1-USB-Driver](../packages/sensecap-meshtracker-x1-usb-driver.md) | SenseCAP MeshTracker X1 | [Source](https://wiki.seeedstudio.com/sensecap_meshtracker_x1_meshcore/) | Vendor MeshCore USB/UF2 workflow. |
| [SenseCAP-Solar-Node-P1-USB-Driver](../packages/sensecap-solar-node-p1-usb-driver.md) | SenseCAP Solar Node P1 | [Source](https://wiki.seeedstudio.com/get_started_with_meshtastic_solar_node/) | Vendor UF2 using USB data cable. |
| [SenseCAP-Solar-Node-P1-Pro-USB-Driver](../packages/sensecap-solar-node-p1-pro-usb-driver.md) | SenseCAP Solar Node P1-Pro | [Source](https://wiki.seeedstudio.com/get_started_with_meshtastic_solar_node/) | Vendor P1-Pro DFU/UF2; use exact firmware. |
| [Seeed-Wio-Tracker-L1-USB-Driver](../packages/seeed-wio-tracker-l1-usb-driver.md) | Seeed Wio Tracker L1 | [Source](https://wiki.seeedstudio.com/get_started_with_meshtastic_wio_tracker_l1/) | Vendor USB serial/UF2 workflow. |
| [Seeed-Wio-Tracker-L1-Pro-USB-Driver](../packages/seeed-wio-tracker-l1-pro-usb-driver.md) | Seeed Wio Tracker L1 Pro | [Source](https://wiki.seeedstudio.com/get_started_with_other_mesh_firmware/) | Vendor L1/L1 Pro MeshCore UF2 workflow. |
| [Seeed-Wio-Tracker-L1-1W-USB-Driver](../packages/seeed-wio-tracker-l1-1w-usb-driver.md) | Seeed Wio Tracker L1 1W / L1 Pro 1W | [Source](https://wiki.seeedstudio.com/get_started_with_wio_tracker_l1_1w/) | Vendor USB serial and 1W-specific UF2. |
| [Seeed-Wio-Tracker-1110-USB-Driver](../packages/seeed-wio-tracker-1110-usb-driver.md) | Seeed Wio Tracker 1110 | [Source](https://wiki.seeedstudio.com/flash_meshtastic_kit/) | UF2 after compatible bootloader setup; legacy setup may expose a separate UART bridge. |
| [Elecrow-ThinkNode-M1-USB-Driver](../packages/elecrow-thinknode-m1-usb-driver.md) | Elecrow ThinkNode M1 | [Source](https://static-cdn.elecrow.com/wiki/ThinkNode-M1_Transceiver_Device%28Meshtastic%29_Power_By_nRF52840.html) | Vendor programming USB and official model-specific UF2 target. |
| [Elecrow-ThinkNode-M3-USB-Driver](../packages/elecrow-thinknode-m3-usb-driver.md) | Elecrow ThinkNode M3 | [Source](https://meshtastic.org/docs/hardware/devices/elecrow/thinknode/) | Official UF2 target; use actual data connector. |
| [B-and-Q-Nano-G2-Ultra-USB-Driver](../packages/b-and-q-nano-g2-ultra-usb-driver.md) | B&Q Nano G2 Ultra | [Source](https://meshtastic.org/docs/hardware/devices/b-and-q-consulting/nano/) | Official model-specific UF2 target; excludes Nano G1 Explorer. |
| [Raspberry-Pi-Pico-USB-Driver](../packages/raspberry-pi-pico-usb-driver.md) | Raspberry Pi Pico / Pico W | [Source](https://meshtastic.org/docs/hardware/devices/raspberrypi/pico/) | RP2040 BOOTSEL mass storage; add supported LoRa radio for mesh. |
| [Raspberry-Pi-Pico-2-USB-Driver](../packages/raspberry-pi-pico-2-usb-driver.md) | Raspberry Pi Pico 2 / Pico 2 W | [Source](https://www.raspberrypi.com/documentation/microcontrollers/pico-series.html) | RP2350 BOOTSEL mass storage; Pico 2 mesh target documented; Pico 2 W mesh build not established. |

## Deferred candidates and exclusions

| Family | Models | Required follow-up |
|---|---|---|
| Heltec | MeshPocket V2; MeshTower / MeshTower V2 | UF2 target exists for V2 devices; verify programming connector, revision and power-only input. |
| RAKwireless | RAK4631 E-Ink / Ethernet Gateway; RAK3401 1W; WisMesh Pocket / Mini, Tag, Pod, TAP (original), Repeater Mini / Mini HP, SensorHub, Dongle | Nightly UF2 targets observed; verify model-specific USB wiring and loader. TAP V2 has ESP32 binary builds. Stock RAK4631-R RUI3 is not UF2. |
| RAKwireless | WisMesh Board ONE, Repeater, RAK2560 | Confirm exact variant, programming interface and applicable firmware. |
| Seeed | Wio Tracker L1 E-Ink; XIAO nRF52840 Sense / Plus | UF2 targets or MeshCore bootloader documentation exist; confirm exact hardware and port. |
| LILYGO | T-Echo Lite; T-Impulse Plus; T-Echo Card | Lite and Impulse Plus UF2 targets observed; verify vendor USB data path; Card needs exact revision. |
| Elecrow | ThinkNode M4, M6, M8 | Nightly UF2 targets; M4 power-bank USB and M6 sealed housing require programming-port evidence. |
| Other | Muzi Works R1 Neo; NomadStar Meteor Pro; Waveshare RP2040-LoRa | Nightly UF2 targets observed; verify device-specific USB paths. |
| Community candidates | GAT562 30S / Tracker Pro / EVB Pro / Mesh Watch13; Ikoka Nano / Stick / Handheld nRF; Keepteen LT1; Muzi Works Base Uno / Duo; Atlavox Beacon Solar; MeshSmith Photon-1W; Yeti Wurks Base Station; μArt.cz Solar Mesh Baseboard / Solar Node Station; Pro Micro nRF52840 SuperMini / Faketec; MinewSemi ME25LS01; Nodara | Not independently confirmed for each revision; verify firmware, USB routing and bootloader. |
| ESP32 | Heltec V4/V4-R8, Wireless Tracker V1.1/V2, RadioCore RC32/RCC6; LILYGO T-Deck variants / T-LoRa C6; XIAO ESP32-S3/C3/C6; M5Stack Unit C6L; RAK3312/3112; ThinkNode M2/M5/M7/M9; Station G2/G3 | Native CDC possible only if routed and exposed; JTAG optional and INF-specific; no blanket UF2. Existing V3 CP2102 alias unchanged. |

Check whether the USB port carries data, not simply charging. A USB-UART bridge can require CP210x, WCH or FTDI; do not install all drivers by brand. ESP32 native CDC and JTAG are independent; see [Espressif USB Serial/JTAG](https://docs.espressif.com/projects/esp-iot-solution/en/latest/usb/usb_overview/usb_serial_jtag.html). STM32 DFU, BLE-only nodes, SWD/J-Link and USB-less bare modules require separate evidence. Reticulum-compatible boards may use the same USB classes, but no Reticulum-specific support is inferred.

## Validation

1. On Windows 10/11, elevated native PowerShell, install the opt-in board alias and verify dependency markers. If already installed, force-update the CDC and MSC checks separately.
2. Connect a data cable to the actual programming connector in normal firmware and record hardware IDs, compatible IDs, INF, service and COM port (if exposed). Disconnect unrelated USB devices to identify changes. Read-only example:

```powershell
Get-PnpDevice -PresentOnly |
  Where-Object { $_.InstanceId -like 'USB\*' } |
  ForEach-Object {
    Get-PnpDeviceProperty -InstanceId $_.InstanceId -KeyName 'DEVPKEY_Device_HardwareIds','DEVPKEY_Device_CompatibleIds','DEVPKEY_Device_Service','DEVPKEY_Device_DriverInfPath' -ErrorAction SilentlyContinue
  }
```

3. Use vendor instructions to enter the correct bootloader; verify removable volume / INFO_UF2.TXT where available. Do not flash firmware for this test. Record board revision, firmware and bootloader; avoid publishing device serial numbers.
4. Force-update and uninstall only the Scoop marker; verify driver inventory unchanged. Test ARM64/x86 and Driver Store fallback separately.

The existing four checker hooks passed the maintainer's AMD64 Windows 26100 standalone test (15 Dec 2026); see [Windows inbox USB checks](windows-inbox-usb-drivers.md). No new alias lifecycle, physical board binding, Pester/schema test or non-x64 test has been performed here. No new executable download or VirusTotal submission; the pinned LICENSE is reused. Indexed all-bucket search not comprehensive. No icons/shortcuts for dependency-only markers.

[Research index](README.md) · [Board USB research](heltec-usb-drivers.md) · [All packages](../../README.md#drivers)

## Remaining tasks

- [ ] **Mesh node USB validation**: Verify remaining model aliases against exact USB data connector, bootloader and firmware revision before adding them. See [mesh node USB research](mesh-node-usb-drivers.md), especially deferred candidates and ESP32 exclusions. Test CDC/MSC bindings and Scoop install/update/uninstall on real boards, including AMD64 and other available architectures. Do not retarget existing V3/V4/T1 aliases or bundle UASP/WinUSB unnecessarily.
