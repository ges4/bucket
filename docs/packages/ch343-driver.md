# CH343-Driver

| | |
|---|---|
| Manifest | [`bucket/CH343-Driver.json`](../../bucket/CH343-Driver.json) |
| Upstream | [WCH](https://www.wch-ic.com/downloads/CH343SER_ZIP.html) |
| Install | `scoop install -g gesu/CH343-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=CH343-Driver) (`unigetui://package?manager=scoop&source=gesu&id=CH343-Driver`) |

An alias of [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md). WCH CH343 enhanced USB-to-serial VCP driver. The only download is the bucket's pinned LICENSE. Global elevated installation on x86, x64 or ARM64 Windows. Removing the alias leaves the target installed. No independent settings, data, shortcuts or associations.

[Research](../research/wch-ch343ser.md) · ## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_1A86*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter lists WCH USB devices as candidates, including other WCH families. Check the actual hardware ID and selected INF; VID alone does not establish CH343 compatibility.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
