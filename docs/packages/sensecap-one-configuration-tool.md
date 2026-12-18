# SenseCAP One Configuration Tool

| | |
|---|---|
| Manifest | [`bucket/SenseCAP-One-Configuration-Tool.json`](../../bucket/SenseCAP-One-Configuration-Tool.json) |
| Upstream | [Seeed-Solution/SenseCAP-One-Configuration-Tool](https://github.com/Seeed-Solution/SenseCAP-One-Configuration-Tool) (MIT) |
| Install | `scoop install gesu/SenseCAP-One-Configuration-Tool` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SenseCAP-One-Configuration-Tool) (`unigetui://package?manager=scoop&source=gesu&id=SenseCAP-One-Configuration-Tool`) |

Configuration and firmware update utility for SenseCAP One weather sensors.

**Portable (x64 and x86).** Scoop extracts the official [portable wrapper](https://github.com/Seeed-Solution/SenseCAP-One-Configuration-Tool/releases/download/v1.4.0/SenseCAP-One-Configuration-Tool-1.4.0.exe) and the architecture-specific nested archive in `$PLUGINSDIR`, without executing NSIS. The application executable is `SenseCAP One Configuration Tool.exe`. No USB drivers or services are installed. A matching standalone uninstall entry blocks installation; back up settings before removing the old copy. The running-process check prevents updating or uninstalling while the tool is in use.

**Your data.** The tagged source uses electron-store. Settings are expected under `%APPDATA%\SenseCAP One Configuration Tool`, but the exact path is not verified. These folders are outside Scoop persist and are not removed by Scoop. Keep exported settings and firmware outside the application directory. No shell file associations are registered; open files from the application (JSON and BIN are generic formats).

**Application updates.** The [tagged source](https://github.com/Seeed-Solution/SenseCAP-One-Configuration-Tool/blob/v1.4.0/src/background.js) schedules `checkForUpdatesAndNotify()` after ten seconds. The [build configuration](https://github.com/Seeed-Solution/SenseCAP-One-Configuration-Tool/blob/v1.4.0/vue.config.js) disables update code-signature verification. The local `app-update.yml` names the upstream GitHub repository and has no `publisherName`. The bucket uses [`Disable-SenseCAPUpdater.ps1`](../../scripts/common/Disable-SenseCAPUpdater.ps1) to replace the specific scheduled call (`ae.checkForUpdatesAndNotify()`) with `void 0` padded to its original length. It does not patch the EXE, change trusted certificates or intentionally change firmware-update code. The original and patched background.js hashes are `42aa2052877e4d7678295707bdc4d609e96f45ae4993d23a877cbafdd8a0d72e` and `26e594f38c07a4f779b104cd6e01212340a3b41f025cb7c4ae290a787d2e62df`. The single-block file integrity metadata is recomputed and verified.

Both original and final ASAR hashes are pinned. The install stops if the archive is unrecognized or the patch does not reproduce the expected hash. `checkver` and `autoupdate` are intentionally omitted: every new release must be reviewed and its patch profile updated together with the manifest, rather than automatically distributing an incompatible build. The source specifies Electron 11, an unsupported branch. The patch addresses the scheduled application updater, not all vulnerabilities in Electron or the application.

| SHA-256 | Value |
|---|---|
| Download (109,633,144 bytes) | `f7b4e4528be57efd7c4ecdbfac1769d8085ff4c79ee8f94217efff1b6012f6a9` |
| Original `app.asar` | `9c9605db82e102e16d32a7f0a9e246ed6294dfde560ac42772d90308b03785c7` |
| Patched `app.asar` | `7ef5dd897378b60ca325e1f8463d5732cb2401597480ea73937735bc48b5862e` |
| x86 EXE | [`048733d3154c5089890f0eb93e97a92b8598ea3470b9fd71c6f40d3abc01af87`](https://www.virustotal.com/gui/file/048733d3154c5089890f0eb93e97a92b8598ea3470b9fd71c6f40d3abc01af87) |
| x64 EXE | [`1dc54581885d807a1d82682dc3d0db8ef44b1641104aafa6968a7eb0d9ee936c`](https://www.virustotal.com/gui/file/1dc54581885d807a1d82682dc3d0db8ef44b1641104aafa6968a7eb0d9ee936c) |

**Signature and test status.** The maintainer verified the outer wrapper and inner EXE hashes and archive structure. Windows Authenticode reports `UnknownError` (`A certificate chain could not be built to a trusted root authority`) for both, with Apple Developer ID Application: Seeed Technology Inc. (7CTJQZ6G85), thumbprint `01196F53CEFF0553EAD58B31030E4BEF9AC13F20`. This is not a trusted Windows signature; do not install the certificate as a workaround. It is not by itself evidence of malware. [VirusTotal download report](https://www.virustotal.com/gui/file/f7b4e4528be57efd7c4ecdbfac1769d8085ff4c79ee8f94217efff1b6012f6a9): detection result unverified. The maintainer reproduced the patched ASAR hashes with PowerShell 7.7.1 and Windows PowerShell 5.1 using test-copy mode, and marked a runtime checklist complete; per-architecture runtime logs, network traces and actual firmware flashing were not supplied. In-place application of the patch by the Scoop hook and the Scoop install/update/uninstall lifecycle remain untested. All-bucket search and byte-identical mirrors could not be confirmed; Main/Extras searches did not locate a counterpart. No icon has been submitted to UniGetUI.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/SenseCAP-One-Configuration-Tool.json` (version `1.4.0`):

> The scheduled application updater is disabled using a hash-pinned ASAR patch. Electron 11 is unsupported. VirusTotal status is unverified.
>
> Electron settings are expected under %APPDATA%\SenseCAP One Configuration Tool; the exact folder is not verified. AppData is outside Scoop persist.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
