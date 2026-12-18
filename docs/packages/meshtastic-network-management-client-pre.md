# Meshtastic Network Management Client (Pre-release)

| | |
|---|---|
| Manifest | [`bucket/Meshtastic-Network-Management-Client-Pre.json`](../../bucket/Meshtastic-Network-Management-Client-Pre.json) |
| Upstream | [meshtastic/network-management-client](https://github.com/meshtastic/network-management-client) (GPL-3.0) |
| Install | `scoop install gesu/Meshtastic-Network-Management-Client-Pre` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Meshtastic-Network-Management-Client-Pre) (`unigetui://package?manager=scoop&source=gesu&id=Meshtastic-Network-Management-Client-Pre`) |

Pre-release of the official Meshtastic desktop network management client, with experimental Bluetooth LE support. The package extracts the upstream x64 NSIS installer without executing it. Installer-only files are removed. A working WebView2 runtime is required; the package does not change machine-wide WebView2 policy.

The application identifier is `org.meshtastic.network-management`. The Tauri store uses `config.bin`; the expected Windows location is `%APPDATA%\org.meshtastic.network-management\config.bin`. Logs are expected under `%LOCALAPPDATA%\org.meshtastic.network-management\logs`. These paths have not yet been confirmed on Windows. The package does not migrate or delete AppData. Both channels share these folders; back up data before switching. No file associations are proposed pending verification.

Version 0.4.0: the maintainer downloaded and listed the official NSIS installer; SHA-256 matched the GitHub asset digest. Authenticode reported NotSigned. [VirusTotal](https://www.virustotal.com/gui/file/66fd9c7659b8693eee16b5b49a7a0832f424612d00c068f45839b440966a3501) was inaccessible during research. No clean verdict is claimed. Windows launch, shortcut, conflict handling and autoupdate must still be tested. Main and Extras searches found no match; all-bucket search was inconclusive. The UniGetUI icon is pending.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/Meshtastic-Network-Management-Client-Pre.json` (version `0.4.0`):

> VirusTotal verdict and Windows runtime behavior have not yet been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
