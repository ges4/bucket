# Codecraft Lite

| | |
|---|---|
| Manifest | [`bucket/Codecraft-Lite.json`](../../bucket/Codecraft-Lite.json) |
| Upstream | [Seeed-Studio/CodeCraft](https://github.com/Seeed-Studio/CodeCraft) (Apache-2.0) |
| Install | `scoop install gesu/Codecraft-Lite` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Codecraft-Lite) (`unigetui://package?manager=scoop&source=gesu&id=Codecraft-Lite`) |

Codecraft Lite is the Scratch 3-based desktop editor from Seeed Studio and TinkerGen for programming educational microcontrollers, including Arduino, Grove Zero and micro:bit. This package follows the Lite releases on GitHub, not the separate Codecraft 2.0 website distribution or the newer AI product.

**Portable, x64, per-user only.** Scoop extracts the unsigned NSIS setup and its nested `$PLUGINSDIR\app-64.7z` archive; it does not execute the installer. The executable name is inferred from the tagged [electron-builder configuration](https://github.com/Seeed-Studio/CodeCraft/blob/v1.1.0/main/app/package.json) and is checked at extraction time. No USB driver is installed; choose the appropriate driver for your board, for example [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) or [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md). The compiler may write into the app resources, so do not install globally.

**Your data.** [The tagged source](https://github.com/Seeed-Studio/CodeCraft/blob/v1.1.0/main/src/common/utils.js) uses `%USERPROFILE%\CodecraftPC` for `libraries`, `pkgs`, `imgCache` and `config`. Electron settings are expected in `%APPDATA%\Codecraft-Lite`; the exact Electron user-data directory has not been verified on Windows. These external folders are not Scoop persist and are not removed by Scoop. Save projects outside the app directory. The compiler's `buildTemp` directory is temporary and is not persisted. The package does not migrate standalone data and stops if a matching standalone uninstall entry is found. Back up your data before removing the old copy. Update and uninstall stop while the editor is running.

**File associations.** The [project-save module](https://github.com/Seeed-Studio/CodeCraft/blob/v1.1.0/main/src/modules/projectSave-module.js) supports `.cdc` and `.sb3`. Command-line opening and upstream association registration are not verified; open projects in the editor rather than registering untested shell commands.

**Updates.** `checkver` follows GitHub releases. Do not use the [built-in updater](https://github.com/Seeed-Studio/CodeCraft/blob/v1.1.0/main/src/modules/upgarde-module.js), which can run an external installer. Use `scoop update Codecraft-Lite`. It has not been disabled in this package. The latest GitHub release found is 1.1.0, dated 2024-01-15; the source specifies Electron 22, an unsupported branch. Avoid opening untrusted projects.

**Verification.** GitHub's [release metadata](https://github.com/Seeed-Studio/CodeCraft/releases/tag/v1.1.0) reports 367,721,555 bytes for the Windows setup. The maintainer's local download matches that size; 7-Zip identifies NSIS-3 Unicode and lists `app-64.7z`. SHA-256: `d03a441419def3aec5130d2a928d62d1679d9a95e4ff0c42d2177bc5c7580697`. GitHub reports no asset digest. Authenticode: `NotSigned`. [VirusTotal](https://www.virustotal.com/gui/file/d03a441419def3aec5130d2a928d62d1679d9a95e4ff0c42d2177bc5c7580697): report unavailable during research, not a clean verdict. Nested extraction, startup, hardware uploads, file associations and Windows lifecycle testing remain to be verified. No byte-identical mirror or Main/Extras counterpart was found.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/Codecraft-Lite.json` (version `1.1.0`):

> This release is from January 2024 and uses Electron 22, an unsupported branch. VirusTotal status is unverified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
