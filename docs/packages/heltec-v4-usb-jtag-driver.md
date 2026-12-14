# Heltec-V4-USB-JTAG-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-V4-USB-JTAG-Driver.json`](../../bucket/Heltec-V4-USB-JTAG-Driver.json) |
| Upstream | [espressif/esp-win-usb-drivers](https://github.com/espressif/esp-win-usb-drivers) |
| Install | `scoop install -g gesu/Heltec-V4-USB-JTAG-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-V4-USB-JTAG-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-V4-USB-JTAG-Driver`) |

An alias of [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md). The V4 no longer has the V3's CP2102 bridge. This alias is for its native JTAG interface, not for serial flashing or for every Heltec board.

The only download is the bucket's pinned LICENSE; no duplicate driver or installer is shipped. Install globally from an elevated x86/x64 Windows shell. `scoop uninstall -g Heltec-V4-USB-JTAG-Driver` removes only the alias, leaving the target installed. No independent settings, file associations or shortcuts.

See the [USB driver compatibility research](../research/heltec-usb-drivers.md) for board-specific details and hardware IDs.

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_303A&PID_1001&MI_02*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter targets the underlying Espressif USB JTAG interface MI_02, not the serial interface.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
