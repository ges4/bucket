# Espressif-ESP-Prog-Driver

| | |
|---|---|
| Manifest | [`bucket/Espressif-ESP-Prog-Driver.json`](../../bucket/Espressif-ESP-Prog-Driver.json) |
| Upstream | [Official Espressif release](https://github.com/espressif/esp-win-usb-drivers/releases/tag/ESP-PROG_v1.0.0.0), [Apache-2.0 source license](https://github.com/espressif/esp-win-usb-drivers/blob/ESP-PROG_v1.0.0.0/drivers/esp-prog/LICENSE) |
| Install | `scoop install -g gesu/Espressif-ESP-Prog-Driver   # global, elevated x64 shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Espressif-ESP-Prog-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Espressif-ESP-Prog-Driver`) |

ESP-PROG FT2232 channel A WinUSB JTAG driver (0403:6010, MI_00). Staging only; generic FTDI ID can also match unrelated hardware. The source INF declares version 1.0.0.0 dated 26 July 2024, NTamd64 only, `USB\VID_0403&PID_6010&MI_00`. The package uses the inbox WinUSB service, not a separate serial driver. The release ZIP is 13,712 bytes; its SHA-256 is `b8992e8e06dd4cf228a0509da5f1b096ecf439cfd90697acf3152bb37ae3a8c5`.

**Warning: generic FT2232 hardware ID.** The WinUSB INF can also match unrelated FT2232 devices on channel A. It is staged without /install; this does not prevent Windows from selecting it on a later enumeration. Do not install it as a general FTDI VCP driver or together with the WROVER/Kaluga alternatives. The alternatives have identical install sections, IDs and interface GUID in the inspected archives. Channel B is not targeted. If needed, use Device Manager on the explicitly selected interface to bind the driver; to restore the previous driver, use Roll Back Driver or remove the owned package after disconnecting devices.

## Installation and ownership

Global only, elevated x64 Windows. The installer checks the INF hardware ID and the catalog signature, then invokes `pnputil /add-driver` without /install. Only newly published INFs matching the source SHA-256 are recorded in `persist/published-inf.txt`. Existing copies are not adopted. Updates retain older owned driver versions; real uninstall removes only recorded, hash-matching INFs and never uses /force; in-use packages are left in place for manual recovery. No independent application settings, shortcuts or associations apply.

## Validation

Maintainer-supplied official archive checked offline: SHA-256, CRC, INF and CAT hashes match the Windows report; the raw INF SHA-256 is present in the catalog bytes. Windows reported Valid for the Espressif catalog; this is not independent Windows kernel-policy or full catalog membership verification. No Windows driver installation/uninstallation or VirusTotal result yet. No counterpart found in Scoop Main/Extras by matching names; all-bucket search and alternate mirrors remain unverified.

See [embedded driver research](../research/embedded-usb-drivers.md).

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_0403&PID_6010&MI_00*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter targets the generic FT2232 channel A ID, which can match unrelated hardware. Staging does not imply that this driver is selected.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
