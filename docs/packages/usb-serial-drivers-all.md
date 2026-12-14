# USB-Serial-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/USB-Serial-Drivers-All.json`](../../bucket/USB-Serial-Drivers-All.json) |
| Upstream | Silicon Labs and WCH |
| Install | `scoop install -g gesu/USB-Serial-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=USB-Serial-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=USB-Serial-Drivers-All`) |

Includes the three non-FTDI USB UART bridge drivers. Existing dependencies are unchanged. For genuine FTDI components only, explicitly select [USB-Serial-Drivers-All-With-FTDI](usb-serial-drivers-all-with-ftdi.md); the FTDI licence warns of possible irreversible damage to non-genuine components. Native Windows CDC and unrelated serial interfaces are not separate dependencies. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART bridge |
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART bridge |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |

Windows x86, x64 and ARM64. CH343C uses a revision-qualified ID sharing a PID with CH340; let Windows select the best matching signed driver. Do not force a binding. Install individual dependencies when only one interface is needed.

Uninstalling the metapackage leaves all dependencies installed. No independent settings, data, shortcuts or associations. The maintainer's earlier Windows x64 log confirms installation of this bundle; removal and physical binding remain untested.

[Research](../research/board-driver-bundles.md)

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_10C4*' -or $_.DeviceID -like 'USB\VID_1A86*' -or $_.DeviceID -like 'USB\VID_4348&PID_5523*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter lists candidate interfaces for the included driver families, including other WCH devices. Board brand and VID alone do not prove compatibility.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
