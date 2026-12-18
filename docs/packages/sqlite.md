# SQLite

| | |
|---|---|
| Manifest | [`bucket/SQLite.json`](../../bucket/SQLite.json) |
| Upstream | [SQLite](https://www.sqlite.org/) ([public domain](https://www.sqlite.org/copyright.html)) |
| Install | `scoop install gesu/SQLite` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SQLite) (`unigetui://package?manager=scoop&source=gesu&id=SQLite`) |

Official portable Windows tools: `sqlite3`, `sqldiff` and `sqlite3_rsync`. Native x64 and ARM64 archives are available; upstream provides no current x86 tools archive. DLL-only downloads are not the command-line tools and are not included. No installer, services or administrator rights are needed. The Scoop Apps shortcut displays usage and waits for a key.

```powershell
sqlite3 "$env:USERPROFILE\Documents\example.db"
```

## Data and migration

Databases are stored at the paths supplied on the command line; relative paths use the working directory. Keep databases outside the Scoop application directory, which update, cleanup or uninstall can delete. This package has no `persist`: it does not create, discover or move databases. The shell reads `%USERPROFILE%\.sqliterc` if present; this configuration remains outside Scoop and survives uninstall. Existing databases and configuration are not copied from another installation.

No file associations or URL protocols are registered. SQLite accepts arbitrary database filenames and also reads SQL scripts through shell commands; this CLI package does not claim generic `.db`, `.sqlite` or `.sql` associations.

`main/sqlite` and `gesu/SQLite` are the same app name to Scoop. Uninstall the former before installing the latter. A different Scoop package owning any of the three tool shims blocks a fresh installation; a standalone copy on PATH produces a warning. Portable copies can coexist, with PATH order deciding which command runs. No standalone installation is adopted or removed.

Compared with Main (18 Dec 2026), this package uses the same archives, architectures, commands and version detection, and adds a usage shortcut, command conflict checks and data guidance. Main has no additional bundled tool. The all-bucket search page required JavaScript; Main and Extras were checked directly, with no `sqlite.json` in Extras. No alternative binary mirror has been verified.

## Verification

On 18 Dec 2026 both archives downloaded successfully with the environment's trusted proxy CA. ZIP CRC checks passed, and all three executables had the expected PE machine type (x64 `0x8664`, ARM64 `0xaa64`). Sizes and SHA3-256 matched the official download page; independently computed SHA-256 matched Main and is recorded in `SHA256SUMS`. The download-page version regex and both generated autoupdate URLs were checked. Upstream publishes SHA3-256, not SHA-256, so Scoop computes future download hashes rather than using the upstream SHA3 value as SHA-256.

| Architecture | Bytes | SHA-256 |
|---|---:|---|
| ARM64 | 3688654 | `dc60af97fc2ce758519a5a41fae033078e32270dba915da2f01454d3b5cada83` |
| x64 | 4676892 | `dc37d68b0009281e489531dbd76b078161e5d002a08056ec4f79e6e31542ebfe` |

Windows installation, update, uninstall, shortcuts, unattended behavior and conflict checks remain unverified. Scoop/Pester, PowerShell lint and direct upstream certificate validation were not available in this Linux environment; HTTPS was validated through the environment's TLS proxy, not against the origin certificate. VirusTotal results remain unknown; no file was submitted. See [remaining validation](../research/databases.md#remaining-tasks).

[All packages](../../README.md#databases)
