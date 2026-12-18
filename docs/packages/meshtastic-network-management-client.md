# Meshtastic Network Management Client

| | |
|---|---|
| Manifest | [`bucket/Meshtastic-Network-Management-Client.json`](../../bucket/Meshtastic-Network-Management-Client.json) |
| Upstream | [meshtastic/network-management-client](https://github.com/meshtastic/network-management-client) (GPL-3.0) |
| Install | `scoop install gesu/Meshtastic-Network-Management-Client` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Meshtastic-Network-Management-Client) (`unigetui://package?manager=scoop&source=gesu&id=Meshtastic-Network-Management-Client`) |

Official desktop client for monitoring and configuring Meshtastic networks over serial and TCP. The package extracts the upstream x64 NSIS installer without executing it. Installer-only files are removed. A working WebView2 runtime is required; the package does not change machine-wide WebView2 policy.

The application identifier is `org.meshtastic.network-management`. The Tauri store uses `config.bin`; the expected Windows location is `%APPDATA%\org.meshtastic.network-management\config.bin`. Logs are expected under `%LOCALAPPDATA%\org.meshtastic.network-management\logs`. These paths have not yet been confirmed on Windows. The package does not migrate or delete AppData. Both channels share these folders; back up data before switching. No file associations are proposed pending verification.

Version 0.3.1: the maintainer downloaded and listed the official NSIS installer; SHA-256 matched the GitHub asset digest. Authenticode reported NotSigned. [VirusTotal](https://www.virustotal.com/gui/file/f9d2f647b48162906a1c34315640d598dbdfa6306cfd493f8a3b903c8940891d) was inaccessible during research. No clean verdict is claimed. Windows launch, shortcut, conflict handling and autoupdate must still be tested. Main and Extras searches found no match; all-bucket search was inconclusive. The UniGetUI icon is pending.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/Meshtastic-Network-Management-Client.json` (version `0.3.1`):

> VirusTotal verdict and Windows runtime behavior have not yet been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
