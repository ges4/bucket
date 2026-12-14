# Adafruit-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Adafruit-Drivers-All.json`](../../bucket/Adafruit-Drivers-All.json) |
| Upstream | Silicon Labs, WCH and FTDI |
| Install | `scoop install -g gesu/Adafruit-Drivers-All` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Adafruit-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Adafruit-Drivers-All`) |

[FTDI Friend](https://learn.adafruit.com/ftdi-friend/installing-ftdi-drivers) documents FT232R; the [WCH driver guide](https://learn.adafruit.com/how-to-install-drivers-for-wch-usb-to-serial-chips-ch9102f-ch9102) documents CH9102 and older Silicon Labs CP2104/CP2102N revisions. [USB-to-serial converter boards](https://learn.adafruit.com/dude-where-s-my-com-port/usb-to-serial-converter-boards) discusses CH340, FT232 and CP210x. The [older Windows driver installer](https://learn.adafruit.com/adafruit-arduino-ide-setup/windows-driver-installation) is intended for Windows 8.1 and earlier and is deliberately not included on modern Windows. Native CDC/UF2 and optional ESP32 native debug/DFU are distinct.

**Read before installing:** this opt-in bundle installs FTDI CDM. Use only if your FTDI components are genuine; FTDI's licence warns that non-genuine components may be irretrievably damaged. USB VID/PID alone does not establish authenticity. Unknown clones or a single known interface are better served by the individual matching package. The FTDI source is the maintainer-approved ATAC archive with pinned SHA-256; official byte equivalence and live runtime testing remain pending.

| Dependency | Interface |
|---|---|
| [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) | CP210x UART/VCP |
| [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) | CH340/CH341 UART/VCP |
| [`WCH-CH343SER-Driver`](wch-ch343ser-driver.md) | CH343/CH9102 and other matching enhanced UART bridges |
| [`FTDI-CDM-Driver`](ftdi-cdm-driver.md) | Genuine FTDI D2XX/VCP, stage only |

Windows 10 1803 or later, x86/x64/ARM64. Install globally from an elevated shell. FTDI's guard rejects a competing FT2232 channel A WinUSB INF; staging may still affect later PnP selection. No generic ESP-Prog WinUSB dependency.

Optional only when the hardware ID and debug/DFU mode match: [native ESP32 JTAG](espressif-usb-jtag-driver.md) (x86/x64), [ESP32-S2 DFU](espressif-esp32-s2-driver.md) (x64). Native USB CDC/UF2 often uses inbox Windows support. This is not an exhaustive driver set for every board.

The bundle downloads only the pinned bucket LICENSE. It does not merge or modify signed INFs. Removing it leaves dependencies installed. No independent settings, data, shortcuts or associations. Maintainer Windows x64 bundle install confirmed (1.0, hash and fallback OK). Fresh dependency installation, FTDI staging, physical binding, uninstall and other architectures remain untested.

[Board coverage research](../research/embedded-board-coverage.md) · [FTDI research](../research/ftdi-cdm.md) · [All packages](../../README.md#packages)
