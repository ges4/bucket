# MaterialCraft

| | |
|---|---|
| Manifest | [`bucket/MaterialCraft.json`](../../bucket/MaterialCraft.json) |
| Upstream | [storytold/materialcraft](https://github.com/storytold/materialcraft) |
| License | [MIT](https://github.com/storytold/materialcraft/blob/v0.5.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/materialcraft/blob/v0.5.0/LICENSE-APACHE) |
| Install | `scoop install gesu/MaterialCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MaterialCraft) (`unigetui://package?manager=scoop&source=gesu&id=MaterialCraft`) |

Node-based procedural material designer. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- The stable application uses platform settings and %USERPROFILE%\Documents\MaterialCraft for autosaves and exported documents. Scoop does not persist these paths. MATERIALCRAFT_DATA_DIR can redirect settings; cache and document locations may be separate.
- Optional Open with entries do not change defaults.
- cmd: reg import "%USERPROFILE%\scoop\apps\MaterialCraft\current\install-associations.reg"
- PowerShell: reg import "$env:USERPROFILE\scoop\apps\MaterialCraft\current\install-associations.reg"
- For global installations import the matching file as administrator from %ProgramData%\scoop\apps\MaterialCraft\current.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged upstream documentation](https://github.com/storytold/materialcraft/blob/v0.5.0/apps/materialcraft/src/profile_root.rs). No portable profile marker is present in the downloaded ZIPs. No migration is performed by Scoop. Back up standalone settings; fresh installs check for known standalone copies. Close the app before update or uninstall.

## File associations

Optional Open with entries from the [tagged MSI definitions](https://github.com/storytold/materialcraft/blob/v0.5.0/packaging/windows/materialcraft.wxs): `.mcraft`. Separate ProgIDs never set defaults; uninstall removes only these entries. Windows file opening and MSI-specific capabilities/verbs remain untested.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/materialcraft.json). Standalone, running-process and CLI conflict checks, optional Open with entries and tagged license/profile evidence. Extras: direct install without standalone checks. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/MaterialCraft.json` (version `0.5.0`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
