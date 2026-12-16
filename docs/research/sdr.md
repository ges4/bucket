# SDR applications

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Radio (SDR)

Software for SDR receivers (RTL-SDR, Airspy, SDRplay and its MSi2500/MSi001 clones, HackRF). See the [Radio](../../README.md#radio) category in the README.

- [ ] **SDR++**: cross-platform SDR receiver ([AlexandreRouma/SDRPlusPlus](https://github.com/AlexandreRouma/SDRPlusPlus), GPL-3.0), RTL-SDR, Airspy, SDRplay, HackRF and others, plus SoapySDR. To check: the Windows zip in releases (portable), `config.json` and the modules' settings for `persist`, nightly vs. releases (a `-nightly` package?), drivers it needs (Zadig/WinUSB for RTL-SDR).
- [ ] **SDRangel**: SDR receiver and transmitter with many demodulators and decoders ([f4exb/sdrangel](https://github.com/f4exb/sdrangel), GPL-3.0); the same author's libmirisdr-4 drives MSi2500 clones on Linux. To check: the Windows installer or zip in releases, whether the Windows build includes MSi2500 support, settings location, size.
- [ ] **SDR Console**: receiver and server for many SDRs ([sdr-radio.com](https://www.sdr-radio.com/), freeware), sees MSi2500 clones as an RSP1. To check: download without sign-in, installer type (unpack?), licence terms for repackaging, its server mode.
- [ ] **HDSDR**: classic receiver on ExtIO plugins ([hdsdr.de](http://www.hdsdr.de/), freeware); works with MSi2500 clones through the SDRuno ExtIO. To check: installer type, settings (registry `HKCU\Software\HDSDR`?), and which ExtIO DLLs could ship as separate packages.
- [ ] **FoxSDR**: Windows SDR receiver with remote control from a browser and a plugin decoder catalogue, on SoapySDR (described by [hamradio.my](https://hamradio.my/?p=11917), open beta in 2026); the nearest Windows alternative to OpenWebRX (see NOT-PLANNED.md). To check: the official site and download, licence (open source?), whether it is out of beta.
