# Espressif-USB-JTAG-Driver

| | |
|---|---|
| Manifest | [`bucket/Espressif-USB-JTAG-Driver.json`](../../bucket/Espressif-USB-JTAG-Driver.json) |
| Upstream | [espressif/esp-win-usb-drivers](https://github.com/espressif/esp-win-usb-drivers); [third-party licensing](https://github.com/espressif/esp-win-usb-drivers/blob/HEAD/drivers/esp32-usb-jtag/README.md) |
| Install | `scoop install -g gesu/Espressif-USB-JTAG-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Espressif-USB-JTAG-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Espressif-USB-JTAG-Driver`) |

Espressif's ESP32 USB JTAG driver binds WinUSB to `USB\VID_303A&PID_1001&MI_02` for hardware debugging with OpenOCD and similar tools. It does not target the serial interface (`MI_00`), which uses the Windows USB CDC driver. It is not a prerequisite for ordinary Meshtastic serial flashing.

**Source.** [Official release](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP32-USB-JTAG_v6.1.7600.16386); the INF declares driver version 6.1.7600.16386, dated 14 July 2021. The downloaded ZIP is 5,452,291 bytes. Its SHA-256 and ZIP CRC were checked against the supplied upstream download; the maintainer's Windows reported the catalog signature as Valid (Espressif Systems (Shanghai) Co., Ltd.). This is not a claim of WHQL certification or a clean malware scan. The INF declares ARM, but the archive contains only x86 and amd64 directories, so neither ARM nor ARM64 is supported by this manifest. The INF is LGPL-marked; the archive has mixed third-party terms including Microsoft's redistribution grant to Espressif. There is no single verified SPDX identifier for the whole archive.

## Installing and removing

Global install only, in an elevated shell. The installer uses `pnputil /add-driver` with the exact INF and `/install`; it does not execute the bundled filter installers or directly replace the system WinUSB binary. An already-present matching INF is not adopted. Newly published matching INFs are recorded by name and SHA-256 in `persist/published-inf.txt`; uninstall checks the INF contents before removal and never uses `/force`. An update retains previous published driver versions until uninstall. Close debugging tools before removal. The record is machine-wide, not application settings. No application shortcuts or file associations apply to this driver.

Version checking matches the ESP32 USB JTAG release family, not unrelated Espressif drivers. The original archive is not redistributed. The distinct older Espressif CDN archive has not been verified as a byte-identical mirror.

**Security check:** [VirusTotal report](https://www.virustotal.com/gui/file/92fe5974e521a94c0ebe4f402aef6866dcef0b69770c93bef90fcee8bcdcee50); The bucket's [vt-get run 49273111162](https://github.com/ges4/bucket/actions/runs/49273111162) returned NO_DETECTIONS on 14 December 2026; no new scan was submitted. No detections does not prove safety. Windows driver installation and removal have not yet been tested.

See [USB driver compatibility research](../research/heltec-usb-drivers.md) for supported board examples, aliases and the Heltec driver bundle.

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_303A&PID_1001&MI_02*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter targets the ESP32 USB JTAG interface MI_02 only, not its USB serial interface.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
