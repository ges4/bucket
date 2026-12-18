# EffectCraft

| | |
|---|---|
| Manifest | [`bucket/EffectCraft.json`](../../bucket/EffectCraft.json) |
| Upstream | [storytold/effectcraft](https://github.com/storytold/effectcraft) |
| License | [MIT](https://github.com/storytold/effectcraft/blob/v0.26.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/effectcraft/blob/v0.26.0/LICENSE-APACHE) |
| Install | `scoop install gesu/EffectCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=EffectCraft) (`unigetui://package?manager=scoop&source=gesu&id=EffectCraft`) |

Motion graphics and visual effects compositor. Follows non-prerelease GitHub releases.

The maintainer's downloads on 13 December 2026 matched GitHub API SHA-256 digests and archive listings for x64 and ARM64. Both archives include portable.txt, GUI and CLI executables, LICENSE-MIT, LICENSE-APACHE and NOTICE. No alternate mirror verified.

## Installation and data

- Use Scoop to update this package instead of the application's own updater.
- Pre-release builds are not tracked. A numbered release does not imply production readiness.
- Portable data is documented in %USERPROFILE%\scoop\persist\EffectCraft\EffectCraftData. Install without -g.
- No file associations are registered; upstream command-line opening support needs further verification.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged upstream profile evidence](https://github.com/storytold/effectcraft/blob/v0.26.0/crates/host/src/app_dirs.rs). Scoop persists EffectCraftData; no migration is performed by Scoop. Back up standalone settings before switching. Fresh installs check for known standalone and launcher-managed copies and conflicting CLI shims; close the app before update or uninstall.

## File associations

The upstream MSI does not register file associations; command-line opening support has not been verified.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/effectcraft.json). This package adds standalone and running-process checks, CLI shim conflict checks, a per-user-only guard and tagged license and profile documentation. Extras allows global installation without the per-user guard. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows installation, GUI/CLI launch, profile behavior, update and uninstall have not been tested. PowerShell lint, live autoupdate, TLS, VirusTotal reports, bundled third-party notices and icons remain unverified.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/EffectCraft.json` (version `0.26.0`):

> No file associations are registered; upstream command-line opening support needs further verification.
>
> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
