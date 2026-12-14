# ESP32-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/ESP32-Drivers-All.json`](../../bucket/ESP32-Drivers-All.json) |
| Upstream | Silicon Labs, WCH and Espressif |
| Install | `scoop install -g gesu/ESP32-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ESP32-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=ESP32-Drivers-All`) |

For a mixed collection of ESP32 boards. The ESP32-S2 DFU dependency is x64-only. Native CDC serial normally uses Windows inbox support; no optional FT2232 JTAG driver is included. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART bridge |
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART bridge |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |
| [`Espressif-USB-JTAG-Driver`](espressif-usb-jtag-driver.md) | Native ESP32 USB Serial/JTAG debug interface, not CDC |
| [`Espressif-ESP32-S2-Driver`](espressif-esp32-s2-driver.md) | ESP32-S2 native USB DFU interface |

**Architecture:** x64 only (ESP32-S2 DFU restriction). Windows selects matching drivers. ESP-Prog/FT2232 WinUSB is intentionally excluded because it can affect unrelated FTDI hardware. Nordic UF2, FTDI VCP, ST-LINK, J-Link and other interfaces are not included. Install individual dependencies when only one interface is needed.

Uninstalling the metapackage leaves all dependency packages installed. No independent settings, data, shortcuts or associations. Windows installation and removal have not been tested for this bundle.

[Research](../research/board-driver-bundles.md) · ## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_10C4*' -or $_.DeviceID -like 'USB\VID_1A86*' -or $_.DeviceID -like 'USB\VID_4348&PID_5523*' -or $_.DeviceID -like 'USB\VID_303A&PID_1001&MI_02*' -or $_.DeviceID -like 'USB\VID_303A&PID_0002&MI_02*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter lists candidate interfaces for the included driver families, including other WCH devices. Board brand and VID alone do not prove compatibility.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
