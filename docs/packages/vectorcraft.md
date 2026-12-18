# VectorCraft

| | |
|---|---|
| Manifest | [`bucket/VectorCraft.json`](../../bucket/VectorCraft.json) |
| Upstream | [storytold/vectorcraft](https://github.com/storytold/vectorcraft) |
| License | [MIT](https://github.com/storytold/vectorcraft/blob/v0.25.3/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/vectorcraft/blob/v0.25.3/LICENSE-APACHE) |
| Install | `scoop install gesu/VectorCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=VectorCraft) (`unigetui://package?manager=scoop&source=gesu&id=VectorCraft`) |

Vector illustration editor. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Portable data is documented in %USERPROFILE%\scoop\persist\VectorCraft\VectorCraftData. Install without -g.
- Upstream has first-run migration logic; Scoop creates the persisted folder during installation, so back up existing settings and do not rely on automatic migration.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged profile evidence](https://github.com/storytold/vectorcraft/blob/v0.25.3/apps/vectorcraft/src/profile.rs). Scoop does not migrate standalone settings; back them up before switching. Fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall. Normal uninstall preserves persist; use -p only when data is no longer needed.

## File associations

No associations are registered; the upstream MSI does not register them.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/vectorcraft.json). Adds standalone, running-process and CLI conflict checks, a per-user guard and tagged license/profile evidence. Extras permits global installation. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/VectorCraft.json` (version `0.26.0`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
