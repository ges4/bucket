# Databases

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### SQLite

- [x] Prepare [SQLite](../packages/sqlite.md) 3.55.0 using official x64 and ARM64 tools; verify archives, architectures, upstream SHA3-256, SHA-256 and version URL generation.
- [ ] Verify unattended Windows install, update and uninstall, shortcut, shim conflicts and preservation of databases outside the application folder. Run Scoop schema/style, URL/hash/version/autoupdate checks, PowerShell lint and origin TLS checks.
- [ ] Retrieve existing VirusTotal reports for both archive hashes recorded in `SHA256SUMS`; unknown reports are not clean results.

### Databases

- [ ] **DB-Browser-for-SQLite**: [sqlitebrowser/sqlitebrowser](https://github.com/sqlitebrowser/sqlitebrowser) (MPL-2.0 / GPL-3.0), official portable zip. Category *Databases*.
