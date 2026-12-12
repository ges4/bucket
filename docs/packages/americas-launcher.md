# Americas-Launcher

| | |
|---|---|
| Manifest | [`bucket/Americas-Launcher.json`](../../bucket/Americas-Launcher.json) |
| Upstream | [isaac-btw/AmericasLauncher](https://github.com/isaac-btw/AmericasLauncher) |
| Install | `scoop install gesu/Americas-Launcher` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Americas-Launcher) (`unigetui://package?manager=scoop&source=gesu&id=Americas-Launcher`) |

Uses the official Windows x64 self-contained .NET 8 release zip. No installer or separate .NET dependency. Supply your own legally obtained game files.

## Updates and data

The in-place updater would replace Scoop's versioned files. The package creates an empty `AmericasLauncher.csproj` marker beside the executable: upstream's [CanSelfUpdate](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/src/AmericasLauncher/Services/LauncherUpdateService.cs) disables installation of launcher updates when this marker exists. Manual and automatic launcher updates use this check in v3.0.6. Release notifications and runner updates remain available. Use `scoop update Americas-Launcher`. This is a source-tree detection workaround, not a dedicated package-manager switch; recheck it when the updater changes.

Settings, logs and backups stay in `%LOCALAPPDATA%\AmericasLauncher`. Runner directories may be in other LocalAppData folders or user-selected locations. No Scoop persist or migration is needed for launcher configuration; an existing standalone copy uses the same data. The shipped runner profile list is version-specific. Uninstall, including `-p`, does not remove external data or installed runners. Close other copies before installation, update and uninstall. Upstream ships a zip, not an installer with an uninstall registry key; arbitrary dormant copies cannot reliably be detected. No file associations are registered by this package.

Runner setup can use winget to install build tools and download/build software from separate projects. Scoop installs only the launcher; its hash and the review do not cover those downloads, dependencies or game files.

## Source and security

Autoupdate uses the GitHub release asset digest. The v3.0.6 archive was independently checked against the maintainer's downloaded file; its SHA-256, CRCs, file layout and x64 PE header matched expectations. The executable has no embedded Authenticode certificate table. VirusTotal reported 0/63 detections for the archive and 0/64 for the contained executable on 12 December 2026. Two medium Sigma rules were reviewed: native .NET library extraction and certificate-store writes attributed to `svchost.exe` and `sysmon.exe`, not directly to the launcher. See [the review](../research/americas-launcher/README.md) for limitations. No complete source audit, reproducible-build check or independent Windows execution test was performed.

Upstream's README declares GPL-3.0-only and LICENSE contains GPLv3; several C# files instead have GPL-2.0-only SPDX headers. The manifest follows the project-level declaration, not a resolution of the conflicting headers. Clarification from upstream is desirable.

[All packages](../../README.md#packages)
