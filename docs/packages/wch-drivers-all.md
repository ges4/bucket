# WCH-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/WCH-Drivers-All.json`](../../bucket/WCH-Drivers-All.json) |
| Upstream | WCH |
| Install | `scoop install -g gesu/WCH-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=WCH-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=WCH-Drivers-All`) |

Includes the two packaged WCH serial driver families. CH347 non-UART SPI/I2C/JTAG and other WCH interfaces are outside this bundle. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART bridge |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |

Windows x86, x64 and ARM64. CH343C uses a revision-qualified ID sharing a PID with CH340; let Windows select the best matching signed driver. Do not force a binding. Install individual dependencies when only one interface is needed.

Uninstalling the metapackage leaves all dependencies installed. No independent settings, data, shortcuts or associations. Windows installation and removal have not been tested for this bundle.

[Research](../research/board-driver-bundles.md) · [All packages](../../README.md#packages)
