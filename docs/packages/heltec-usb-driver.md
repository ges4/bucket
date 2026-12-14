# Heltec-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/Heltec-USB-Driver.json`](../../bucket/Heltec-USB-Driver.json) |
| Upstream | Silicon Labs and Espressif |
| Install | `scoop install -g gesu/Heltec-USB-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Heltec-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Heltec-USB-Driver`) |

An alias of [`Heltec-Drivers-All`](heltec-drivers-all.md). Search-friendly name for the two-driver bundle, not a separate Heltec-authored driver. It does not cover every Heltec board or replace Windows CDC/UF2 support.

The only download is the bucket's pinned LICENSE; no duplicate driver or installer is shipped. Install globally from an elevated x86/x64 Windows shell. `scoop uninstall -g Heltec-USB-Driver` removes only the alias, leaving the target installed. No independent settings, file associations or shortcuts.

See the [USB driver compatibility research](../research/heltec-usb-drivers.md) for board-specific details and hardware IDs.

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_10C4*' -or $_.DeviceID -like 'USB\VID_303A&PID_1001&MI_02*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter lists Silicon Labs USB devices and the Espressif USB JTAG interface supported by the bundle, not unrelated native CDC/UF2 interfaces.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
