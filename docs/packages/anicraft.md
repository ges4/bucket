# AniCraft

| | |
|---|---|
| Manifest | [`bucket/AniCraft.json`](../../bucket/AniCraft.json) |
| Upstream | [storytold/anicraft](https://github.com/storytold/anicraft) |
| License | [MIT](https://github.com/storytold/anicraft/blob/v0.3.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/anicraft/blob/v0.3.0/LICENSE-APACHE) |
| Install | `scoop install gesu/AniCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=AniCraft) (`unigetui://package?manager=scoop&source=gesu&id=AniCraft`) |

2D vector animation studio. Follows non-prerelease GitHub releases.

Uses upstream portable Windows ZIPs for x64 and ARM64. The maintainer's downloads on 13 December 2026 matched GitHub API SHA-256 digests and archive listings. The original binaries were not supplied here. No alternate mirror verified.

## Installation and data

The portable marker `anicraft-portable` keeps user data beside the executable in `data`, persisted by Scoop in `%USERPROFILE%\scoop\persist\AniCraft\data`. The profile survives updates and normal uninstall. Install without -g; no automatic migration from a standalone copy is performed. Back up existing settings first.

[Tagged upstream profile evidence](https://github.com/storytold/anicraft/blob/v0.3.0/docs/adr/0094-portable-mode-and-appimage-desktop-integration.md).

Use Scoop to update rather than the application's own updater. Fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims; close the app before updating or removing it.

## File associations

Optional Open with entries based on the [tagged MSI definitions](https://github.com/storytold/anicraft/blob/v0.3.0/packaging/windows/anicraft.wxs): `.anicraft`, `.fla`, `.xfl`. Separate ProgIDs do not change defaults. The uninstaller removes only this package's entries.

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\AniCraft\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\AniCraft\current\install-associations.reg"
```

## Verification status

Windows installation, GUI/CLI launch, associations, profile behavior, update and uninstall have not been tested. PowerShell lint, Scoop schema, TLS and live autoupdate checks remain pending. VirusTotal reports and bundled third-party license notices have not been reviewed. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/AniCraft.json` (version `0.3.0`):

> Portable data is documented in %USERPROFILE%\scoop\persist\AniCraft\data. Install without -g. Windows runtime behavior has not been tested.
>
> Windows installation, file opening and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
