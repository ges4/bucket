# TextureCraft

| | |
|---|---|
| Manifest | [`bucket/TextureCraft.json`](../../bucket/TextureCraft.json) |
| Upstream | [storytold/texturecraft](https://github.com/storytold/texturecraft) |
| License | [MIT](https://github.com/storytold/texturecraft/blob/v0.7.3/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/texturecraft/blob/v0.7.3/LICENSE-APACHE) |
| Install | `scoop install gesu/TextureCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=TextureCraft) (`unigetui://package?manager=scoop&source=gesu&id=TextureCraft`) |

3D texture painting application. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Upstream documents settings or logs in %APPDATA%\TextureCraft\data. Data outside the Scoop install is not covered by persist.
- Optional Open with entries do not change defaults.
- cmd: reg import "%USERPROFILE%\scoop\apps\TextureCraft\current\install-associations.reg"
- PowerShell: reg import "$env:USERPROFILE\scoop\apps\TextureCraft\current\install-associations.reg"
- For global installations import the matching file as administrator from %ProgramData%\scoop\apps\TextureCraft\current.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged upstream documentation](https://github.com/storytold/texturecraft/blob/v0.7.3/README.md). No portable profile marker is present in the downloaded ZIPs. No migration is performed by Scoop. Back up standalone settings; fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall.

## File associations

Optional Open with entries from the [tagged MSI definitions](https://github.com/storytold/texturecraft/blob/v0.7.3/packaging/windows/texturecraft.wxs): `.tcraft`, `.glb`, `.gltf`, `.fbx`, `.dae`, `.usd`, `.usda`, `.usdc`, `.usdz`, `.abc`, `.obj`, `.ply`, `.stl`. Separate ProgIDs never set defaults; uninstall removes only these entries. Windows file opening and MSI-specific capabilities/verbs remain untested.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/texturecraft.json). Adds standalone, running-process and CLI conflict checks, optional Open with entries and tagged license/profile evidence. Extras installs without these standalone checks. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/TextureCraft.json` (version `0.7.4`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
