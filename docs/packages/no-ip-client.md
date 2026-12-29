# No-IP Client

| | |
|---|---|
| Manifest | [`bucket/No-IP-Client.json`](../../bucket/No-IP-Client.json) |
| Upstream | [No-IP](https://www.noip.com/download?page=windows) ([EULA](../../licenses/No-IP-Client.txt)) |
| Install | `scoop install -g gesu/No-IP-Client` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=No-IP-Client) (`unigetui://package?manager=scoop&source=gesu&id=No-IP-Client`) |

The x64 MSI installs into `%ProgramFiles%\No-IP Client`, starts **NoipClientService** and can install Microsoft Edge WebView2 when missing. Open **No-IP Client** from Scoop Apps and complete browser registration. The vendor also supplies its own shortcuts.

Scoop records the MSI product code under `HKLM\SOFTWARE\gesu\No-IP-Client`. Updates let Windows Installer upgrade in place. Avoid the in-app updater because it may change the registered product code. A full uninstall invokes the vendor's cleanup of `logs` and `.zrok2` under `%ProgramData%\No-IP\Client`. Back up tunnel state before removal. The MSI also manages registry values under `HKLM\SOFTWARE\No-IP\Client`.

Use an elevated shell. Close both clients and remove any standalone copy or [No-IP-DUC](no-ip-duc.md) first. No takeover or settings migration is performed. Application data stays outside Scoop persist. No file associations are added.

## Verification

Checked the official 5.7.0 download, SHA-256, installer contents and version match. Windows installation, upgrades, shortcuts, conflicts, removal and VirusTotal results remain unverified.
