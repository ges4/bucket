# MeshApp

| | |
|---|---|
| Manifest | [`bucket/MeshApp.json`](../../bucket/MeshApp.json) |
| Upstream | [MeshApp](https://meshapp.ru/) ([source](https://github.com/smikme/meshapp), AGPL-3.0-only) |
| Install | `scoop install gesu/MeshApp` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MeshApp) (`unigetui://package?manager=scoop&source=gesu&id=MeshApp`) |

Desktop client for Meshtastic and MeshCore networks with chat, maps, telemetry and RPC. This package extracts the upstream x64 MSI with `main/lessmsi`; it does not run the MSI or change the global Scoop extraction setting. The bundled Java runtime and native libraries are retained. The Scoop Apps shortcut starts the GUI; `MeshAppRpcServer` is a separate console command, not an installed service.

Both `app/MeshApp.cfg` and `app/MeshAppRpcServer.cfg` receive `java-options=-Dmeshapp.payloadLauncher.disabled=true` to bypass the upstream managed payload launcher. The setting is supported by [the exact release source](https://github.com/smikme/meshapp/blob/v2.4.1%2Bbuild.25/src/main/java/com/meshtastic/client/update/SelfUpdateLauncher.java). Use Scoop for updates; update notifications/manual downloads may still appear. The package does not modify existing managed payloads under `%LOCALAPPDATA%\MeshApp`.

User data stays under `%USERPROFILE%\.meshapp` (H2 `nodedb.mv.db`, connections, maps and logs). No data migration or deletion is done. Both channels share data and may change its schema; back up before switching. The package rejects the other Scoop channel, a registered upstream install and running copies; a shared helper checks busy data files. No system Java or file associations are registered.

The version retains the upstream build suffix; checkver selects the appropriate release channel and the encoded tag is used in download URLs. The GitHub asset digest supplies autoupdate hashes.

Version `2.4.1+build.25`: maintainer downloaded the x64 MSI (94938756 bytes), confirmed SHA-256 against GitHub metadata and extracted all 373 files with lessmsi. The MSI was unsigned. The extracted GUI and RPC launchers, JavaFX 27.0.1, runtime and native BLE/serial libraries were present. [VirusTotal](https://www.virustotal.com/gui/file/15c59d29d45e39fcd12cc7279fc35566cf94678dd23c418b14888136e8e23062) verdict is not verified. Windows launch, runtime updater bypass, conflict checks, forced autoupdate and uninstall remain untested. Main and Extras searches found no match; all-bucket search inconclusive. UniGetUI icon pending.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/MeshApp.json` (version `2.4.1+build.25`):

> VirusTotal and Windows runtime/autoupdate validation are pending.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
