# Craft-Anything

| | |
|---|---|
| Manifest | [`bucket/Craft-Anything.json`](../../bucket/Craft-Anything.json) |
| Upstream | [storytold/craft-anything](https://github.com/storytold/craft-anything) |
| License | [MIT](https://github.com/storytold/craft-anything/blob/v0.7.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/craft-anything/blob/v0.7.0/LICENSE-APACHE) |
| Install | `scoop install gesu/Craft-Anything` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Craft-Anything) (`unigetui://package?manager=scoop&source=gesu&id=Craft-Anything`) |

AI-assisted engine for studying and recreating applications, websites and games. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Portable data is documented in %USERPROFILE%\scoop\persist\Craft-Anything\CraftAnythingData. Install without -g.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged profile evidence](https://github.com/storytold/craft-anything/blob/v0.7.0/crates/engine/src/settings.rs). Scoop does not migrate standalone settings; back them up before switching. Fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall. Normal uninstall preserves persist; use -p only when data is no longer needed.

## File associations

No associations are registered; the upstream MSI does not register them.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/craft-anything.json). Adds standalone, running-process and CLI conflict checks, a per-user guard and tagged license/profile evidence. Extras permits global installation. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/Craft-Anything.json` (version `0.7.0`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
