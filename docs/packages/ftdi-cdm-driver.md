# FTDI-CDM-Driver

| | |
|---|---|
| Manifest | [`bucket/FTDI-CDM-Driver.json`](../../bucket/FTDI-CDM-Driver.json) |
| Upstream | [FTDI VCP](https://ftdichip.com/drivers/vcp-drivers/) / [D2XX](https://ftdichip.com/drivers/d2xx-drivers/) |
| Install | `scoop install -g gesu/FTDI-CDM-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=FTDI-CDM-Driver) (`unigetui://package?manager=scoop&source=gesu&id=FTDI-CDM-Driver`) |

FTDI CDM desktop 2.12.36.20 includes both D2XX and VCP driver components. The x86/x64 ZIP and separate ARM64 ZIP are from [ATAC](https://atac.com.tw/de/5203/ftdi-vcp-driver/), an adapter vendor, not a byte-verified official mirror. Both are pinned to the hashes of the maintainer-supplied archives. The maintainer approved ATAC as the download source on 14 December 2026. The official FTDI site was inaccessible for direct archive comparison. Upstream INF licence is proprietary and remains unmodified.

**For genuine FTDI components only.** The upstream licence warns that non-genuine components may be irretrievably damaged. The warning is not proof of deliberate damage by this release. USB IDs alone do not authenticate a chip. Install only after verifying the intended hardware. Do not install on unknown clones. No automatic dependency is added to existing bundles.

## Installation and ownership

Global elevated Windows x86, x64 or ARM64. Both INF hashes and Microsoft catalog signatures are checked before staging. PnPUtil stages FTDIBUS first and FTDIPORT second, without /install or /force. No setup executable is run and no certificates are imported. Staging can still change PnP selection during future enumeration; it does not guarantee unchanged active drivers.

Installation refuses when an existing OEM INF contains the generic FT2232 channel A hardware ID and WinUSB. This is a conservative conflict guard, not a complete detector for every customized INF. ESP-Prog and other competing drivers are not removed automatically. Verify the selected driver on actual devices.

Only newly published INF names with source-matching SHA-256 are recorded in `persist/published-inf.txt`. A partial installation may leave staged drivers and ownership records. Existing copies are not adopted. Real uninstall attempts removal in reverse order without /force or /uninstall; in-use packages are retained with ownership records for manual review. Updates retain older records. No independent settings, shortcuts or associations. No automatic update because the source and exact INF hashes need manual review.

## Validation

Maintainer-supplied archives passed ZIP CRC, SHA-256 and PE architecture checks; all four catalog content signatures passed OpenSSL verification. The maintainer subsequently reported four Valid Windows Authenticode signatures from Microsoft Windows Hardware Compatibility Publisher. This does not prove complete catalog membership, official byte equivalence or physical driver operation. No install/uninstall test, VirusTotal result, PowerShell lint or live Scoop test yet. Main/Extras name search found no matching manifest; all-bucket search remains incomplete. See [FTDI archive research](../research/ftdi-cdm.md).

[All packages](../../README.md#packages)
