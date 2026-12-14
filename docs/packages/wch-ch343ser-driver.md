# WCH-CH343SER-Driver

| | |
|---|---|
| Manifest | [`bucket/WCH-CH343SER-Driver.json`](../../bucket/WCH-CH343SER-Driver.json) |
| Upstream | [WCH CH343SER.ZIP](https://www.wch-ic.com/downloads/CH343SER_ZIP.html) (proprietary) |
| Install | `scoop install -g gesu/WCH-CH343SER-Driver   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=WCH-CH343SER-Driver) (`unigetui://package?manager=scoop&source=gesu&id=WCH-CH343SER-Driver`) |

WCH enhanced VCP driver for CH342/CH343/CH344/CH910x and other matching USB serial interfaces. Native CDC on recent Windows may already work without the vendor driver. CH347 UART modes only; SPI/I2C/JTAG need separate support. CH343C matches `USB\VID_1A86&PID_7523&REV_8234`, whereas ordinary CH340 uses [WCH-CH341SER-Driver](wch-ch341ser-driver.md). Windows selects by driver ranking; do not force a binding.

The archive is vendor package 2.2, 635,034 bytes, with INF DriverVer 05/19/2026, 2.2.2026.05. Its SHA-256 matches the maintainer-supplied ZIP and the [independent archive review](https://techbenchlab.com/ch9102-ch343-driver/). The direct vendor endpoint is identified in that review, but sandbox DNS prevented a fresh HTTP download. The GitHub WCH-IC/download CH343 asset is older and has a different hash, so is not a mirror.

## Installation and ownership

The exact `CH343SER/Driver/CH343SER.INF` is checked for its version, hash and a Valid Microsoft Hardware Compatibility Publisher catalog signature before PnPUtil is invoked. The duplicate WIN 1X layout is not installed; its matching driver files are byte-identical in this release. No SETUP.EXE is executed. Windows x86, x64 and ARM64 kernel binaries are included. No claim of tested runtime support for every hardware ID.

Only newly published INF names with the matching source SHA-256 are recorded in `persist/published-inf.txt`. Existing copies are not adopted. Uninstall attempts to remove only owned hash-matching INFs without /force or /uninstall; disconnect matching devices if removal is refused. No independent settings, shortcuts or associations. Updates retain older owned INF records. No checkver/autoupdate because the vendor URL is mutable and the version must be verified inside the archive.

## Validation

ZIP CRC, SHA-256, INF, PE machine and PKCS#7 catalog content signature verified offline. OpenSSL verification omitted trust-chain verification; A subsequent maintainer x64 Scoop log confirms live download, matching hash, Authenticode gate and PnPUtil addition (oem64.inf). Full catalog audit, physical device binding, upgrade, removal and other architectures remain pending. See [test evidence](../research/embedded-board-coverage.md). VirusTotal report not checked. Main/Extras name search found no matching manifest; wider bucket search incomplete. See [archive research](../research/wch-ch343ser.md).

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_1A86*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter lists WCH USB devices as candidates. It also includes other WCH families; inspect the selected INF and hardware IDs to distinguish CH343SER, CH341SER and inbox drivers.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
