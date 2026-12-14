# USB-Serial-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/USB-Serial-Drivers-All.json`](../../bucket/USB-Serial-Drivers-All.json) |
| Upstream | Silicon Labs and WCH |
| Install | `scoop install -g gesu/USB-Serial-Drivers-All   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=USB-Serial-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=USB-Serial-Drivers-All`) |

Includes the three currently packaged USB UART bridge drivers. FTDI CDM remains in TODO and is not included; native Windows CDC and unrelated serial interfaces are not separate dependencies. The metapackage downloads only the pinned bucket LICENSE. It does not merge or alter signed vendor INFs.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART bridge |
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART bridge |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |

Windows x86, x64 and ARM64. CH343C uses a revision-qualified ID sharing a PID with CH340; let Windows select the best matching signed driver. Do not force a binding. Install individual dependencies when only one interface is needed.

Uninstalling the metapackage leaves all dependencies installed. No independent settings, data, shortcuts or associations. Windows installation and removal have not been tested for this bundle.

[Research](../research/board-driver-bundles.md) · [All packages](../../README.md#packages)
