# Espressif-ESP32-S2-Driver

| | |
|---|---|
| Manifest | [`bucket/Espressif-ESP32-S2-Driver.json`](../../bucket/Espressif-ESP32-S2-Driver.json) |
| Upstream | [Official Espressif release](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP32-S2_v1.0.0.0), [Apache-2.0 source license](https://github.com/espressif/esp-win-usb-drivers/blob/ESP-PROG_v1.0.0.0/drivers/esp32s2/LICENSE) |
| Install | `scoop install -g gesu/Espressif-ESP32-S2-Driver   # global, elevated x64 shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Espressif-ESP32-S2-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Espressif-ESP32-S2-Driver`) |

ESP32-S2 USB DFU WinUSB driver for native interface 2 (303A:0002); not ESP32 USB Serial/JTAG. The source INF declares version 1.0.0.0 dated 8 July 2024, NTamd64 only, `USB\VID_303A&PID_0002&MI_02`. The package uses the inbox WinUSB service, not a separate serial driver. The release ZIP is 9,366 bytes; its SHA-256 is `5878e019324d3ecb57f60b46caa102e2ab01f560f8fef09e33ca31d87ef950a4`.

For the ESP32-S2 ROM USB DFU interface, not the native CDC serial interface or the S3/C3 USB JTAG interface. See [Espressif DFU documentation](https://docs.espressif.com/projects/esp-idf/en/latest/esp32s2/api-guides/dfu.html). The source license was added in a later upstream tag; the supplied older ZIP itself has no license file.

## Installation and ownership

Global only, elevated x64 Windows. The installer checks the INF hardware ID and the catalog signature, then invokes `pnputil /add-driver` with /install. Only newly published INFs matching the source SHA-256 are recorded in `persist/published-inf.txt`. Existing copies are not adopted. Updates retain older owned driver versions; real uninstall removes only recorded, hash-matching INFs and never uses /force. No independent application settings, shortcuts or associations apply.

## Validation

Maintainer-supplied official archive checked offline: SHA-256, CRC, INF and CAT hashes match the Windows report; the raw INF SHA-256 is present in the catalog bytes. Windows reported Valid for the Espressif catalog; this is not independent Windows kernel-policy or full catalog membership verification. A subsequent maintainer x64 Scoop log confirms the hash, signature gate and PnPUtil addition (oem65.inf). Physical DFU, uninstall and VirusTotal remain untested. See [test evidence](../research/embedded-board-coverage.md). No counterpart found in Scoop Main/Extras by matching names; all-bucket search and alternate mirrors remain unverified.

See [embedded driver research](../research/embedded-usb-drivers.md).

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_303A&PID_0002&MI_02*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter targets the ESP32-S2 DFU interface MI_02 only. Enter USB download mode if needed.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
