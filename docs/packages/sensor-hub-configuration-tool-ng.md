# Sensor Hub Configuration Tool NG

| | |
|---|---|
| Manifest | [`bucket/Sensor-Hub-Configuration-Tool-NG.json`](../../bucket/Sensor-Hub-Configuration-Tool-NG.json) |
| Upstream | [Seeed-Solution/SenseCAP-Sensor-Hub-Configuration-Tool-NG](https://github.com/Seeed-Solution/SenseCAP-Sensor-Hub-Configuration-Tool-NG) (MIT) |
| Install | `scoop install gesu/Sensor-Hub-Configuration-Tool-NG` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Sensor-Hub-Configuration-Tool-NG) (`unigetui://package?manager=scoop&source=gesu&id=Sensor-Hub-Configuration-Tool-NG`) |

Configuration utility for Seeed SenseCAP Sensor Hub data loggers.

**Portable (x64 and x86).** Scoop extracts the official [portable wrapper](https://github.com/Seeed-Solution/SenseCAP-Sensor-Hub-Configuration-Tool-NG/releases/download/v2.0.6/Sensor-Hub-Configuration-Tool-NG-2.0.6.exe) and the architecture-specific nested archive in `$PLUGINSDIR`, without executing NSIS. The application executable is `Sensor Hub Configuration Tool NG.exe`. No USB drivers or services are installed. A matching standalone uninstall entry blocks installation; back up settings before removing the old copy. The running-process check prevents updating or uninstalling while the tool is in use.

**Your data.** The tagged source uses electron-store. Settings are expected under `%APPDATA%\Sensor Hub Configuration Tool NG`, but the exact path is not verified. These folders are outside Scoop persist and are not removed by Scoop. Keep exported settings and firmware outside the application directory. No shell file associations are registered; open files from the application (JSON and BIN are generic formats).

**Application updates.** The [tagged source](https://github.com/Seeed-Solution/SenseCAP-Sensor-Hub-Configuration-Tool-NG/blob/v2.0.6/src/background.js) schedules `checkForUpdatesAndNotify()` after ten seconds. The [build configuration](https://github.com/Seeed-Solution/SenseCAP-Sensor-Hub-Configuration-Tool-NG/blob/v2.0.6/vue.config.js) disables update code-signature verification. The local `app-update.yml` names the upstream GitHub repository and has no `publisherName`. The bucket uses [`Disable-SenseCAPUpdater.ps1`](../../scripts/common/Disable-SenseCAPUpdater.ps1) to replace the specific scheduled call (`ue.checkForUpdatesAndNotify()`) with `void 0` padded to its original length. It does not patch the EXE, change trusted certificates or intentionally change firmware-update code. No ASAR integrity metadata is present.

Both original and final ASAR hashes are pinned. The install stops if the archive is unrecognized or the patch does not reproduce the expected hash. `checkver` and `autoupdate` are intentionally omitted: every new release must be reviewed and its patch profile updated together with the manifest, rather than automatically distributing an incompatible build. The source specifies Electron 10, an unsupported branch. The patch addresses the scheduled application updater, not all vulnerabilities in Electron or the application.

| SHA-256 | Value |
|---|---|
| Download (109,467,992 bytes) | `a93aa0bad950e18d03fdfc156df9efe303471bc75316e54b9dd2240532ffca4e` |
| Original `app.asar` | `6e34fb3994a828bfa452b263479d546cf8c39e7c2e1b816e82f53f53ba65739d` |
| Patched `app.asar` | `8ee38d040ea87976656a97f5ffd1ff059d83a5119eb7bfc33ca8553977078964` |
| x86 EXE | [`10a99e08019abd4c897b22791eac02fc0e2a9a8da1ddae15bd8a4c3193e76e22`](https://www.virustotal.com/gui/file/10a99e08019abd4c897b22791eac02fc0e2a9a8da1ddae15bd8a4c3193e76e22) |
| x64 EXE | [`c13ef3c3a696f2b445203b98774c263fdb818cfe9b69f4194505c9969a6f6fa7`](https://www.virustotal.com/gui/file/c13ef3c3a696f2b445203b98774c263fdb818cfe9b69f4194505c9969a6f6fa7) |

**Signature and test status.** The maintainer verified the outer wrapper and inner EXE hashes and archive structure. Windows Authenticode reports `UnknownError` (`A certificate chain could not be built to a trusted root authority`) for both, with Apple Developer ID Application: Seeed Technology Inc. (7CTJQZ6G85), thumbprint `01196F53CEFF0553EAD58B31030E4BEF9AC13F20`. This is not a trusted Windows signature; do not install the certificate as a workaround. It is not by itself evidence of malware. [VirusTotal download report](https://www.virustotal.com/gui/file/a93aa0bad950e18d03fdfc156df9efe303471bc75316e54b9dd2240532ffca4e): detection result unverified. The maintainer reproduced the patched ASAR hashes with PowerShell 7.7.1 and Windows PowerShell 5.1 using test-copy mode, and marked a runtime checklist complete; per-architecture runtime logs, network traces and actual firmware flashing were not supplied. In-place application of the patch by the Scoop hook and the Scoop install/update/uninstall lifecycle remain untested. All-bucket search and byte-identical mirrors could not be confirmed; Main/Extras searches did not locate a counterpart. No icon has been submitted to UniGetUI.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/Sensor-Hub-Configuration-Tool-NG.json` (version `2.0.6`):

> The scheduled application updater is disabled using a hash-pinned ASAR patch. Electron 10 is unsupported. VirusTotal status is unverified.
>
> Electron settings are expected under %APPDATA%\Sensor Hub Configuration Tool NG; the exact folder is not verified. AppData is outside Scoop persist.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
