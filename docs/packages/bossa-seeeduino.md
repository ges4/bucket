# BOSSA-Seeeduino

| | |
|---|---|
| Manifest | [`bucket/BOSSA-Seeeduino.json`](../../bucket/BOSSA-Seeeduino.json) |
| Upstream | [Seeed-Studio/BOSSA](https://github.com/Seeed-Studio/BOSSA) (BSD-3-Clause) |
| Install | `scoop install gesu/BOSSA-Seeeduino` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=BOSSA-Seeeduino) (`unigetui://package?manager=scoop&source=gesu&id=BOSSA-Seeeduino`) |

Seeed's fork of BOSSA (Basic Open Source SAM-BA Application) programs Atmel/Microchip SAM microcontrollers. The package ships the upstream command-line `bossac.exe`, not the original BOSSA GUI. Use the board manufacturer's instructions to select the correct firmware and options.

**Portable.** Scoop extracts the TAR.BZ2 archive's `bossac-windows` directory. The archive contains `bossac.exe` and `package.json`. The official board index lists the Windows build as i686-mingw32; the executable's PE architecture and ARM64 compatibility have not been independently checked. No USB driver or service is installed. The Start menu shortcut shows `bossac --help` and pauses without flashing a device.

**Conflicts and data.** Another Scoop package owning `bossac` blocks a fresh installation; a non-Scoop copy on PATH only generates a warning. Arduino board packages may contain their own copies; this package does not replace them. Keep firmware and any other user files outside the Scoop app directory. No persisted files or file associations are known to be required; no standalone data is migrated.

**Updates.** `checkver` follows the latest GitHub release with a `-seeeduino` tag. The hash is extracted from the [official board index](https://raw.githubusercontent.com/Seeed-Studio/Seeed_Platform/master/package_legacy_seeeduino_boards_index.json) when the archive is listed there. The latest release found is 1.9.1-seeeduino (12 October 2019); upstream may no longer maintain this fork.

**Verification.** The maintainer downloaded the [official Windows archive](https://github.com/Seeed-Studio/BOSSA/releases/download/1.9.1-seeeduino/bossac-1.9.1-seeeduino-windows.tar.bz2) and verified its size (493,021 bytes), SHA-256 (`3dba3c4128e95f27a469c39b79e93652b26df7a40f0a8d27b399b30f373ad5a1`, matching the board index), and archive contents with `tar -tf`. [VirusTotal](https://www.virustotal.com/gui/file/3dba3c4128e95f27a469c39b79e93652b26df7a40f0a8d27b399b30f373ad5a1) could not be retrieved during research; this is not a clean verdict. The sandbox could not resolve github.com; Windows install, update, uninstall, command execution and hardware flashing have not been tested. Main/Extras searches did not find a counterpart; all-bucket search and byte-identical mirrors remain unconfirmed.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/BOSSA-Seeeduino.json` (version `1.9.1-seeeduino`):

> The upstream Windows archive is listed as i686-mingw32; the executable architecture and Windows ARM64 compatibility are not verified.
>
> The upstream release dates from October 2019. VirusTotal status is unverified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
