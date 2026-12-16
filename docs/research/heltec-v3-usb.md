# Heltec WiFi LoRa 32 V3: USB serial and firmware flashing

Research date: 14 December 2026. Trigger: a Heltec V3 was not visible in Meshtastic during a firmware-flashing attempt. It was not established whether the missing device was in the browser's serial-port chooser, the flasher's model list or the Meshtastic client. No physical board or Windows installation was tested during this research.

## Hardware and boot mode

Heltec's [V3 product page](https://heltec.org/project/wifi-lora-32-v3) identifies the ESP32-S3 MCU, SX1262 radio and CP2102 USB-to-UART bridge. The USB-C connector is used for power, programming and serial communication. The bridge is a separate chip, so resetting the ESP32-S3 into its ROM serial bootloader does not normally change the Windows COM port. This is not USB DFU. Do not select firmware for V4, Mesh Node T1 or another board.

To enter the ROM download mode manually:

1. Connect the board to the computer with a data-capable USB cable.
2. Hold PRG (BOOT/GPIO0).
3. Press and release RST while holding PRG.
4. Release PRG.

See [Heltec's ESP32 quick start](https://wiki.heltec.org/docs/devices/open-source-hardware/esp32-series/esp32-quick-start) and [Espressif's ESP32-S3 boot mode selection](https://docs.espressif.com/projects/esptool/en/latest/esp32s3/advanced-topics/boot-mode-selection.html). The OLED may be blank while normal firmware is not running. A blank display alone does not establish that the ROM loader is active. Press RST without holding PRG to attempt a normal boot.

## Windows drivers in this bucket

| Package | Version at the start of research | Relevance |
|---|---|---|
| [`SiLabs-CP210x-Driver`](../packages/silabs-cp210x-driver.md) | 11.5.0.417 | Correct driver for the documented CP2102 bridge |
| [`WCH-CH341SER-Driver`](../packages/wch-ch341ser-driver.md) | 3.9.2024.9 | CH340/CH341 bridges; not the documented Heltec V3 interface |

At the start of this research the CP210x manifest used a Microsoft Update Catalog CAB, with `silabser.inf`, for x86, x64 and ARM64. It installs globally with `pnputil /add-driver ... /install` and tracks newly added OEM INF entries for uninstall. Windows may already have a compatible driver; installing another one is not necessary if the device works.

From an elevated PowerShell session:

```powershell
scoop update
scoop install -g gesu/SiLabs-CP210x-Driver
```

Reconnect the board and inspect its presence in Windows:

```powershell
Get-PnpDevice -PresentOnly -Class Ports
Get-PnpDevice -PresentOnly | Where-Object InstanceId -Like 'USB\VID_10C4*'
```

The standard CP2102 USB ID is `USB\VID_10C4&PID_EA60`. A working port normally appears as a Silicon Labs CP210x USB-to-UART bridge with a COM number. The second command also helps identify a device without a working COM-port driver. Custom USB IDs can require a different INF.

The board-specific alias [Heltec-V3-USB-Driver](../packages/heltec-v3-usb-driver.md) installs the same CP210x package (currently 11.6.0.420), without an independent driver. Alias installation remains untested.

## Diagnose the missing device

| Observation | Next check |
|---|---|
| No USB device appears in Windows | Try a known data cable and another USB port, without a hub. Compare the present-device list before and after plugging in. Boot mode alone does not fix a missing USB bridge. |
| CP210x is present but no COM port is available | Check Device Manager for an error and install the VCP driver if needed. |
| COM port exists but the web flasher does not list it | Use Chrome or Edge, check Web Serial permission, and close other serial clients. |
| COM port opens but firmware flashing fails to connect | Enter ROM download mode manually; reselect the port and consult the esptool troubleshooting guide. |
| V3 is absent from the model list | Select the Heltec manufacturer and look for Heltec V3. Model selection is separate from Windows port enumeration. |
| Meshtastic mobile app cannot find the board by Bluetooth during download mode | The ROM loader does not run Meshtastic or advertise its Bluetooth service. Exit download mode with RST and ensure Meshtastic firmware boots. |

Use the [Meshtastic Web Flasher](https://flasher.meshtastic.org/) with the [official ESP32 flashing guide](https://meshtastic.org/docs/getting-started/flashing-firmware/esp32/web-flasher/). Choose the exact board and avoid an erase/full-install operation unless a clean install is intended and existing settings and keys have been backed up. See [esptool troubleshooting](https://docs.espressif.com/projects/esptool/en/latest/esp32s3/troubleshooting.html) for connection errors.

## Driver update candidate

The bucket's version 11.5.0.417 is still listed in the [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=cp210x), dated 9 December 2025 there. Silicon Labs' [CP2102 software and tools page](https://www.silabs.com/interface/usb-bridges/classic/device.cp2102?tab=softwareandtools) lists version 11.6.0 of the Universal Windows Driver; its [technical resource search](https://www.silabs.com/support/resources.ct-software.p-wireless_proprietary_si10xx.page%3D10) lists 2 October 2026 as the added date.

The vendor's release number is not necessarily the INF's full four-part `DriverVer` value. Before changing the manifest, obtain the [official driver archive](https://www.silabs.com/documents/public/software/CP210x_Universal_Windows_Driver.zip) or a corresponding Microsoft Update Catalog package, inspect the archive and INF, verify hardware IDs, architectures, catalog signature and SHA-256, check VirusTotal and test install/update/uninstall on Windows. The direct archive download failed with a DNS resolution error for silabs.com on 14 December 2026; the 11.6.0 archive, INF version, signing, hash, and compatibility have not been independently checked. Keep the existing manifest and its hash until those checks are complete.

### Follow-up: Windows archive inspection (14 December 2026)

The maintainer supplied a PowerShell transcript for an existing `CP210x_Universal_Windows_Driver.zip`. The archive was 292,464 bytes; SHA-256 `6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98`. `tar -tf` and `Expand-Archive` succeeded. The root contains `silabser.inf`, `silabser.cat`, release notes and licence; the `arm`, `arm64`, `x64` and `x86` directories each contain `silabser.sys`. INF `DriverVer = 08/14/2026,11.6.0.420`; hardware IDs EA60, EA63, EA70, EA71, EA7A and EA7B are present. Windows `Get-AuthenticodeSignature` reported `Valid` for the catalogue, signed by Microsoft Windows Hardware Compatibility Publisher. The archive itself was not supplied, and catalogue membership and driver installation were not independently tested.

The size, full INF version and hash match the [Tech Bench Lab archive inspection](https://techbenchlab.com/cp2102-driver/) of 26 November 2026 (third-party corroboration, not an upstream checksum). However, the fresh `curl.exe -fL` request to the official ZIP returned HTTP 403 before the existing file was inspected. The assistant's environment could not resolve silabs.com, and no corresponding working Microsoft Update Catalog download was established. [A Silicon Labs community report](https://community.silabs.com/s/question/0D58Y0000A6YiWlSQK/why-does-the-silabscom-domain-return-sometimes-access-denied-when-the-request-header-has-platform-set-to-windows-i-had-a-ton-of-problems-with-the-site-not-loading-while-trying-to-download-drivers-for-cp2104-and-emulating-an-android-phone-fixed-it?language=en_US) describes browser-header-dependent access failures; a browser download is a useful diagnostic but does not establish Scoop compatibility.

Remaining blocker: a fresh automated download matching the recorded hash, preferably from the official source or Microsoft Update Catalog. Verify VirusTotal ([hash report](https://www.virustotal.com/gui/file/6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98); inaccessible during this check), catalogue membership and Windows installation/update/uninstall. Leave the existing CAB-based manifest unchanged rather than publishing an unverified download URL.

### Follow-up: supplied ZIP inspected directly (14 December 2026)

The supplied ZIP was independently opened without executing any of its contents. All ZIP member CRC checks passed. Its size (292,464 bytes) and SHA-256 (`6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98`) match the earlier transcript and the third-party archive inspection. The INF confirms `DriverVer = 08/14/2026,11.6.0.420`, `CatalogFile = silabser.cat`, the four architecture-specific model sections (minimum build 17134) and the standard CP2102 hardware ID. The package's own release notes give package version 11.6.0 and release date 15 September 2026; the website's October date is distinct. The release notes list fixes MCUSW-1544 (uninitialized-data exposure) and MCUSW-1543 (out-of-bounds write), plus MCUSW-1549 (WHQL certification). This makes the update worthwhile; no CVE identifier or successful Windows device test has been established.

The maintainer retried the vendor ZIP with a Linux Chrome User-Agent; curl again returned HTTP 403. The available Microsoft Update Catalog search snapshot lists 11.5.0.417 as its newest CP210x entry, but the exact 11.6.0.420 query was inaccessible, so the absence of a newer CAB is not confirmed. No reliable automated official download is known yet. The included `SLAB_License_Agreement_VCP_Windows.txt`, sections 3 and 4, restricts redistribution, including standalone distribution. Do not upload the ZIP to the bucket or its releases as a workaround. Keep the existing manifest until an appropriate download is verified. For a local test, use the unmodified ZIP and `pnputil /add-driver silabser.inf /install` from an elevated shell after extraction and hash validation; do not run the optional registry-update batch file. Windows trust/catalog membership and VirusTotal remain to be verified independently; the earlier Windows transcript reports a valid catalogue signature.

### Follow-up: automatic download solved (14 December 2026)

The maintainer's Windows tests confirmed that ordinary curl still returned 403 after changing User-Agent, checking the vendor root and Chinese domains, and using cookies plus Referer. Firefox downloaded the same ZIP; the HAR contains the official JSON metadata response. The vendor API is `https://www.silabs.com/sl/search/softwaredocumentsearchquery.json/ct-software/ct-software_cmsis-packs/soft-drivers_vcp-drivers.json`; the `content-type:software` array contains a `CP210x Universal Windows Driver` record with `sourceType: DAM`, the ZIP path and version 11.6.0.

The maintainer then ran curl_cffi 0.17.1 with the Firefox profile: the ZIP and JSON API both returned HTTP 200. Native curl-impersonate 2.4.2 was also tested on Windows x64. The release archive matched the GitHub asset digest `298626c1a8658012e3c33941dca5602a2ea544677f505e349c5777693ea8425c`, and the extracted executable downloaded the ZIP with:

```powershell
curl-impersonate --compressed --impersonate firefox160 -fL -o CP210x-verified.zip "https://www.silabs.com/documents/public/software/CP210x_Universal_Windows_Driver.zip"
```

The result matched the independently inspected 292,464-byte ZIP SHA-256 `6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98`. This supports a browser-compatible network-stack explanation; the precise Akamai decision remains unknown. No cookies, credentials, proxy or third-party mirror are required.

The Scoop integration uses a global native downloader, a pinned real ZIP hash checked before extraction, the exact four-part INF version, a valid Microsoft catalogue signature and PnPUtil. The native ZIP download is proven; the new Scoop hooks, native API call, automatic publishing, real-ZIP index integration and end-to-end Windows driver install/update/uninstall still require validation. The older CAB version and its restrictions above describe the initial state of this investigation.

### Follow-up: Windows Scoop update and active driver (14 December 2026)

The maintainer's Windows x64 console confirmed that the native curl-impersonate 2.4.2 package installed globally and the Scoop upgrade from CP210x 11.5.0.417 to 11.6.0.420 fetched the 292,464-byte official ZIP, matched the pinned SHA-256 and exact INF version, and reported a Valid Microsoft catalogue signature. PnPUtil added oem63.inf, requested a reboot and completed the Scoop update. COM11 remained present. The old oem61.inf (11.5.0.417) was manually deleted without force, and Win32_PnPSignedDriver then reported the active CP210x device using 11.6.0.420 and oem63.inf. A reboot, serial data transfer and Scoop uninstall were not verified in the supplied output. Aria2 returned error 1 for both ordinary GitHub downloads; Scoop's built-in fallback succeeded, so this is not evidence that the Silicon Labs custom downloader failed.

The shared custom payload record now indexes the actual ZIP rather than LICENSE. Version discovery and candidate approval remain separate; no automatic acceptance of a changed unversioned driver ZIP is enabled.

### Follow-up: shared downloader and version checks verified (14 December 2026)

The [CI run 49309696928](https://github.com/ges4/bucket/actions/runs/49309696928) passed 14 tests in each of Windows PowerShell 5.1 and PowerShell 7. The [Hashes run 49309971024](https://github.com/ges4/bucket/actions/runs/49309971024) reported OK for the actual CP210x custom payload, not the LICENSE placeholder. The [vt-get run 49309986766](https://github.com/ges4/bucket/actions/runs/49309986766) passed 24 offline regression tests and returned NO_DETECTIONS from the API for the [actual ZIP SHA-256](https://www.virustotal.com/gui/file/6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98), with index validation enabled. This is not a guarantee of safety; no sample was submitted.

The maintainer then ran the following commands in PowerShell 7.7.1 from the Scoop bucket checkout:

```powershell
.\bin\checkver.ps1 SiLabs-CP210x-Driver
.\bin\Update-CustomDownload.ps1 -App SiLabs-CP210x-Driver -ApproveSha256 '6d9259475219c8c6cc19512053e96d435ebbada3d90457fba7d49ee8d524ba98'
git status --short
```

Checkver reported 11.6.0.420. The approval updater reported Already current. The git status output was empty, confirming that re-approving the current digest leaves the checkout unchanged. These tests establish live version discovery and the no-change approval path. The scheduled Excavator check, changed-candidate approval path, rollback path, revised Scoop install hook, fresh install/uninstall, reboot and serial I/O, and non-x64 downloader builds still need separate validation. Automatic acceptance of new hashes remains disabled.

[Back to research](README.md)

## Remaining tasks

### Drivers

- [ ] **SiLabs-CP210x-Driver custom downloader validation**: Windows x64 Scoop update and active INF verified (11.6.0.420, COM11); shared Hashes/VT integration, both PowerShell CI environments, live local checkver and the unchanged-digest approval path verified. Remaining: reboot, serial I/O, fresh installation/uninstall with the shared hook, ARM64/x86 downloader builds, scheduled Excavator check, changed-candidate approval and rollback tests. Standard unattended autoupdate remains disabled pending trusted upstream hashes or a complete signed-payload verification policy. See [research](heltec-v3-usb.md).
