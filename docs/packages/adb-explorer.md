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

Stable [v1.2.27010](https://github.com/Alex4SSB/ADB-Explorer/releases/tag/v1.2.27010): both archives downloaded through HTTPS and independently SHA-256 checked against the GitHub release asset digests. Both archives were fully decoded; the payload contains one framework-named directory and the expected PE machine types (x64 0x8664, ARM64 0xaa64). Both runtime configuration files require Microsoft.NETCore.App and Microsoft.WindowsDesktop.App 10.0.0, with major roll-forward. No adb.exe or bundled .NET host was found. Autoupdate targets the Windows archives and uses GitHub release asset digests. The signed SHA256SUMS file for this release covers only Linux builds.

| Architecture | Bytes | SHA-256 |
|---|---:|---|
| x64 | 16,222,674 | [`a57d70c88e3218c39097e8d77c58f1fa5cb46063dd1eccdbb3aa9a53b0085758`](https://www.virustotal.com/gui/file/a57d70c88e3218c39097e8d77c58f1fa5cb46063dd1eccdbb3aa9a53b0085758) |
| ARM64 | 15,630,226 | [`bbc3a3e5b4eac5978b5547e39a68fd35b84a14aedcc17a67118a4191f3a78d2b`](https://www.virustotal.com/gui/file/bbc3a3e5b4eac5978b5547e39a68fd35b84a14aedcc17a67118a4191f3a78d2b) |

Both VirusTotal lookups returned HTTP 403. No verdict was established. The manifest passed Scoop schema validation. Windows installation, launch, update and removal remain untested for this release.

[Lemon](https://github.com/hoilc/scoop-lemon/blob/HEAD/bucket/adb-explorer.json) at 1.1.26120 uses a direct EXE shortcut, does not declare either dependency, and deletes shared data on purge. See [compared](../compared.md).

[All packages](../../README.md#packages)
