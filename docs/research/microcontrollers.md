# Microcontroller tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Microcontrollers

For ESP32, Arduino and similar boards (for example ESP32-S3 boards with a touch screen, which list Arduino IDE, ESP-IDF, MicroPython, PlatformIO and Scratch). USB drivers are already in the bucket: `WCH-CH341SER-Driver`, `SiLabs-CP210x-Driver`.

- [ ] **Arduino-IDE-2 — validation**: official x64 2.3.11 ZIP verified by maintainer (208,049,500 bytes, SHA-256 matches Extras, 7z test passes). Pending Windows install/update/uninstall, optional .ino association, conflict checks, Scoop wrappers, TLS, direct VirusTotal report, all-bucket search, verified mirror, and icon consent. See [package page](../packages/arduino-ide-2.md).
- [ ] **Arduino-IDE-1 — validation**: official 1.8.19 ZIP verified by maintainer (210,670,368 bytes; SHA-256 recorded; 7z test passes). Pending Windows portable junction behavior, simultaneous IDE 1/2 installation, optional .ino association, Scoop wrappers, TLS, direct VirusTotal report, wider bucket search, mirror and icon consent. See [package page](../packages/arduino-ide-1.md).
- [ ] **arduino-cli — validation**: maintainer verified official ZIP SHA-256 against GitHub release digest and 7-Zip test. Pending Windows runtime, Scoop wrappers, TLS, wider bucket search, mirror, VirusTotal report and icon consent. See [package page](../packages/arduino-cli.md).
- [ ] **CircuitPython**: [adafruit/circuitpython](https://github.com/adafruit/circuitpython), stable 11.0.0 (8 Dec 2026). Firmware is board-specific, not a Windows executable. Determine exact supported board IDs and distribution URLs from [circuitpython.org/downloads](https://circuitpython.org/downloads); package firmware as opt-in board-specific data only, no automatic flashing. Decide board selection and naming before manifests.
- [ ] **circup**: [adafruit/circup](https://github.com/adafruit/circup), [PyPI 3.2.1](https://pypi.org/project/circup/3.2.1/). Python CLI for managing CircuitPython board libraries; review wheel, requirements and isolated installation approach with gesu/Python-3; avoid unpinned dependency resolution and never change a connected board from install hooks.
- [ ] **CircuitPython-mpy-cross**: native host cross-compiler, stable CircuitPython 11.0.0. Official [S3 listing](https://adafruit-circuit-python.s3.amazonaws.com/index.html?prefix=bin/mpy-cross/); exact Windows binary URLs, architectures and hashes not yet verified. Keep its command separate from MicroPython mpy-cross.
- [ ] **CircuitPython-Library-Bundle — validation**: maintainer verified official ZIP SHA-256 against GitHub release digest and 7-Zip test. Pending Windows runtime, Scoop wrappers, TLS, wider bucket search, mirror, VirusTotal report and icon consent. See [package page](../packages/circuitpython-library-bundle.md). Separate 9.x, 10.x and source bundles remain to be verified.
- [ ] **CircuitPython-Community-Bundle — validation**: maintainer verified official ZIP SHA-256 against GitHub release digest and 7-Zip test. Pending Windows runtime, Scoop wrappers, TLS, wider bucket search, mirror, VirusTotal report and icon consent. See [package page](../packages/circuitpython-community-bundle.md). Separate 9.x, 10.x and source bundles remain to be verified.
- [ ] **Arduino-Lab-for-MicroPython — validation**: maintainer verified official ZIP SHA-256 against GitHub release digest and 7-Zip test. Pending Windows runtime, Scoop wrappers, TLS, wider bucket search, mirror, VirusTotal report and icon consent. See [package page](../packages/arduino-lab-for-micropython.md). Confirm Electron version, data path, updater, license metadata and serial access.
- [ ] **Arduino-MicroPython-Installer**: [official tool](https://github.com/arduino/lab-micropython-installer/releases/tag/v1.4.0), v1.4.0 Windows Setup EXE (111,066,376 bytes; no API digest). Inspect installer and firmware provenance, USB interfaces, licenses and rollback; no automatic flashing.
- [ ] **Arduino-MicroPython-Package-Installer**: [official tool](https://github.com/arduino/lab-micropython-package-installer/releases/tag/v1.0.1), v1.0.1 Windows Setup EXE (116,017,936 bytes; no API digest). Inspect installer, custom URL scheme, dependency sources, settings and licenses; no automatic board writes.

Research limits (15 Dec 2026): GitHub release metadata checked; local DNS failed for github.com, pypi.org, scoop.sh and amazonaws.com. Main contains arduino-cli, Extras contains arduino and thonny, Versions contains arduino18 and arduino-ide-rc; no matching CircuitPython manifests in these three bucket trees. Wider bucket search, actual downloads, archive inspection, hashes, mirrors, VirusTotal and Windows tests remain pending. CircuitPython 11 retains compatibility with 9.x/10.x MPY format, but library versions and board features still require compatibility checks.

- [x] **esptool**: prepared [esptool](../packages/esptool.md) 5.7.0, official standalone Windows x64 ZIP, verified archive digest and contents; four command shims, usage shortcut and conflict checks.
- [ ] **esptool — validation**: Windows install/update/uninstall, runtime and shortcut, Scoop wrappers, direct TLS certificate inspection, VirusTotal report (HTTP 429 / CAPTCHA) and all-bucket search remain pending. No verified alternative mirror.
- [ ] **Meshtastic-Web-Flasher**: official [web flasher](https://flasher.meshtastic.org/) ([meshtastic/web-flasher](https://github.com/meshtastic/web-flasher), GPL-3.0). Nuxt/Vue SPA, Node.js 24 and pnpm; no published GitHub releases. To check: commit-pinned production build served on loopback with Chromium Web Serial, API/CORS and firmware downloads, or a launcher for the official HTTPS site; browser profile persistence and update/uninstall. Main and Extras have no manifest. Source archive could not be downloaded in the execution environment (DNS); build, hash and Windows tests pending.
- [ ] **Espressif-Installation-Manager** (`eim`): Espressif's installer for ESP-IDF v6.0 and later ([espressif/idf-im-ui](https://github.com/espressif/idf-im-ui), replaces the old ESP-IDF Tools Installer), GUI and CLI, online and offline. The package installs only EIM; ESP-IDF itself (download 1.2 to 1.9 GB per version, several times that unpacked) stays outside Scoop, installed by EIM. To check: release assets (CLI `eim` and GUI separately?), where it installs IDF and keeps `eim_config.toml`, no Windows on ARM (ESP-IDF has none), no admin rights needed except for drivers.
- [ ] **PlatformIO-Core**: build system for many boards ([platformio/platformio-core](https://github.com/platformio/platformio-core), Apache-2.0), usually used from the VS Code extension. To check: installing it with `uv tool`/`pipx` from a package vs. its own installer script, `%USERPROFILE%\.platformio` (large: toolchains), the `pio` shim.
- [ ] **PlatformIO IDE**: the VS Code extension (`platformio.platformio-ide`), the usual way to use PlatformIO. Not a Scoop package by itself: to check whether a package (or `post_install` of `Visual Studio Code`) should install the extension with `code --install-extension`, or just a note pointing to it.
- [ ] **Thonny — validation**: maintainer verified official ZIP SHA-256 against GitHub release digest and 7-Zip test. Pending Windows runtime, Scoop wrappers, TLS, wider bucket search, mirror, VirusTotal report and icon consent. See [package page](../packages/thonny.md).
- [ ] **mpremote**: MicroPython's command-line tool for boards ([micropython/micropython](https://github.com/micropython/micropython/tree/master/tools/mpremote), MIT), from PyPI. To check: a package on `uv tool`/`pipx` like other Python CLIs, or skip in favour of Thonny.
- [ ] **mBlock**: Makeblock's Scratch 3-based block editor for Arduino, ESP32 and its own robots, with Python mode ([mblock.cc](https://mblock.cc/), proprietary freeware on open-source parts). To check: the Windows installer type (unpack?), whether it needs a sign-in, its device drivers, telemetry, and which boards (ESP32) it really supports.

### ESP flasher alternatives

Research snapshot: 22 Dec 2026. Compare with [esptool](../packages/esptool.md),
already packaged as the official standalone Windows x64 release. Espressif's
[alternatives guide](https://documentation.espressif.com/esptool/en/latest/esp32/index.html)
identifies espflash, esptool-js and OpenOCD as distinct alternatives; GUI
wrappers and firmware-specific web installers are not full replacements for
esptool, espefuse and espsecure.

#### Priority candidates

- [ ] **espflash** — [esp-rs/espflash](https://github.com/esp-rs/espflash),
  MIT OR Apache-2.0. Independent Rust CLI for ESP32-family chips (not ESP8266).
  Stable [v4.7.0](https://github.com/esp-rs/espflash/releases/tag/v4.7.0) provides
  `espflash-x86_64-pc-windows-msvc.zip` (7,763,057 bytes). Package the standalone
  upstream binary, not a local Cargo build; confirm archive layout, runtime
  dependencies, `espflash` shim, help shortcut and release digest autoupdate.
  No Windows ARM64 or x86 assets in this release.
- [ ] **cargo-espflash** — same [repository and stable release](https://github.com/esp-rs/espflash/releases/tag/v4.7.0),
  separate `cargo-espflash-x86_64-pc-windows-msvc.zip` (8,003,688 bytes).
  Cargo plugin (`cargo espflash`); do not conflate it with the standalone CLI.
  Check Cargo/Rust toolchain prerequisite and target-specific compiler setup;
  the standalone prebuilt plugin avoids a build during Scoop installation.
- [ ] **Espressif-Flash-Download-Tool** — official [download page](https://www.espressif.com/en/support/download/other-tools),
  [Windows GUI guide](https://docs.espressif.com/projects/esp-test-tools/en/latest/esp32/production_stage/tools/flash_download_tool.html)
  and [vendor ZIP](https://dl.espressif.com/public/flash_download_tool.zip).
  Developer and factory modes, several firmware images and read operations.
  The official guide points to a mutable unversioned URL; exact current version,
  versioned archive availability, architecture, licence/redistribution terms,
  file layout, settings/logs and update detection need verification. Prefer
  an immutable vendor URL if available; do not infer a licence from esptool.
  Never run factory, flash, erase or irreversible eFuse operations as hooks.
- [ ] **ESPFlash-GUI** — [gorinator/espflash-gui](https://github.com/gorinator/espflash-gui),
  MIT, Rust native Windows GUI. The upstream README lists `bin/espflash-gui-v0.3.exe`;
  repository API reports no published latest release. Verify commit-pinned
  binary provenance, build reproducibility, PE architecture, hash, signature,
  dependencies and whether version tracking is maintainable. Do not fetch a
  mutable raw branch file as a pinned package. Distinct from esp-rs/espflash.

#### Additional GUI candidates

- [ ] **ESP-Flasher** — [AjinkyaGokhale/esp-flasher-java](https://github.com/AjinkyaGokhale/esp-flasher-java),
  MIT, JavaFX wrapper around esptool, with a firmware catalogue. Stable
  [v1.0.4](https://github.com/AjinkyaGokhale/esp-flasher-java/releases/tag/v1.0.4)
  offers `ESP.Flasher-1.0.4.msi` (74,435,884 bytes). Inspect MSI architecture,
  bundled Java runtime, esptool installation/download behavior, firmware
  sources, cache and update mechanism. Prefer reuse of the bucket's esptool
  only if upstream supports it without an unmanaged duplicate; confirm
  unattended installation and safe uninstall.
- [ ] **NodeMCU-PyFlasher** — [marcelstoer/nodemcu-pyflasher](https://github.com/marcelstoer/nodemcu-pyflasher),
  MIT, GUI based on esptool. [v5.1.0](https://github.com/marcelstoer/nodemcu-pyflasher/releases/tag/v5.1.0)
  includes `NodeMCU-PyFlasher.exe` (18,829,529 bytes; no API digest). Repository
  is not archived, but last push reported Feb 2025. Verify bundled esptool
  version, Windows architecture, ESP32 support, dependencies and maintenance
  viability before adding a legacy package.
- [ ] **ESPHome-Flasher** — [esphome/esphome-flasher](https://github.com/esphome/esphome-flasher),
  MIT, archived 3 Jul 2023 and explicitly deprecated in favor of ESP Web Tools.
  Release [1.4.0](https://github.com/esphome/esphome-flasher/releases/tag/1.4.0)
  has Windows x64/x86 EXEs. Low priority; consider only a documented legacy
  use case, not an actively maintained replacement. Verify bundled components
  and applicability to modern chips before deciding whether to package.

#### Browser-based and debugging tools

- [ ] **ESP-Web-Tools** — [esphome/esp-web-tools](https://github.com/esphome/esp-web-tools),
  Apache-2.0, [documentation and demo](https://esphome.github.io/esp-web-tools/).
  Latest release [10.5.2](https://github.com/esphome/esp-web-tools/releases/tag/10.5.2)
  provides `esp-web-tools-10.5.2.tgz` (228,291 bytes). Web Serial firmware
  installer component with manifests and optional Wi-Fi configuration and logs;
  no standalone Windows executable. Evaluate a library package and explicitly
  named local demo/server variant if justified; verify npm dependencies,
  browser compatibility, loopback secure context and firmware/manifest CORS.
  Do not auto-download or flash firmware as part of installing the package.

Existing work should not be duplicated: see [esptool-js packaging](esptool-js/README.md)
for the JavaScript library and local UI plans; the Meshtastic-Web-Flasher task
above covers the firmware-specific web UI. OpenOCD is a JTAG/debugging tool,
not a drop-in serial flasher; retain its existing [debug probe research](iar-st-link-tools.md)
and review Espressif's fork separately if ESP-specific targets require it.

#### Evidence and validation gates

[GitHub release API](https://api.github.com/repos/esp-rs/espflash/releases/latest)
reports the following asset digests (metadata only, not independently verified):

| Asset | SHA-256 from release API |
|---|---|
| `espflash-x86_64-pc-windows-msvc.zip` | `2b10333e4f4f1a26024259b0cc1942ba17f27b3c530621c6111f4c10ac70213e` |
| `cargo-espflash-x86_64-pc-windows-msvc.zip` | `1c299f16ceec76c2934895cc52bc71b93a5c8d60d525357300626707448bc7c0` |
| [`ESP.Flasher-1.0.4.msi`](https://api.github.com/repos/AjinkyaGokhale/esp-flasher-java/releases/latest) | `a366405f9fe61dac1b09392f3103c7f6a59ca8121d4dd1c89a8c63678d233afb` |
| [`esp-web-tools-10.5.2.tgz`](https://api.github.com/repos/esphome/esp-web-tools/releases/latest) | `35681b4f1910a95f51a592ad9701f059ff60d2902ad94df9e1ad7ee59ab6b7ca` |

Main and Extras were checked by exact manifest filenames for espflash,
cargo-espflash, espflash-gui, esp-flasher, nodemcu-pyflasher, esphome-flasher
and esp-web-tools: no exact-name matches. Main has openocd 0.12.0. Other names
and community buckets remain to be searched; this is not a uniqueness claim.
None of the new candidate binaries were downloaded, extracted or executed in
this research pass. Independent hashes, licences beyond upstream metadata,
mirrors, VirusTotal, TLS, Scoop lifecycle and physical-device tests remain
open. Test shims and help first without connected hardware, then explicitly
approved hardware operations on a suitable test board. No manifests have been
activated by this research.
