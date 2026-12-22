# esptool

| | |
|---|---|
| Manifest | [`bucket/esptool.json`](../../bucket/esptool.json) |
| Upstream | [espressif/esptool](https://github.com/espressif/esptool) (GPL-2.0-or-later) |
| Install | `scoop install gesu/esptool` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=esptool) (`unigetui://package?manager=scoop&source=gesu&id=esptool`) |

Espressif's serial tool for flashing, provisioning and interacting with ESP8266 and ESP32-family SoCs. This package uses the official standalone Windows x64 release ZIP, not the Python module or [esptool-js](https://github.com/espressif/esptool-js). No Python installation is required. Upstream does not offer native Windows x86 or ARM64 binaries in this release.

## Commands and shortcut

- `esptool`: read, write and inspect flash and interact with a supported chip.
- `espefuse`: inspect and manage eFuses (programming eFuses can be irreversible).
- `espsecure`: firmware signing and encryption utilities.
- `esp_rfc2217_server`: serial-to-network RFC 2217 server, started only on request.

The *Scoop Apps* shortcut runs `esptool --help` and pauses. The installer does not open a serial port, flash a board, install drivers or start a server. Select the appropriate USB driver separately if required by the board. See [upstream documentation](https://docs.espressif.com/projects/esptool/).

## Settings and data

Optional `esptool.cfg` is read from the working directory, the user's configuration directory (`%LOCALAPPDATA%\esptool` on Windows), or the home directory; `ESPTOOL_CFGFILE` can override the file location. See [Configuration File](https://docs.espressif.com/projects/esptool/en/latest/esp32/esptool/configuration-file.html). No configuration file is created automatically, no environment variables are set, and no existing data is copied. Keep firmware, keys and output files outside the app directory. No persist entry or file associations are needed because the tools operate on explicit arguments rather than opening a document type.

## Conflicts and switching

`anderlli0053_DEV-tools/esptool` and `gesu/esptool` share a case-insensitive Scoop app name. Uninstall the other package first, then install this one. Unlike DEV-tools, this manifest uses named shims rather than adding the whole directory to PATH. Other Scoop packages owning any of the four shims block fresh installation. Copies on PATH outside Scoop only produce a warning; the first command on PATH wins. Independent Arduino and ESP-IDF toolchain copies are not removed.

## Version and verification

Stable [v5.7.0](https://github.com/espressif/esptool/releases/tag/v5.7.0): `esptool-v5.7.0-windows-amd64.zip`, 64,863,105 bytes. SHA-256 `c97911246149141eab535b3a6dd5367cd3c16ba17098bce27ac6af780708c9e9` was independently computed and matched the GitHub release asset digest; archive integrity and the four x64 PE executables were checked. The manifest passed the Scoop JSON schema; its PowerShell hook parsed and generated the CRLF usage launcher under PowerShell 7.7.1 on Linux. The hash index wrapper retained the expected esptool entry. Autoupdate follows the latest stable GitHub release and uses asset digests. No verified alternative mirror was found. Main and Extras have no `esptool.json`; the broader bucket search was unavailable, but DEV-tools 5.1.0 was inspected.

Windows runtime, Scoop install/update/uninstall and shortcut creation, full Scoop wrapper tests and direct TLS certificate inspection remain pending. HTTPS downloads succeeded using the execution environment’s trusted proxy CA. VirusTotal returned HTTP 429 (CAPTCHA required); no verdict was established. [VirusTotal archive lookup](https://www.virustotal.com/gui/file/c97911246149141eab535b3a6dd5367cd3c16ba17098bce27ac6af780708c9e9).

[All packages](../../README.md#packages)
