# Claude-Code-Usage-Monitor

| | |
|---|---|
| Manifest | [`bucket/Claude-Code-Usage-Monitor.json`](../../bucket/Claude-Code-Usage-Monitor.json) |
| Upstream | [CodeZeno/Claude-Code-Usage-Monitor](https://github.com/CodeZeno/Claude-Code-Usage-Monitor) (MIT) |
| Install | `scoop install gesu/Claude-Code-Usage-Monitor` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Claude-Code-Usage-Monitor) (`unigetui://package?manager=scoop&source=gesu&id=Claude-Code-Usage-Monitor`) |

A native Windows taskbar widget for AI coding service usage limits and reset times. Supports Claude Code, Codex, Google Antigravity, OpenCode Go, Cursor, Grok Build, GitHub Copilot and Mistral Vibe. At least one supported provider must be installed and signed in; none is a mandatory package dependency.

## Distribution and security

The package downloads the official portable x64 executable from GitHub Releases. Windows 10/11 x64 is supported; Windows 11 on Arm may run the x64 build through emulation, but upstream does not publish a native ARM64 build. No separate Visual C++ runtime is required (statically linked). The 2.27.1 file (7,979,520 bytes) was downloaded and checked on Windows: MZ header, SHA-256 matching GitHub's release asset digest, Authenticode status NotSigned. The hash is an integrity check, not a publisher signature. [VirusTotal report](https://www.virustotal.com/gui/file/6a5881ba943d23a2c77fa43eae037eb74853c0f8fc3d08311886eb9a60a4b48c) could not be retrieved during preparation; no clean verdict is claimed.

The program reads local credentials for enabled providers. Upstream says it sends usage requests directly to provider services and collects no telemetry; this is not an independent security audit. Enable only trusted providers and redact diagnostics before sharing.

## Commands and shortcuts

- `claude-code-usage-monitor`: start the widget.
- `claude-code-usage-monitor --dashboard`: settings dashboard.
- `claude-code-usage-monitor --diagnose`: diagnostics, written to `%TEMP%\claude-code-usage-monitor.log`.

Scoop Apps gets shortcuts for the widget and dashboard. No file associations are registered by this package.

## Updates and startup

Use `scoop update Claude-Code-Usage-Monitor`. The [upstream updater](https://github.com/CodeZeno/Claude-Code-Usage-Monitor/blob/v2.27.1/docs/updater.md) has a Chocolatey-specific marker but no Scoop channel in this version. The package does not impersonate Chocolatey. Background checks report availability; do not approve updates inside the program, since they can replace the managed executable. Scoop tracks the latest stable release and reads its asset digest from GitHub.

Close the widget and dashboard before an update or uninstall. The upstream startup setting registers the running executable path in the current user's Run registry key. Disable it in the app before updating or uninstalling; after upgrading, re-enable if needed. The package does not change startup entries belonging to other installations.

## Settings and conflicts

Settings and themes are stored outside Scoop in `%APPDATA%\ClaudeCodeUsageMonitor`. They survive updates and uninstall, including purge. An existing standalone copy uses the same folder; no data is copied or deleted. Provider credentials remain in their original locations.

Remove other installed copies (WinGet, Chocolatey or portable copies on PATH) before installing; the fresh-install checks look for matching uninstall entries, other commands on PATH and running instances. An arbitrary dormant portable copy not on PATH cannot reliably be detected. Do not run two copies simultaneously.

No counterpart was found in Scoop Main or Extras or by the exact GitHub manifest filename search. The complete scoop.sh index could not be checked. No independent binary mirror was verified.

[All packages](../../README.md#packages)
