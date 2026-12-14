# Arduino-Drivers-All

| | |
|---|---|
| Manifest | [`bucket/Arduino-Drivers-All.json`](../../bucket/Arduino-Drivers-All.json) |
| Upstream | Silicon Labs, WCH and FTDI |
| Install | `scoop install -g gesu/Arduino-Drivers-All` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Arduino-Drivers-All) (`unigetui://package?manager=scoop&source=gesu&id=Arduino-Drivers-All`) |

The [official classic Nano](https://support.arduino.cc/hc/en-us/articles/4405107443986-Classic-Nano-is-detected-as-unknown-FT232R-USB-UART-Windows) uses FT232R. The [Arduino support guide](https://support.arduino.cc/hc/en-us/articles/360018131160-If-your-board-is-not-detected-by-Arduino-Cloud-Editor) also discusses generic USB chips. CH340, CH9102 and CP210x are included for compatible third-party boards, not a claim that all official Arduino products use them. Uno R3 ATmega16U2 and native CDC boards are distinct; board-specific DFU, debug probes and IDE drivers are not covered.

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
