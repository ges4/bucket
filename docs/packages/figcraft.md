# FigCraft

| | |
|---|---|
| Manifest | [`bucket/FigCraft.json`](../../bucket/FigCraft.json) |
| Upstream | [storytold/figcraft](https://github.com/storytold/figcraft) |
| License | [MIT](https://github.com/storytold/figcraft/blob/v0.20.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/figcraft/blob/v0.20.0/LICENSE-APACHE) |
| Install | `scoop install gesu/FigCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=FigCraft) (`unigetui://package?manager=scoop&source=gesu&id=FigCraft`) |

Interface design and prototyping application. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Portable data is documented in %USERPROFILE%\scoop\persist\FigCraft\config. Install without -g.
- Upstream has first-run migration logic. Back up existing settings and do not rely on automatic migration into the Scoop profile.
- Optional Open with entries do not change defaults.
- cmd: reg import "%USERPROFILE%\scoop\apps\FigCraft\current\install-associations.reg"
- PowerShell: reg import "$env:USERPROFILE\scoop\apps\FigCraft\current\install-associations.reg"
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged profile evidence](https://github.com/storytold/figcraft/blob/v0.20.0/apps/figcraft/src/settings_dir_tests.rs). Scoop does not migrate standalone settings; back them up before switching. Fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall. Normal uninstall preserves persist; use -p only when data is no longer needed.

## File associations

Optional Open with entries from the [tagged MSI definitions](https://github.com/storytold/figcraft/blob/v0.20.0/packaging/windows/figcraft.wxs): `.figcraft`, `.svg`, `.png`, `.jpg`, `.jpeg`, `.sketch`, `.fig`, `.jam`. Separate ProgIDs never set defaults; uninstall removes only these entries. Windows file opening and MSI-specific capabilities/verbs remain untested and are not included.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/figcraft.json). Adds standalone, running-process and CLI conflict checks, a per-user guard, optional Open with entries and tagged license/profile evidence. Extras permits global installation. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/FigCraft.json` (version `0.21.0`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
