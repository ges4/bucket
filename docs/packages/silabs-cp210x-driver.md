# SiLabs-CP210x-Driver

| | |
|---|---|
| Manifest | [`bucket/SiLabs-CP210x-Driver.json`](../../bucket/SiLabs-CP210x-Driver.json) |
| Upstream | [Silicon Labs](https://www.silabs.com/software-and-tools/usb-to-uart-bridge-vcp-drivers) (proprietary) |
| Install | `scoop install -g gesu/SiLabs-CP210x-Driver` (elevated shell) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SiLabs-CP210x-Driver) (`unigetui://package?manager=scoop&source=gesu&id=SiLabs-CP210x-Driver`) |

Silicon Labs' **CP210x Universal Windows Driver**. The current INF version is in the manifest; the vendor package version has three parts and the INF version has four. It provides COM ports for CP2102/CP2102N/CP2104, CP2105 and CP2108 and compatible devices, including the Heltec WiFi LoRa 32 V3. Standard hardware IDs: `USB\VID_10C4&PID_EA60`, EA63, EA70, EA71, EA7A and EA7B. Windows 10 1803 or later; x86, x64, ARM and ARM64 driver files are in one ZIP. Custom USB IDs may require a different INF.

## Automatic download

The [official ZIP](https://www.silabs.com/documents/public/software/CP210x_Universal_Windows_Driver.zip) is unversioned. Normal curl returned HTTP 403, including with a changed User-Agent, cookies, Referer and alternate vendor domains. Both curl_cffi 0.17.1 and native curl-impersonate 2.4.2 successfully downloaded the identical ZIP on the maintainer's Windows machine using a Firefox profile. See [the research](../research/heltec-v3-usb.md).

Scoop's normal downloader runs before its install hooks. This package therefore uses the bucket's fixed LICENSE as its standard download and [Get-CP210x.ps1](../../scripts/silabs-cp210x-driver/Get-CP210x.ps1) to fetch the actual ZIP from Silicon Labs in `pre_install`. It invokes only the executable from the global [curl-impersonate](curl-impersonate.md) package, not the user's PATH; a per-user copy is insufficient. If required, install it globally first:

```powershell
scoop install -g gesu/curl-impersonate
scoop install -g gesu/SiLabs-CP210x-Driver
```

The helper disables curl's configuration file, preserves TLS certificate verification, restricts requests and redirects to HTTPS, and aborts unless the real ZIP matches the pinned SHA-256, full INF version and Microsoft Hardware Compatibility Publisher catalogue signature. The ZIP is extracted only after those checks. PnPUtil performs Windows driver-package validation. No optional registry-update batch files are run. Neither the ZIP nor the driver binaries are hosted by this bucket.

The manifest's schema-compatible `##` record pins the real ZIP's URL, browser profile and SHA-256. [Test-Hashes.ps1](../../bin/Test-Hashes.ps1) downloads and checks that actual archive, and `SHA256SUMS` indexes it instead of the technical LICENSE placeholder. Existing vt-get reports are selected by that real hash. The archive is marked lookup-only: vt-add can preview the hash, but refuses submission. Do not interpret the placeholder or a report with no detections as proof of driver safety.

## Installing and removing

Global install only: the package adds the INF with `pnputil /add-driver ... /install`. A pre-existing driver is not claimed. New ownership entries in `persist\published-inf.txt` record the published OEM INF name and its content SHA-256 when it matches the supplied INF byte-for-byte. Uninstall checks that identity before removal; old catalogue-only records from the previous CAB-based manifest and mismatches are retained for manual review in [DriverStore-Explorer](driverstore-explorer.md). Updating does not remove older driver packages from the Windows driver store. No file associations.

## Version checks and reviewed updates

The vendor JSON API reports a three-part version. The native downloader retrieves the ZIP and its INF supplies the four-part version. The existing Excavator runs the manifest's read-only checkver script. A changed candidate is reported with its SHA-256; it is not automatically trusted. From the repository root:

```powershell
.\bin\Get-CustomDownloadCandidate.ps1 -App SiLabs-CP210x-Driver
```

Review the actual archive, complete driver package signature/catalogue membership and upstream release before approving a new hash. The catalogue signature check alone is not a full package membership check. Apply only the reviewed SHA-256 with the custom update command, then review the manifest and checksum diff:

```powershell
.\bin\Update-CustomDownload.ps1 -App SiLabs-CP210x-Driver -ApproveSha256 '<reviewed SHA-256>'
```

A same-version replacement additionally needs `-AllowSameVersion`. The updater does not commit, push or install a driver. Scoop's built-in autoupdate schema cannot update the custom metadata and does not provide a trusted upstream checksum for this mutable ZIP. Do not force standard autoupdate. See the [automation documentation](../automation.md#custom-downloads).

**Validation (14 December 2026).** The maintainer's PowerShell 7.7.1 checkver returned 11.6.0.420. Re-approving the existing SHA-256 returned `Already current.` and left `git status --short` empty. [Hashes](https://github.com/ges4/bucket/actions/runs/49309971024) checked the actual ZIP successfully; [vt-get](https://github.com/ges4/bucket/actions/runs/49309986766) returned NO_DETECTIONS for its real digest. [CI](https://github.com/ges4/bucket/actions/runs/49309696928) passed both PowerShell environments. A changed candidate and the scheduled Excavator path have not yet been exercised. See the [research log](../research/heltec-v3-usb.md#follow-up-shared-downloader-and-version-checks-verified-14-december-2026).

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

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/SiLabs-CP210x-Driver.json` (version `11.6.0.420`):

> The bucket's Hashes and vt-get workflows check the real ZIP, not the placeholder.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
