# ESP-Prog-Driver

| | |
|---|---|
| Manifest | [`bucket/ESP-Prog-Driver.json`](../../bucket/ESP-Prog-Driver.json) |
| Upstream | [Espressif](https://github.com/espressif/esp-win-usb-drivers) |
| Install | `scoop install -g gesu/ESP-Prog-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ESP-Prog-Driver) (`unigetui://package?manager=scoop&source=gesu&id=ESP-Prog-Driver`) |

An alias of [`Espressif-ESP-Prog-Driver`](espressif-esp-prog-driver.md). ESP-PROG FT2232 channel A JTAG WinUSB; stages only. The only download is the bucket's pinned LICENSE. Global elevated x64 Windows only. Removing the alias leaves the target installed. No independent settings, data, shortcuts or associations.

**Warning:** the generic FT2232 hardware ID can match unrelated devices. Staging only does not prevent Windows selecting WinUSB on a later enumeration. Not a general-purpose FTDI VCP driver; do not combine with the other FT2232 WinUSB alternatives.

[Research](../research/embedded-usb-drivers.md) · ## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_0403&PID_6010&MI_00*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter targets the generic FT2232 channel A ID, which can match unrelated hardware. Staging does not imply that this driver is selected.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
