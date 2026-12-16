# WCH CH343SER 2.2 archive review

Research date: 14 December 2026. Maintainer supplied CH343SER.ZIP after earlier review of Seeed's 1.8.2023.09 reference.

| Item | Result |
|---|---|
| Archive | 635,034 bytes, ZIP CRC OK |
| SHA-256 | `6084fd47cc2a6bf27eb3df3a6f57430ec8a3fa69d8f32dc9c6f6807816a15e57` |
| INF | 23,908 bytes; SHA-256 `beb0a14ae91338feba30a679d0397e3e52d89a9a309d77f0c14b0601e28602c2` |
| CAT | 17,702 bytes; SHA-256 `51b0406cab638155608f1cc60175571c16514c97a4ad4d3bb251268e6452ea0b` |
| DriverVer | 05/19/2026, 2.2.2026.05 |
| Kernel SYS PE machines | 014C x86, 8664 x64, AA64 ARM64 |
| Catalog signer | Microsoft Windows Hardware Compatibility Publisher |
| PKCS#7 content signature | OpenSSL smime -verify -noverify successful; trust chain NOT checked |

The main and WIN 1X layouts have identical corresponding driver files. The archive is not the older GitHub WCH-IC/download CH343 asset (633,384 bytes). The [vendor download page](https://www.wch-ic.com/downloads/CH343SER_ZIP.html) and [independent review](https://techbenchlab.com/ch9102-ch343-driver/) identify package 2.2 and endpoint id=330. Local DNS prevented live URL and mirror tests. The subsequent maintainer x64 Scoop log confirms the live URL, hash, signature gate and driver-store installation (oem64.inf). Full catalog audit, physical binding, removal, other architectures and VirusTotal remain untested; see [test evidence](embedded-board-coverage.md).

## Active hardware model IDs

40 distinct active hardware IDs were extracted from model entries, excluding commented-out lines. Newly observed IDs compared with the earlier supplied 2023 reference include the following.

| Chip | ID (VID 1A86) |
|---|---|
| CH343C | 7523 REV_8234 |
| CH339 | 55E7 MI_00/01 |
| CH346 | 55EB MI_00; 55EC MI_00/02 |
| CH9111 | 55E9; 55EA MI_00/02 |
| CH9114 | 55E8 MI_00/02/04/06 |
| CH9105 | 55EF MI_00/02/04/06 |
| CH9433 | 5610 MI_01 |

CH346 55EB MI_02 is commented out, not an active model match. CH343C shares PID 7523 with CH340 but requires the revision-qualified ID. Keep both signed packages separate and let Windows rank matches. CH347 UART interfaces are not the SPI/I2C/JTAG interfaces.

```mermaid
flowchart TD
    A["WCH USB device"] --> B["Inspect full hardware ID"]
    B --> C["7523 REV_8234"]
    B --> D["Ordinary CH340 / CH341"]
    B --> E["55xx / other matching enhanced IDs"]
    C --> F["CH343SER"]
    E --> F
    D --> G["CH341SER"]
```

[Package](../packages/wch-ch343ser-driver.md) · [Research index](README.md)

## Remaining tasks

- [ ] **WCH-CH343SER-Driver — validation**: Maintainer x64 log confirms current URL, matching hash, Authenticode gate and PnPUtil addition (oem64.inf). Remaining: device binding, upgrade, removal, x86/ARM64, CH343C selection, full catalog audit and VirusTotal. See [Windows test evidence](embedded-board-coverage.md).
