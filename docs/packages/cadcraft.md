# CADCraft

| | |
|---|---|
| Manifest | [`bucket/CADCraft.json`](../../bucket/CADCraft.json) |
| Upstream | [storytold/cadcraft](https://github.com/storytold/cadcraft) |
| License | [MIT](https://github.com/storytold/cadcraft/blob/v0.21.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/cadcraft/blob/v0.21.0/LICENSE-APACHE) |
| Install | `scoop install gesu/CADCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=CADCraft) (`unigetui://package?manager=scoop&source=gesu&id=CADCraft`) |

2D and 3D computer-aided design application. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Portable data is documented in %USERPROFILE%\scoop\persist\CADCraft\CADCraftData. Install without -g.
- The CLI ignores portable.txt. The CLI shim selects CADCraftData when CADCRAFT_CONFIG_DIR is not set. A custom --config-dir can override it. Window preferences may remain in %APPDATA%\ai.storyteller.cadcraft.
- Optional Open with entries do not change defaults.
- cmd: reg import "%USERPROFILE%\scoop\apps\CADCraft\current\install-associations.reg"
- PowerShell: reg import "$env:USERPROFILE\scoop\apps\CADCraft\current\install-associations.reg"
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged profile evidence](https://github.com/storytold/cadcraft/blob/v0.21.0/README.md). Scoop does not migrate standalone settings; back them up before switching. Fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall. Normal uninstall preserves persist; use -p only when data is no longer needed.

## File associations

Optional Open with entries from the [tagged MSI definitions](https://github.com/storytold/cadcraft/blob/v0.21.0/packaging/windows/cadcraft.wxs): `.dxf`, `.dwg`. Separate ProgIDs never set defaults; uninstall removes only these entries. Windows file opening and MSI-specific capabilities/verbs remain untested.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/cadcraft.json). Adds standalone, running-process and CLI conflict checks, a per-user guard, optional Open with entries, a portable CLI wrapper and tagged license/profile evidence. Extras permits global installation and uses the direct CLI executable. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/CADCraft.json` (version `0.22.1`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
