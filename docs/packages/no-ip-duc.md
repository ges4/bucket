# No-IP DUC

| | |
|---|---|
| Manifest | [`bucket/No-IP-DUC.json`](../../bucket/No-IP-DUC.json) |
| Upstream | [No-IP](https://www.noip.com/download?page=windows) ([EULA](../../licenses/No-IP-DUC.txt)) |
| Install | `scoop install -g gesu/No-IP-DUC` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=No-IP-DUC) (`unigetui://package?manager=scoop&source=gesu&id=No-IP-DUC`) |

Scoop extracts the official NSIS installer. Open **No-IP DUC** in Scoop Apps, sign in and select the hostnames to update. Leave the client running. This package uses the interactive client without registering the optional system service. Keep System Service disabled. A registered **NoIPDUCService4** blocks updates and removal.

The application uses `Software\Vitalwerks\DUC\v4` in the registry and logs under `Vitalwerks\DUC`. Export settings before switching installations. The .NET Framework 4 runtime is supported by the included application configuration.

Use an elevated shell. Close both clients and remove any standalone copy or [No-IP-Client](no-ip-client.md) first. No takeover or settings migration is performed. Application data stays outside Scoop persist. No file associations are added.

## Verification

Checked the official 4.1.1 download, SHA-256, installer contents and version match. Windows installation, upgrades, shortcuts, conflicts, removal and VirusTotal results remain unverified.
