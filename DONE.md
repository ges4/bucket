# Done

Entries moved out of [`TODO.md`](TODO.md): packages that were added, and entries that were dropped or replaced, newest first, each with what became of it.

## 2 Jan 2027

- [x] Added [avbroot](docs/packages/avbroot.md) 3.41.1 for Windows x64 and ARM64.

## 30 Dec 2026

- [x] Added [ASIO4ALL](docs/packages/asio4all.md) 2.22 with global installation and an offline settings shortcut.

- [x] Added [`SCMD-Workshop-Downloader`](docs/packages/scmd-workshop-downloader.md) 1.1.1-beta with SteamCMD integration and a UniGetUI icon.
- [x] Added [OP Auto Clicker](docs/packages/op-auto-clicker.md) 4.2 for Windows x64 with ACLib persistence.
- [x] Added [AssetRipper](docs/packages/assetripper.md) 2.1.0 for Windows x64 and ARM64.
- [x] Added [AssetRipper-Nightly](docs/packages/assetripper-nightly.md) 52477671423 for Windows x64 and ARM64.

## 29 Dec 2026

- [x] Packaged [PeerBlock](docs/packages/peerblock.md) 1.2.0.693 with the original x86 and x64 ZIPs and UniGetUI icon.
- [x] Added [No-IP-Client](docs/packages/no-ip-client.md) 5.7.0 from the official Windows download.
- [x] Added [No-IP-DUC](docs/packages/no-ip-duc.md) 4.1.1 from the official Windows download.
- [x] Added [FileBot](docs/packages/filebot.md) 5.3.1 for Windows x64 with its bundled Java runtime and persistent data.
- [x] Added [AyuGram](docs/packages/ayugram.md) 7.2.9 for Windows x64 with a persistent profile and a UniGetUI icon.
- [x] Prepared [AQtion](docs/packages/aqtion.md) 1.3.8. [Validation](docs/research/quake.md#remaining-tasks) remains open.
- [x] Prepared [Action-Quake-2](docs/packages/action-quake-2.md) 1.0. [Validation](docs/research/quake.md#remaining-tasks) remains open.
- [x] Prepared [AQtion-Steam](docs/packages/aqtion-steam.md) steam. [Validation](docs/research/steam-games.md#remaining-tasks) remains open.
- [x] Added [qBittorrent Enhanced Edition](docs/packages/qbittorrent-enhanced-edition.md) 5.3.2.10 with a portable profile. [Validation](docs/research/network-tools.md#network) remains open.
- [x] Added [qBittorrent](docs/packages/qbittorrent.md) 5.3.2 with a portable profile. [Validation](docs/research/network-tools.md#network) remains open.
- [x] Prepared [Urban-Terror](docs/packages/urban-terror.md) 4.3.4 from the official ZIP. [Windows and VirusTotal checks](docs/research/games.md#remaining-tasks) remain open.
- [x] Prepared [UrTUpdater](docs/packages/urtupdater.md) 4.0.3 from the official ZIP. [Windows and VirusTotal checks](docs/research/games.md#remaining-tasks) remain open.
- [x] Prepared [ositools](docs/packages/ositools.md) updater v5 for Steam and GOG. [Windows and VirusTotal checks](docs/research/game-launchers.md#remaining-tasks) remain open.

## 26 Dec 2026

- [x] **GLFW**: prepared [GLFW](docs/packages/glfw.md) 3.5.1; official binaries, SHA-256 and PE architectures verified; remaining Windows and VirusTotal checks in [research](docs/research/game-development.md#remaining-tasks).

- [x] **MeshCore CLI**: prepared [MeshCore-CLI](docs/packages/meshcore-cli.md) 1.6.18, verified the PyPI wheel and SHA-256, both entry points and Linux smoke tests; Windows lifecycle and VirusTotal remain in [research](docs/research/mesh-radio/README.md#remaining-tasks).

## 25 Dec 2026

- [x] **ADB Explorer**: prepared [ADB-Explorer](docs/packages/adb-explorer.md) 1.1.26120, verified native x64/ARM64 archives and official SHA-256; Windows lifecycle and VirusTotal checks remain in [research](docs/research/android-tools.md#remaining-tasks).

## 23 Dec 2026

- [x] **Launcher**: prepared 103 separate official firmware images, [Launcher-All](docs/packages/launcher-all.md) and [bmorcelli-Launcher](docs/packages/bmorcelli-launcher.md); all downloads matched published SHA-256 and size. Validation remains in [research](docs/research/mesh-radio/development.md#launcher-and-multi-boot).

- [x] **Firestorm Viewer**: prepared [stable Second Life build](docs/packages/firestorm-viewer.md) 7.2.5.81788, verified official installer extraction and SHA-256; OpenSim consent handling and Windows lifecycle remain in [research](docs/research/second-life-viewer.md#remaining-tasks).

- [x] **Second Life Viewer**: prepared [Default](docs/packages/second-life-viewer.md) and [RC](docs/packages/second-life-viewer-rc.md) portable packages, verified ZIP integrity and upstream digests; Windows lifecycle and VirusTotal checks remain in [research](docs/research/second-life-viewer.md#remaining-tasks).

## 22 Dec 2026

- [x] **esptool**: prepared [esptool](docs/packages/esptool.md) 5.7.0, verified official standalone x64 ZIP, four shims, usage shortcut, conflict checks and autoupdate; remaining checks are in [research](docs/research/microcontrollers.md#remaining-tasks).

- [x] **Unity Assets Explorer Test**: added [`Unity-Assets-Explorer-Test`](docs/packages/unity-assets-explorer-test.md) 1.5-20150902 from Internet Archive, with the verified download hash; remaining checks are in [research](docs/research/unity-assets-explorer.md).

## 18 Dec 2026

- [x] **Manifest notes cleanup**: audited 531 manifests, moved maintenance/verification status out of notes in 40 active manifests and deprecated MATLAB, preserving historical package records and concrete warnings. See [cleanup record](docs/research/manifest-notes.md).

- [x] **SQLite**: prepared [SQLite](docs/packages/sqlite.md) 3.55.0, official x64/ARM64 tools, verified ZIPs, PE architectures, upstream SHA3-256 and independent SHA-256, usage shortcut, conflict checks and autoupdate. Windows and VirusTotal validation remain in [research](docs/research/databases.md#remaining-tasks).

- [x] **MeshMonitor RC**: prepared [MeshMonitor-rc](docs/packages/meshmonitor-rc.md) 4.18.3-rc8, verified x64 installer and digest, RC-only asset-gated version checks and shared-channel safeguards. Windows and VirusTotal validation remain in research.

- [x] **MeshMonitor**: prepared 4.18.3 Windows x64 Desktop packaging, verified installer extraction and upstream digest, added safeguards and documentation. Windows lifecycle and VirusTotal remain in [research](docs/research/mesh-radio/README.md#remaining-tasks).

- [x] **CKAN dev packaging**: prepared CKAN-Dev and CKAN-NetFx-Dev 1.36.5.26274, official binaries, hashes, version checks, conflict checks and documentation. Windows lifecycle, VirusTotal and live autoupdate validation remain in research.

- [x] **scoop-search**: added [scoop-search](docs/packages/scoop-search.md) 2.1.0, official x64 EXE, verified release digest, usage shortcut, conflict checks and autoupdate. Windows lifecycle and VirusTotal analysis remain unverified.

## 15 Dec 2026

- [x] **MATLAB**: added as experimental [MATLAB-Experimental](docs/packages/matlab-experimental.md) R2026b via MPM (originally named MATLAB). Manual install, registration, product inventory, launch to licence check, silent uninstall and guarded accelerator cleanup observed; wrapper lifecycle remains untested. Separate experimental package name; see TODO.

- [x] **MATLAB-Package-Manager**: added as [MATLAB-Package-Manager](docs/packages/matlab-package-manager.md) 2026.10; official latest executable hash, signature, version and help verified on Windows; Scoop lifecycle validation remains in TODO.

- [x] **SteamCMD**: added as [SteamCMD](docs/packages/steamcmd.md) 1769731548; verified Valve metadata and archive evidence; runtime validation remains in TODO.

- [x] **Arduino-Lab-for-MicroPython**: added as [Arduino-Lab-for-MicroPython](docs/packages/arduino-lab-for-micropython.md) 0.31.1; verified archive evidence, runtime validation remains in TODO.

- [x] **Thonny**: added as [Thonny](docs/packages/thonny.md) 5.0.1; verified archive evidence, runtime validation remains in TODO.

- [x] **CircuitPython-Community-Bundle**: added as [CircuitPython-Community-Bundle](docs/packages/circuitpython-community-bundle.md) 20261213; verified archive evidence, runtime validation remains in TODO.

- [x] **CircuitPython-Library-Bundle**: added as [CircuitPython-Library-Bundle](docs/packages/circuitpython-library-bundle.md) 20261212; verified archive evidence, runtime validation remains in TODO.

- [x] **arduino-cli**: added as [arduino-cli](docs/packages/arduino-cli.md) 1.6.0; verified archive evidence, runtime validation remains in TODO.

- [x] **MeshApp-Unstable**: added as [`MeshApp-Unstable`](docs/packages/meshapp-unstable.md) 2.4.2-unstable.34; verified x64 MSI digest and lessmsi layout, bundled Java and managed-payload bypass. Runtime validation remains in TODO.

- [x] **MeshApp**: added as [`MeshApp`](docs/packages/meshapp.md) 2.4.1+build.25; verified x64 MSI digest and lessmsi layout, bundled Java and managed-payload bypass. Runtime validation remains in TODO.

- [x] **Arduino-IDE**: added as [`Arduino-IDE`](docs/packages/arduino-ide.md) 1.0, an alias of Arduino-IDE-2.

- [x] **Arduino-IDE-2**: added as [`Arduino-IDE-2`](docs/packages/arduino-ide-2.md) 2.3.11; validation remains in TODO.

- [x] **Arduino-IDE-1**: added as [`Arduino-IDE-1`](docs/packages/arduino-ide-1.md) 1.8.19; portable package, validation remains in TODO.

- [x] **Meshtastic-Network-Management-Client-Pre**: added as [`Meshtastic-Network-Management-Client-Pre`](docs/packages/meshtastic-network-management-client-pre.md) 0.4.0; verified x64 NSIS digest, extraction-only, unsigned installer. Windows and VirusTotal validation remain in TODO.

- [x] **Meshtastic-Network-Management-Client**: added as [`Meshtastic-Network-Management-Client`](docs/packages/meshtastic-network-management-client.md) 0.3.1; verified x64 NSIS digest, extraction-only, unsigned installer. Windows and VirusTotal validation remain in TODO.

## 14 Dec 2026

- [x] **SEGGER-J-Link**: added as [`SEGGER-J-Link`](docs/packages/segger-j-link.md) 10.12; signed local x64/ARM64 installer extraction, CLI/GUI and optional association. ARM64 and Scoop lifecycle validation remain in TODO.

- [x] **ST-LINK-USB-Driver**: added as [`ST-LINK-USB-Driver`](docs/packages/st-link-usb-driver.md) 2.0.2; pinned local archive, stage-only PnPUtil and hash-based ownership. Hardware and Scoop validation remain in TODO.

- [x] **Embedded-Drivers-All**: added as [`Embedded-Drivers-All`](docs/packages/embedded-drivers-all.md) 1.0; initial coverage, remaining validation in TODO.

- [x] **USB-Debug-Drivers-All**: added as [`USB-Debug-Drivers-All`](docs/packages/usb-debug-drivers-all.md) 1.0; initial coverage, remaining validation in TODO.

- [x] **USB-Serial-Drivers-All-With-FTDI**: added as [`USB-Serial-Drivers-All-With-FTDI`](docs/packages/usb-serial-drivers-all-with-ftdi.md) 1.0; initial coverage, remaining validation in TODO.

- [x] **Adafruit-Drivers-All**: added as [`Adafruit-Drivers-All`](docs/packages/adafruit-drivers-all.md) 1.0, explicit opt-in USB-serial bundle with genuine FTDI warning; debug and DFU remain optional. Windows runtime validation remains in TODO.

- [x] **DFRobot-Drivers-All**: added as [`DFRobot-Drivers-All`](docs/packages/dfrobot-drivers-all.md) 1.0, explicit opt-in USB-serial bundle with genuine FTDI warning; debug and DFU remain optional. Windows runtime validation remains in TODO.

- [x] **Arduino-Drivers-All**: added as [`Arduino-Drivers-All`](docs/packages/arduino-drivers-all.md) 1.0, explicit opt-in USB-serial bundle with genuine FTDI warning; debug and DFU remain optional. Windows runtime validation remains in TODO.

- [x] **FTDI-CDM-Driver**: added as [`FTDI-CDM-Driver`](docs/packages/ftdi-cdm-driver.md) 2.12.36.20, x86/x64/ARM64 ATAC archives with pinned hashes; explicit stage-only install and genuine-component warning. Source equivalence and runtime checks remain in TODO.

- [x] **Counter-Strike: Source**: added as [`Counter-Strike-Source`](docs/packages/counter-strike-source.md), Steam app 240; requires ownership. Windows validation and icon remain in TODO.

- [x] **WCH-CH343SER-Driver**: added as [`WCH-CH343SER-Driver`](docs/packages/wch-ch343ser-driver.md) 2.2.2026.05; verified vendor ZIP, x86/x64/ARM64. Runtime, trust and URL validation remain in TODO.

- [x] **Espressif-ESP-Prog-Driver**: added as [`Espressif-ESP-Prog-Driver`](docs/packages/espressif-esp-prog-driver.md) 1.0.0.0, official x64 archive verified; stage-only for generic FT2232 ID. Windows and VirusTotal validation remain in TODO.

- [x] **Espressif-ESP32-S2-Driver**: added as [`Espressif-ESP32-S2-Driver`](docs/packages/espressif-esp32-s2-driver.md) 1.0.0.0, official x64 archive verified; native ESP32-S2 DFU. Windows and VirusTotal validation remain in TODO.

- [x] **PixelFlasher**: added as [`PixelFlasher`](docs/packages/pixelflasher.md) 12.3.0.0, official x64 and ARM64 portable EXEs verified by the maintainer against upstream hashes; requires Platform Tools. Private CA, VirusTotal detections and unresolved licence disclosed; remaining validation in TODO.

- [x] **Meshtastic-CLI**: added as [`Meshtastic-CLI`](docs/packages/meshtastic-cli.md) 2.7.11, official PyPI wheel with SHA-256 verified against upstream by the maintainer; private uv-managed Python with CLI extra. Windows and VirusTotal validation remain in TODO.

## 13 Dec 2026

- [x] **SP Flash Tool**: added as [`SP-Flash-Tool-5`](docs/packages/sp-flash-tool-5.md) 5.2404, [`SP-Flash-Tool-6`](docs/packages/sp-flash-tool-6.md) 6.2404 and [alias](docs/packages/sp-flash-tool.md); supplied x86 ZIPs checked offline, unofficial mirror and unsigned main EXEs disclosed. Security provenance and Windows validation remain in TODO.
- [x] **TeamViewer-Host**: added as [`TeamViewer-Host`](docs/packages/teamviewer-host.md) 15.84.8, verified x86/x64/ARM64 MSI ZIPs; global only, separate ownership checks, no automatic account assignment. Windows validation remains in TODO.
- [x] **TeamViewer**: added as [`TeamViewer`](docs/packages/teamviewer.md) 15.84.8, official Full Client MSI for x86/x64/ARM64; global installation in Program Files, ownership checks and vendor MSI removal. Supplied archives match WinGet. Windows validation remains in TODO.

## 12 Dec 2026
- [x] **TeamViewer-QuickSupport**: added as [`TeamViewer-QuickSupport`](docs/packages/teamviewer-quicksupport.md) 15.84.8 for x86 and x64; supplied executables verified offline, no installer run by Scoop. Full Client, Host and licensed Portable remain TODO.

- [x] **UltraVNC-Repeater**: added as [`UltraVNC-Repeater`](docs/packages/ultravnc-repeater.md) 1.8.3.2, interactive only, data snapshot on update/uninstall instead of precreating settings2.txt. Windows validation remains in TODO.
- [x] **UltraVNC-Server**: added as [`UltraVNC-Server`](docs/packages/ultravnc-server.md) 1.8.3.2, global only, portable INI, disabled initial listeners, no automatic service registration/start or driver installation; Windows validation remains in TODO.
- [x] **UltraVNC-Viewer**: added as [`UltraVNC-Viewer`](docs/packages/ultravnc-viewer.md) 1.8.3.2 from the official x86/x64 ZIP, with a matching upstream SHA-256. Server, Repeater and Launcher remain separate TODO entries.
- [x] **TigerVNC-Viewer**: added as [`TigerVNC-Viewer`](docs/packages/tigervnc-viewer.md) 1.16.2 (standalone x64 and x86, SHA-256 verified from supplied files); the unmaintained Windows server remains a separate TODO entry.

- [x] **BabelMap**: added as [`BabelMap`](docs/packages/babelmap.md) 16.0.0.6.
- [x] **Reset-Windows-Update-Tool**: [wureset.com](https://wureset.com/) (Manuel Gil). To check: the official download, needs administrator rights.
  Added as [`Reset-Windows-Update-Tool-11`](docs/packages/reset-windows-update-tool-11.md) 11.1.0 (compiled, `Portable.zip`; upstream archived) and [`Reset-Windows-Update-Tool-10`](docs/packages/reset-windows-update-tool-10.md) 10.5.5 (the batch edition from wureset-tools/script-wureset), with the plain name as an alias of `-11`. Both need administrator rights at run time.

## 11 Dec 2026

- [x] **`Samsung-Magician` does not update** (reported 11 Dec 2026; stuck at 9.0.2.500). Cause found: Samsung renamed the file, `Samsung_Magician_installer_Official_9.1.0.230.exe` (lower-case *installer*, uploaded 10 Dec 2026 under `SW/202612/20261210160815011/`), and the `checkver` regex matches only `Installer`. Fix: make the regex case-insensitive and take the file name into the URL (`$matchName`) instead of rebuilding it in `autoupdate`; then check that the 9.1 installer still unpacks the same way.
  Fixed in `Samsung-Magician` 9.1.0.230: the `checkver` regex is case-insensitive and captures the whole file name (`Installer` or `Setup`, any suffix, optional `v`), and autoupdate uses it as found (`$matchFile`).

## 8 Dec 2026

- [x] **Ahwoo Neutrino**: the Ahwoo desktop client ([neutrino.ahwoo.com](https://neutrino.ahwoo.com/), by RocketWerkz; store and launcher for Kitten Space Agency and others), beta, 2026.12.41.1788 (6 Dec 2026). Signed `AhwooInstaller.exe` for win-x64 (57.9 MB) from `https://neutrino.ahwoo.com/download`; also Linux tar.gz. To check: licence, installer type (Velopack/Squirrel? unpackable?), its own updater (a self-updating client: Scoop only installs, `checkver` against the download redirect?), where it keeps settings and games (games stay on uninstall, says the page), name (`Ahwoo-Neutrino` or `Ahwoo`).
  Added as [`Ahwoo`](docs/packages/ahwoo.md) 2026.12.41.1788: Inno Setup 6.7, which nothing unpacks yet, so the official installer runs; the client updates itself.
- [x] **Vulkan SDK**: (LunarG, mixed open-source licences), 1.4.350.0. To check: the Qt installer framework installer, `VULKAN_SDK` and PATH variables, size; global.
  Added as [`Vulkan-SDK`](docs/packages/vulkan-sdk.md) 1.4.363.1: unpacked with `copy_only=1`, per user or global, layers registered under `ExplicitLayers`.

## 6 Dec 2026

- [x] **Ventoy**: multiboot USB: copy ISO, WIM, IMG and VHD files onto the stick and pick one at boot ([ventoy/Ventoy](https://github.com/ventoy/Ventoy), GPL-3.0). Windows zip in releases (`Ventoy2Disk.exe`, also VentoyPlugson for the plugin config); Extras has `ventoy`. To check: x64/x86/arm64 exes in the zip, admin rights (it writes to disks), where it keeps its language and log files (next to the exe: `persist`?), and the shortcuts (Ventoy2Disk, VentoyPlugson, VentoyVlnk).
  Added as [`Ventoy`](docs/packages/ventoy.md) 1.1.19, with the native x64/ARM64 builds copied next to `Ventoy2Disk.exe`.
- [x] **gsudo**: sudo for Windows ([gerardog/gsudo](https://github.com/gerardog/gsudo), MIT): elevates a command or the current shell in the same console, with an optional credentials cache. Portable zip in releases (x64, x86, arm64); Main has `gsudo`. To check: its `sudo` alias vs. Windows 11's own `sudo.exe` (shim only `gsudo`, or also `sudo`?), where `gsudo config` keeps its settings (registry?), and whether it replaces the `sudo` entry above.
  Added as [`gsudo`](docs/packages/gsudo.md) 2.6.1: the command is `gsudo` only, no `sudo` alias.
- [x] **sudo**: (`main/sudo`, psutils, 2020). Windows 11 24H2+ has its own `sudo`; gsudo is the maintained alternative: decide which to package, conflict with Windows' own `sudo.exe`.
  Replaced by [`gsudo`](docs/packages/gsudo.md): psutils' `sudo` is unmaintained since 2020, and Windows 11 24H2+ has its own `sudo.exe`. No package.
