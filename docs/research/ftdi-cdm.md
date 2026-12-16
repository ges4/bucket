# FTDI CDM 2.12.36.20: desktop and ARM64 archive review

Research date: 14 December 2026. The maintainer supplied both ATAC-linked ZIP archives after an older FTDI direct download returned HTTP 403. The current FTDI [release announcement](https://ftdichip.com/cn/windows-driver-updates-released-vcp-d2xx-and-winusb-d3xx/) and [indexed driver listing](https://ftdichip.com/drivers/vcp-drivers/?x=6805) confirm version 2.12.36.20. The manufacturer's download could not be retrieved from the research environment (DNS failure for ftdichip.com). ATAC copies have not been compared byte-for-byte against FTDI downloads.

## Archive evidence

| Architecture | Archive | Bytes | SHA-256 |
|---|---|---:|---|
| x86/x64 | [Desktop ZIP](https://www.atac.com.tw/wp-content/uploads/CDM-v2.12.36.20-WHQL-Certified.zip) | 1,628,167 | `e8ebf401d06994183694d78e5855ed5ab026bdfa8c3d4e4ccde09ec238a0eaf1` |
| ARM64 | [ARM64 ZIP](https://www.atac.com.tw/wp-content/uploads/CDM-v2.12.36.20-for-ARM64-WHQL-Certified.zip) | 1,107,188 | `a1db1476615326e9d03033f918f4a0762913e2eba4c1fbeec466d99112fb0c79` |

Both ZIP CRC checks passed. Both contain the combined D2XX/VCP driver, without a setup executable. All four INF files declare DriverVer=10/28/2024,2.12.36.20. Desktop bus and port kernel binaries have x86 (014C) and amd64 (8664) PE machine values; ARM64 bus and port kernel binaries have AA64. The ARM64 ZIP also contains an x86 D2XX user-mode DLL, not an x86 kernel driver.

| Archive | File | SHA-256 |
|---|---|---|
| Desktop | ftdibus.inf | `9c8c5f39953965e7ac205826346898f974bd0916d487528c5d7925ba122b98a2` |
| Desktop | ftdiport.inf | `ef52d16fc306bbaab384c767e5b8c4c7babcf622099fda9cb8d9d72651760209` |
| Desktop | ftdibus.cat | `b5376ae984033e0a503b793e31121f3208453a505bf9ac150f466690504782ef` |
| Desktop | ftdiport.cat | `134b692a4af2148d60c6e1874fa6e6af12507b3c5dc64a2a568e44ec1d64fe9f` |
| ARM64 | ARM64/Release/FTDIBUS.inf | `9193a11af993bab444d3ab3ee23e365bf4634ed62fe91a995a8bd6ef4e908c71` |
| ARM64 | ARM64/Release/FTDIPORT.inf | `7b020067ef299af4bb666c42ae6bc9603980852c96a1b8d3b3a57fbfed897d9d` |
| ARM64 | ARM64/Release/ftdibus.cat | `b0d8aff4a3f819c5ed61445574e551af6dc73168db8e31560e03a8d975316c50` |
| ARM64 | ARM64/Release/ftdiport.cat | `75e2b30688028ceb285363252c46ebf4e3dc92c46bdf29ca62aa17bcb6983216` |

All four catalogs passed OpenSSL PKCS#7 content verification (smime -verify -noverify). Embedded certificates identify Microsoft Windows Hardware Compatibility Publisher, issued by Microsoft Windows Third Party Component CA 2012. Each matching raw INF SHA-256 occurs in the verified catalog content. This is not a trusted Windows chain check, revocation check, or comprehensive catalog membership/kernel-policy audit. The maintainer subsequently ran Get-AuthenticodeSignature on all four CAT files on Windows: every status was Valid, with Microsoft Windows Hardware Compatibility Publisher as signer. No Windows driver installation was attempted, no certificates were imported, and no VirusTotal result is asserted.

## Hardware coverage and conflict

| INF | Desktop active IDs | ARM64 active IDs |
|---|---:|---:|
| FTDIBUS (USB class) | 94 (union of 93 per model section) | 93 |
| FTDIPORT (Ports class) | 31 | 31 |

The desktop-only bus ID in the union is USB VID_0403&PID_6035&REV_2500. The port ID sets match. These counts describe INF model entries, not a count of physical boards or proof that all devices are usable.

| USB ID | Example |
|---|---|
| 0403:6001 | FT232-family converter |
| 0403:6010 MI_00 and MI_01 | FT2232-family channels A and B |
| 0403:6011 MI_00 through MI_03 | FT4232-family channels |
| 0403:6014 | FT232H-family converter |
| 0403:6015 | FT-X family |

The ESP-Prog, Kaluga and WROVER WinUSB INFs match 0403:6010 MI_00, which is also present in both FTDI bus INFs. PnP ranking and enumeration can change the active driver; staging alone is not a guarantee of no later rebinding. Do not force updates or add ESP-Prog to a broad serial-driver bundle.

```mermaid
flowchart TD
    A["Genuine FTDI USB device"] --> B["FTDIBUS: USB converter"]
    B --> C["D2XX application interface"]
    B --> D["FTDIPORT: virtual COM port"]
    E["FT2232 channel A"] --> B
    E -. competing match .-> F["ESP-Prog WinUSB"]
    G["FT2232 channel B"] --> B
```

*Original conceptual diagram. D2XX/VCP and WinUSB selection depends on the device and driver configuration.*

## Licence and counterfeit-device warning

The supplied INF headers contain the proprietary FTDI licence. Clauses 1.2–1.5 restrict use to genuine FTDI components and warn that use with non-genuine components may irretrievably damage them. The licence text is preserved unmodified. This warning is not evidence that the specific reviewed version intentionally damages chips or that any connected device is counterfeit. USB VID/PID alone does not establish authenticity. The vendor [driver page](https://ftdichip.com/drivers/vcp-drivers/) allows distribution without altering the licence information, but the bucket should link to downloads rather than redistribute the ZIP files.

## Packaging decision and next tests

- Prefer a verified FTDI original or an exact appropriately matched Microsoft Update Catalog distribution. The maintainer approved ATAC as the primary hash-pinned source on 14 December 2026 after Windows reported Valid for all four catalogs. Do not describe it as a verified byte-identical mirror.
- Before any installation, validate the four CATs on Windows with Get-AuthenticodeSignature, and where the Windows SDK is available use SignTool with kernel policy and catalog membership checks for the INF and referenced binaries. Do not import the included CER files or disable signature enforcement.
- Candidate FTDI-CDM-Driver should be global-only, preserve both signed INFs, record only newly published matching INF names and hashes, avoid forced device binding, and remove only owned packages. Prefer explicit selection for genuine FTDI hardware; warn about generic FT2232 overlap and the licence's counterfeit-device warning.
- Do not silently add FTDI as an automatic dependency of existing installed broad bundles; use only explicit opt-in bundles, with the genuine-component warning. Standalone and bundle runtime checks remain outstanding.
- The [FTDI-CDM-Driver](../packages/ftdi-cdm-driver.md) now uses the two hash-pinned ATAC sources, stages the bus and port INFs without /install, rejects competing FT2232 WinUSB INFs and preserves the ownership ledger. Official byte equivalence and runtime validation remain pending. Three explicitly selected vendor bundles now depend on FTDI CDM: [Arduino](../packages/arduino-drivers-all.md), [DFRobot](../packages/dfrobot-drivers-all.md) and [Adafruit](../packages/adafruit-drivers-all.md). The explicit [USB serial with FTDI](../packages/usb-serial-drivers-all-with-ftdi.md) and [Embedded](../packages/embedded-drivers-all.md) bundles now also include FTDI. Existing general bundle dependencies remain unchanged. The new bundles and standalone driver still require Windows runtime tests.

[Board coverage](embedded-board-coverage.md) · [Research index](README.md)

## Remaining tasks

- [ ] **FTDI-CDM-Driver — validation**: both ATAC archive hashes, INF and four Microsoft catalog signatures verified; Windows reported Valid for all four. Maintainer approved ATAC as the hash-pinned source. Confirm official byte equivalence, full catalog membership, live Scoop install/uninstall, FT2232 guard and rollback, all architectures and VirusTotal. No broad automatic dependencies until explicitly opted in. See [research](ftdi-cdm.md).
