# PixelFlasher

| | |
|---|---|
| Manifest | [`bucket/PixelFlasher.json`](../../bucket/PixelFlasher.json) |
| Upstream | [badabing2005/PixelFlasher](https://github.com/badabing2005/PixelFlasher) |
| Install | `scoop install gesu/PixelFlasher` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=PixelFlasher) (`unigetui://package?manager=scoop&source=gesu&id=PixelFlasher`) |

GUI for flashing and managing Google Pixel phones, factory images, full OTA updates and boot images. The *PixelFlasher* shortcut in Scoop Apps starts the standalone executable. Native x64 and ARM64 builds are downloaded from the same [release](https://github.com/badabing2005/PixelFlasher/releases/tag/v12.3.0.0); no installer or embedded Python application is run during installation. There is no x86 build in this release. The executable is kept under its upstream name.

## Platform Tools and USB

The manifest depends on [`platform-tools`](platform-tools.md) and suggests [`Google-USB-Driver`](google-usb-driver.md). In PixelFlasher, select the folder containing `adb.exe` and `fastboot.exe`; `scoop prefix platform-tools` prints the installed directory. Platform Tools is a separate package (its own Windows architecture support applies). Existing SDK selections are not overwritten. Use a matching USB driver, back up the device and verify the image and device model before flashing. Unlocking the bootloader can erase userdata, and incorrect flashing can brick a device.

## Configuration and updates

The [source](https://github.com/badabing2005/PixelFlasher/blob/v12.3.0.0/runtime.py) uses platformdirs with roaming data enabled. By default `%APPDATA%\PixelFlasher` holds `PixelFlasher.json`, the database and working data (logs, factory images, extracted boot images and temporary files). A custom configuration file can be selected with `--config` and the `pf_home` setting can move working data; the existing configuration and database are not modified by Scoop. No files need to be persisted beside the EXE. Updates and uninstall leave these user directories intact, including `scoop uninstall -p`. A standalone copy shares the default data directory; close it before opening the Scoop copy. No installer registration or service needs to be taken over, and no known mandatory file association is registered: the CLI accepts a configuration path rather than an arbitrary firmware file.

[About.py](https://github.com/badabing2005/PixelFlasher/blob/v12.3.0.0/About.py) offers *Download Update & Restart*, and [self_update.py](https://github.com/badabing2005/PixelFlasher/blob/v12.3.0.0/self_update.py) can replace the executable behind Scoop's back. Use `scoop update PixelFlasher` instead; the manifest does not rewrite existing user settings to disable the check. `checkver` follows stable GitHub releases and autoupdate reads the published `.exe.sha256` files. Close the app before an update or uninstall.

## Release verification (14 December 2026)

| Build | Bytes | PE machine | SHA-256 |
|---|---:|---|---|
| x64 | 60637328 | 0x8664 | `626ee3f1d71e85ddacd1ef027d4b888a95b12b94390e6b3bb24682d00d4752e5` |
| ARM64 | 59305216 | 0xAA64 | `dfd01393b7058683089821ae515efefb4fab828a4e86448b42787e5e00743fa2` |

The maintainer downloaded both files from GitHub and checked MZ headers, lengths, PE machine values and SHA-256 against the GitHub API and the upstream checksum files. Both match. This establishes download integrity, not reproducible build provenance or safety.

Both EXEs report Authenticode `UnknownError`: *A certificate chain could not be built to a trusted root authority.* The embedded signer is CN=PixelFlasher, issued by CN=Badabing2005, thumbprint `5D5B3118A7CF13932E1B0B3645CBD5F76DB2B225`, valid 8 Dec 2025 to 22 Apr 2027, with a DigiCert timestamp responder certificate. Upstream documents its private CA in [v7.1.1.0](https://github.com/badabing2005/PixelFlasher/releases/tag/v7.1.1.0); the published leaf certificate at this tag expired in 2025 and is not the newer embedded one. The timestamp trust was not independently validated. Scoop does not install any CA or change trust settings.

| Build | VirusTotal snapshot | Detection |
|---|---|---|
| [x64](https://www.virustotal.com/gui/file/626ee3f1d71e85ddacd1ef027d4b888a95b12b94390e6b3bb24682d00d4752e5) | 1/67 | SecureAge: Malicious |
| [ARM64](https://www.virustotal.com/gui/file/dfd01393b7058683089821ae515efefb4fab828a4e86448b42787e5e00743fa2) | 1/67 | Zillya: Trojan.Pytr.Script.344 |

The initial [vt-get run](https://github.com/ges4/bucket/actions/runs/49294504688) returned NO_REPORT, then after the public files were submitted the [refresh](https://github.com/ges4/bucket/actions/runs/49297199188) returned DETECTED for both. The maintainer's saved VirusTotal pages show different single-engine detections and no IDS/Sigma detections or observed network communications in the saved summaries, but sandbox analysis was incomplete. x64 extracted Python modules to Temp/_MEI and one sandbox reported a missing `api-ms-win-core-path-l1-1-0.dll`. ARM64 showed low/informational MITRE indicators. Upstream uses PyInstaller and enables UPX in its build specification; these findings are compatible with false positives, not proof of them. The original snapshots are not published because they may contain account information. No exclusions or certificate imports are recommended. Further isolated execution, vendor review and reproducible-build comparison remain pending.

## Licence

The tagged [LICENSE](https://github.com/badabing2005/PixelFlasher/blob/v12.3.0.0/LICENSE) contains GPL-3.0; [Python source headers](https://github.com/badabing2005/PixelFlasher/blob/v12.3.0.0/PixelFlasher.py) identify AGPL-3.0-or-later. Until upstream clarifies the discrepancy the manifest uses Unknown instead of an unsupported definitive SPDX declaration. The bucket links to upstream binaries rather than redistributing them.

## Other buckets and mirrors

[Extras](https://github.com/ScoopInstaller/Extras/blob/master/bucket/pixelflasher.json) has the same x64 executable and checksum, suggests main/adb and lacks native ARM64 support at the time checked. This package requires gesu/platform-tools, suggests Google's driver and documents the security and licence findings. Extras declares GPL-3.0-or-later; this package leaves the licence unresolved. Scoop treats both names as one app: uninstall the existing one before switching; user data remains in AppData. Main has no counterpart. A complete all-bucket search could not be verified. SourceForge's automatic mirror was found, but the inspected listing did not include this release; no mirror was added without a matching hash.

Windows install, launch, upgrade/uninstall, wrapper checks, TLS validation and the forced autoupdate test remain pending; the user verified the actual downloads on Windows. The sandbox could not download binaries independently.

[All packages](../../README.md#packages)
