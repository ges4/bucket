# SiLabs-CP210x-Driver

| | |
|---|---|
| Manifest | [`bucket/SiLabs-CP210x-Driver.json`](../../bucket/SiLabs-CP210x-Driver.json) |
| Upstream | [Silicon Labs](https://www.silabs.com/software-and-tools/usb-to-uart-bridge-vcp-drivers) (proprietary) |
| Install | `scoop install -g gesu/SiLabs-CP210x-Driver` (elevated shell) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SiLabs-CP210x-Driver) (`unigetui://package?manager=scoop&source=gesu&id=SiLabs-CP210x-Driver`) |

Silicon Labs' **CP210x Universal Windows Driver** (package 11.6.0, INF 11.6.0.420 dated 14 August 2026; release notes dated 15 September 2026). It provides COM ports for CP2102/CP2102N/CP2104, CP2105 and CP2108 and compatible devices, including the Heltec WiFi LoRa 32 V3. Standard hardware IDs: `USB\VID_10C4&PID_EA60`, EA63, EA70, EA71, EA7A and EA7B. Windows 10 1803 or later; x86, x64, ARM and ARM64 driver files are in one ZIP. Custom USB IDs may require a different INF.

## Automatic download

The [official ZIP](https://www.silabs.com/documents/public/software/CP210x_Universal_Windows_Driver.zip) is unversioned. Normal curl returned HTTP 403, including with a changed User-Agent, cookies, Referer and alternate vendor domains. Both curl_cffi 0.17.1 and native curl-impersonate 2.4.2 successfully downloaded the identical ZIP on the maintainer's Windows machine using a Firefox profile. See [the research](../research/heltec-v3-usb.md).

Scoop's normal downloader runs before its install hooks. This package therefore uses the bucket's fixed LICENSE as its standard download and [Get-CP210x.ps1](../../scripts/silabs-cp210x-driver/Get-CP210x.ps1) to fetch the actual ZIP from Silicon Labs in `pre_install`. It invokes only the executable from the global [curl-impersonate](curl-impersonate.md) package, not the user's PATH; a per-user copy is insufficient. If required, install it globally first:

```powershell
scoop install -g gesu/curl-impersonate
scoop install -g gesu/SiLabs-CP210x-Driver
```

The helper disables curl's configuration file, preserves TLS certificate verification, restricts requests and redirects to HTTPS, and aborts unless the real ZIP matches the pinned SHA-256, full INF version and Microsoft Hardware Compatibility Publisher catalogue signature. The ZIP is extracted only after those checks. PnPUtil performs Windows driver-package validation. No optional registry-update batch files are run. Neither the ZIP nor the driver binaries are hosted by this bucket.

Actual ZIP SHA-256:

```text
6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98
```

The normal `SHA256SUMS` entry covers the placeholder only, not the actual driver ZIP. Do not interpret that entry's VirusTotal result as a driver verdict. Check [the actual ZIP hash on VirusTotal](https://www.virustotal.com/gui/file/6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98) separately; the result has not been verified here.

## Installing and removing

Global install only: the package adds the INF with `pnputil /add-driver ... /install`. A pre-existing driver is not claimed. New ownership entries in `persist\published-inf.txt` record the published OEM INF name and its content SHA-256 when it matches the supplied INF byte-for-byte. Uninstall checks that identity before removal; old catalogue-only records from the previous CAB-based manifest and mismatches are retained for manual review in [DriverStore-Explorer](driverstore-explorer.md). Updating does not remove older driver packages from the Windows driver store. No file associations.

## Version checks

The [vendor JSON API](https://www.silabs.com/sl/search/softwaredocumentsearchquery.json/ct-software/ct-software_cmsis-packs/soft-drivers_vcp-drivers.json) reports the three-part package version. The native downloader can retrieve the ZIP and its INF supplies the actual four-part version. From the repository root, run the read-only candidate check (no driver installation):

```powershell
.\scripts\silabs-cp210x-driver\Get-CP210x.ps1 -CurlPath (Join-Path (scoop prefix curl-impersonate) 'curl-impersonate.exe')
```

The script reports the vendor version, INF version, SHA-256, archive size and catalogue signature status. A new hash requires review before it is pinned. Standard Excavator autoupdate and the actual-ZIP hash-index integration are not enabled yet; the URL is unversioned and normal hash downloads fail. The custom script, Scoop install/update/uninstall and all architecture dependency builds still need Windows validation.

## Checking COM ports

After connecting the device, list the present serial ports in PowerShell:

```powershell
Get-PnpDevice -PresentOnly -Class Ports
```

Look for the Silicon Labs CP210x USB-to-UART bridge and its COM port.

## Checking the active driver

After connecting the device, run in PowerShell:

```powershell
Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like 'USB\VID_10C4*' } | Format-Table DeviceName, DriverVersion, InfName
```

The filter covers Silicon Labs USB devices with VID 10C4. Check the matching CP210x bridge's actual driver version and published INF.

This reports the driver associated with the matching device, not every package staged in the Windows driver store.

[All packages](../../README.md#packages)
