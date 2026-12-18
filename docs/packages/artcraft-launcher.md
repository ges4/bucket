# ArtCraft-Launcher

| | |
|---|---|
| Manifest | [`bucket/ArtCraft-Launcher.json`](../../bucket/ArtCraft-Launcher.json) |
| Upstream | [storytold/craft-launcher](https://github.com/storytold/craft-launcher) |
| License | [MIT](https://github.com/storytold/craft-launcher/blob/v0.20.9/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/craft-launcher/blob/v0.20.9/LICENSE-APACHE) |
| Install | `scoop install gesu/ArtCraft-Launcher` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ArtCraft-Launcher) (`unigetui://package?manager=scoop&source=gesu&id=ArtCraft-Launcher`) |

Launcher and application manager for the Craft App Suite. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Portable data is documented in %USERPROFILE%\scoop\persist\ArtCraft-Launcher\ArtCraftLauncherData. Install without -g.
- Do not use the launcher to install or update Scoop-managed apps. It uses separate MSI installations, and can create independent copies.
- craft-ai-mcp.exe is included for internal use; no PATH shim is exposed.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged upstream documentation](https://github.com/storytold/craft-launcher/blob/v0.20.9/README.md). The portable marker is included. Normal uninstall preserves persist. Use -p only when data is no longer needed. No migration is performed by Scoop. Back up standalone settings; fresh installs check for known standalone copies. Close the app before update or uninstall.

## File associations

No file associations are registered; the launcher manages applications, not documents.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/artcraft-launcher.json). Standalone and running-process checks, per-user guard, tagged license and profile evidence; warning against managing Scoop apps. Extras: global install without per-user guard. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/ArtCraft-Launcher.json` (version `0.21.0`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
