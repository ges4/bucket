# ESP32-S2-DFU-Driver

| | |
|---|---|
| Manifest | [`bucket/ESP32-S2-DFU-Driver.json`](../../bucket/ESP32-S2-DFU-Driver.json) |
| Upstream | [Espressif](https://github.com/espressif/esp-win-usb-drivers) |
| Install | `scoop install -g gesu/ESP32-S2-DFU-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ESP32-S2-DFU-Driver) (`unigetui://package?manager=scoop&source=gesu&id=ESP32-S2-DFU-Driver`) |

An alias of [`Espressif-ESP32-S2-Driver`](espressif-esp32-s2-driver.md). ESP32-S2 native USB DFU WinUSB interface. The only download is the bucket's pinned LICENSE. Global elevated x64 Windows only. Removing the alias leaves the target installed. No independent settings, data, shortcuts or associations.

[Research](../research/embedded-usb-drivers.md) · ## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_303A&PID_0002&MI_02*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter targets the ESP32-S2 DFU interface MI_02 only. Enter USB download mode if needed.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
