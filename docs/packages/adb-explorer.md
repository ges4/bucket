# ADB Explorer

| | |
|---|---|
| Manifest | [`bucket/ADB-Explorer.json`](../../bucket/ADB-Explorer.json) |
| Upstream | [Alex4SSB/ADB-Explorer](https://github.com/Alex4SSB/ADB-Explorer) (MIT) |
| Install | `scoop install gesu/ADB-Explorer` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ADB-Explorer) (`unigetui://package?manager=scoop&source=gesu&id=ADB-Explorer`) |

Graphical Android file explorer for Windows, using ADB over USB or Wi-Fi. This package extracts the official framework-dependent Windows archives (x64 and ARM64), not the x64 self-contained installer or Microsoft Store app.

## Requirements and launch

Requires the .NET Desktop Runtime 10.0 or compatible newer major version (the archive's runtime configuration permits major roll-forward). [DotNet-Desktop-10](dotnet-desktop-10.md) is global-only; it is suggested, not a dependency, and installation stops with a clear message if either required framework is missing. Install it from an elevated shell if needed:

```powershell
scoop install -g gesu/DotNet-Desktop-10
```

[Platform Tools](platform-tools.md) is a dependency; the appropriate USB driver may also be needed. The Scoop Apps shortcut uses the included launcher. ADB Explorer verifies the exact executable against its known hashes or Google's Authenticode certificate, so a Scoop ADB shim is not a suitable target. The launcher prepends the real Platform Tools directory to its own process PATH only; it does not change the system PATH, disable ADB verification, or modify existing settings. If a custom ADB path is saved in the app, it takes precedence; clear it or select the genuine adb.exe rather than the shim. The app is not started during installation.

## Data and migration

The unpackaged Windows build uses `%LOCALAPPDATA%\AdbExplorer` (including settings.json); some settings use Windows Credential Vault. No files are moved or copied into Scoop persist, and uninstall, even with `-p`, leaves data untouched. Close the application before installation, updating or uninstalling. A registered standalone or Store copy blocks fresh installation; Store-private data may require backup/export before switching. An unregistered standalone archive cannot reliably be detected when not running. No Windows file associations are registered by this package.

Scoop treats `lemon/adb-explorer` and `gesu/ADB-Explorer` as one case-insensitive app name. Close the program, back up its settings, then switch without the purge flag:

```powershell
scoop uninstall adb-explorer
scoop install gesu/ADB-Explorer
```

Existing unpackaged settings stay in place. Use Scoop for package updates, not ADB Explorer's automatic update mode.

## Verification

Stable [v1.1.26120](https://github.com/Alex4SSB/ADB-Explorer/releases/tag/v1.1.26120): both archives downloaded through HTTPS and independently SHA-256 checked against the GitHub release asset digests. Both archives were fully decoded; the payload contains one framework-named directory and the expected PE machine types (x64 0x8664, ARM64 0xaa64). Both runtime configuration files require Microsoft.NETCore.App and Microsoft.WindowsDesktop.App 10.0.0, with major roll-forward. No adb.exe or bundled .NET host was found. Autoupdate follows GitHub stable releases and asset digests.

| Architecture | Bytes | SHA-256 |
|---|---:|---|
| x64 | 15,090,858 | [`9d16cde8f14d5f7454d1b101b8fe67d0a59c10d79b19c38643b3f90e709a1bf9`](https://www.virustotal.com/gui/file/9d16cde8f14d5f7454d1b101b8fe67d0a59c10d79b19c38643b3f90e709a1bf9) |
| ARM64 | 14,538,733 | [`a8202004f49172dd3cea2ab1837ce8f44cfa1b72b04e8680428acf7ba4499031`](https://www.virustotal.com/gui/file/a8202004f49172dd3cea2ab1837ce8f44cfa1b72b04e8680428acf7ba4499031) |

Both VirusTotal lookups returned HTTP 403, so no verdict was established. The manifest passed the current Scoop JSON schema; its PowerShell hooks and launcher parsed in PowerShell 7.7.1 on Linux and a mocked install and launch passed. The version and generated asset URLs/hashes were compared with the current release metadata. Windows clean install, launch, ADB signature validation, update and uninstall, and Scoop wrapper and forced-autoupdate tests remain pending. HTTPS worked using the environment's trusted proxy CA; direct certificate-chain validation was not performed. No independently verified mirror was identified. Scoop.sh search and GitHub code search identified Lemon as a matching bucket; no other exact match was observed.

[Lemon](https://github.com/hoilc/scoop-lemon/blob/HEAD/bucket/adb-explorer.json) has the same version and archives but uses a direct EXE shortcut, does not declare either dependency, and deletes shared data on purge. See [compared](../compared.md).

[All packages](../../README.md#packages)
