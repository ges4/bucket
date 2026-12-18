# MeshMonitor

| | |
|---|---|
| Manifest | [`bucket/MeshMonitor.json`](../../bucket/MeshMonitor.json) |
| Upstream | [MeshMonitor](https://meshmonitor.org/) ([source](https://github.com/Yeraze/meshmonitor), BSD-3-Clause) |
| Install | `scoop install gesu/MeshMonitor` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MeshMonitor) (`unigetui://package?manager=scoop&source=gesu&id=MeshMonitor`) |

Windows x64 Desktop distribution: a Tauri tray application with the Node.js backend and Apprise notification sidecar bundled. Scoop extracts the NSIS installer without running it. No Docker, separate Node.js installation, Windows service, autostart entry or installer registration is created. Launch from Scoop Apps, then open the dashboard from the tray (default `http://localhost:8080`). First-run application setup and radio source configuration are runtime steps, not installation prompts. This package does not deploy the Docker or Linux server distributions.

## Release channels

`MeshMonitor` follows stable releases. [`MeshMonitor-rc`](meshmonitor-rc.md) follows official RC prereleases with a Windows x64 asset. Both share `%APPDATA%\MeshMonitor` and cannot coexist. Back up before switching. Quit from the tray, uninstall the current package (data stays), then install the other. An older RC may not understand a database already migrated by stable; use a compatible backup instead of assuming downgrade support. Shared installation checks live in `scripts/meshmonitor/Initialize-MeshMonitor.ps1`.

## Requirements and data

Microsoft Edge WebView2 Runtime must already be present on a prepared Windows system. The hook checks EdgeUpdate registrations and the bucket's machine-wide fixed-runtime policy. It stops clearly if neither is detected. For a missing runtime, use the [official Microsoft runtime](https://developer.microsoft.com/microsoft-edge/webview2/); alternatively, `gesu/WebView2-Runtime` installs globally and changes machine-wide policy for every WebView2 application. The manifest lists `gesu/WebView2-Runtime` in `suggest`, so Scoop does not install it automatically. If selected, install it from an elevated shell with `scoop install -g gesu/WebView2-Runtime`. That policy is not changed by MeshMonitor. Custom runtime overrides are not validated.

The tagged [configuration source](https://github.com/Yeraze/meshmonitor/blob/v4.18.3/desktop/src-tauri/src/config.rs) uses `%APPDATA%\MeshMonitor` for `config.json`, `meshmonitor.db`, logs and other backend data. It stays outside Scoop persist, survives update/uninstall, and is not deleted by `scoop uninstall -p`. Existing data is reused without migration by the package; back up before updating, as upstream may migrate the database. Registered upstream installations and known installed executable locations are rejected without an override. Uninstall the other copy while retaining its data before switching.

Quit through the tray before update/uninstall: the hooks reject a running desktop process and check shared data locks when the bucket helper is available. The upstream tray launcher manages its Node and Apprise children; orphan-child shutdown and locked database behavior still require Windows testing. No file associations or URL protocols are declared by the Tauri bundle. No desktop updater plugin is configured in the tagged source; update through Scoop.

The server defaults to listening on all interfaces when `BIND_ADDRESS` is unset. The package retains upstream behavior; review dashboard authentication and network access before exposing it beyond localhost.

## Verification

18 December 2026: downloaded the official 87,875,890-byte installer, confirmed its MZ/NSIS structure, computed SHA-256 `db5b1619c0b9515ba3767f8a58929959bacfc730604ba46ddaf5ea042450936b` and matched GitHub's asset digest. 7-Zip extracted 34,739 files; the x64 launcher, Node.js, Apprise and backend resources were present. Release source was inspected at tag `v4.18.3` (`5bccfcb`). Checkver requires a stable release with the Windows asset; autoupdate obtains the matching asset digest. No official alternate binary mirror was identified. Scoop JSON schema, CRLF formatting, release-asset URL substitution and the checkver script passed local checks. Both hooks parsed in PowerShell 7.7.1 and passed PSScriptAnalyzer 1.25.0 after excluding only its alias false positive for Scoop's `error` function.

Main and Extras recursive file inventories contained no MeshMonitor manifest. General all-bucket web search found no counterpart but is not exhaustive. [VirusTotal](https://www.virustotal.com/gui/file/db5b1619c0b9515ba3767f8a58929959bacfc730604ba46ddaf5ea042450936b) could not be read; no clean verdict is implied. A Windows screenshot on 18 December 2026 confirms that the 4.18.3 dashboard renders at `http://localhost:8080`; it shows an anonymous session and a disabled default source. This does not verify how it was installed or a radio connection. Windows unattended installation, WebView2 detection, tray/child lifecycle, conflict/data-lock checks, update, uninstall and live forced autoupdate remain unverified. UniGetUI icon omitted by request.

[Outstanding validation](../research/mesh-radio/README.md#remaining-tasks) · [All packages](../../README.md#radio)
