# MeshMonitor RC

| | |
|---|---|
| Manifest | [`bucket/MeshMonitor-rc.json`](../../bucket/MeshMonitor-rc.json) |
| Upstream | [MeshMonitor releases](https://github.com/Yeraze/meshmonitor/releases) (BSD-3-Clause) |
| Install | `scoop install gesu/MeshMonitor-rc` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MeshMonitor-rc) (`unigetui://package?manager=scoop&source=gesu&id=MeshMonitor-rc`) |

Official Windows x64 Desktop release candidates. Scoop extracts the NSIS installer without running it, retaining the Node.js backend and Apprise sidecar. No Docker or separate Node.js installation is required. The Scoop Apps shortcut is **MeshMonitor (RC)**. Use the tray menu to open the dashboard (default `http://localhost:8080`) and quit before updating or uninstalling.

## Channel selection and switching

Checkver examines the newest 100 GitHub release records, keeps non-draft prereleases matching `v<major>.<minor>.<patch>-rc<number>` with the exact Windows x64 asset, and sorts numerically by base version and RC number. Stable, beta, nightly and asset-less releases are excluded. The channel can remain behind stable after a final release: on 18 December 2026 the selected RC is **4.18.3-rc8**, while stable is **4.18.3**. Autoupdate uses the exact tag and GitHub asset digest. CI development artifacts are not used; no official alternate binary mirror was identified.

Both packages use `%APPDATA%\MeshMonitor` for configuration, database and logs. They cannot coexist. Back up this folder, quit the tray app, uninstall the current package (data stays), then install the other. The package does not migrate or delete shared data. Downgrading a database already migrated by a newer release is not guaranteed to work; restore a backup compatible with the selected build. Removing the package with `-p` does not delete AppData.

Microsoft Edge WebView2 Runtime must exist on the prepared Windows system. `suggest` offers `gesu/WebView2-Runtime`, which requires an elevated `scoop install -g gesu/WebView2-Runtime` and sets machine-wide policy for all WebView2 apps; it is not installed automatically. The shared preparation hook checks existing Evergreen registrations or a fixed runtime selected by machine-wide policy, rejects upstream installations and running copies, checks data locks and validates bundle layout. It does not configure a Windows service or autostart. First-run application setup happens after installation. No file associations, URL protocols or desktop updater plugin are declared by the tagged Tauri bundle. The server may listen on all network interfaces; review access settings before exposing it beyond localhost.

## Verification

18 December 2026: downloaded the official **87,865,457-byte** NSIS installer; SHA-256 `d2a1acd00199685320a5efe8a0320958f4d6c0ec441f346472fc22238ab433dc` matches GitHub's asset digest. 7-Zip extracted **34,734 files**. The launcher, Node.js and Apprise are x64 PE executables; server and node_modules are present. Tagged `v4.18.3-rc8` configuration and data paths match stable 4.18.3; the Tauri bundle configuration differs only in version. See the [stable package](meshmonitor.md) for shared behavior and Main/Extras search results; the all-bucket search was inconclusive. UniGetUI icon omitted by request.

Scoop JSON schema, PowerShell syntax, PSScriptAnalyzer, live release selection and simulated RC selection edge cases are checked locally. Windows installation, WebView2 detection, tray/child lifecycle, conflict/data-lock behavior, database preservation, live forced autoupdate and uninstall remain unverified. [VirusTotal](https://www.virustotal.com/gui/file/d2a1acd00199685320a5efe8a0320958f4d6c0ec441f346472fc22238ab433dc) verdict is unverified; no clean result is implied.

[Outstanding validation](../research/mesh-radio/README.md#remaining-tasks) · [All packages](../../README.md#radio)
