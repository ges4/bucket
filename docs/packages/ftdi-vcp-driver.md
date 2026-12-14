# FTDI-VCP-Driver

| | |
|---|---|
| Manifest | [`bucket/FTDI-VCP-Driver.json`](../../bucket/FTDI-VCP-Driver.json) |
| Upstream | [FTDI](https://ftdichip.com/drivers/vcp-drivers/) |
| Install | `scoop install -g gesu/FTDI-VCP-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=FTDI-VCP-Driver) (`unigetui://package?manager=scoop&source=gesu&id=FTDI-VCP-Driver`) |

An alias of [`FTDI-CDM-Driver`](ftdi-cdm-driver.md). Virtual COM port (VCP) driver component is part of the combined package; both signed INFs are staged. This is not a separate driver or SDK. The only download is the pinned bucket LICENSE. Global elevated x86, x64 or ARM64 Windows. Removing the alias leaves the target installed. No independent settings, data, shortcuts or associations.

**Genuine FTDI components only:** the upstream licence warns that non-genuine components may be irretrievably damaged. Staging can affect future PnP selection. The target refuses known competing FT2232 WinUSB INFs. See [FTDI archive review](../research/ftdi-cdm.md) for source and verification limits.

[All packages](../../README.md#packages)
