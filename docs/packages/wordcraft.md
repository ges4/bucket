# WordCraft

| | |
|---|---|
| Manifest | [`bucket/WordCraft.json`](../../bucket/WordCraft.json) |
| Upstream | [storytold/wordcraft](https://github.com/storytold/wordcraft) |
| License | [MIT](https://github.com/storytold/wordcraft/blob/v0.21.0/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/wordcraft/blob/v0.21.0/LICENSE-APACHE) |
| Install | `scoop install gesu/WordCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=WordCraft) (`unigetui://package?manager=scoop&source=gesu&id=WordCraft`) |

Word processor with DOCX support. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Upstream documents settings or logs in %APPDATA%\WordCraft. Data outside the Scoop install is not covered by persist.
- Optional Open with entries do not change defaults.
- cmd: reg import "%USERPROFILE%\scoop\apps\WordCraft\current\install-associations.reg"
- PowerShell: reg import "$env:USERPROFILE\scoop\apps\WordCraft\current\install-associations.reg"
- For global installations import the matching file as administrator from %ProgramData%\scoop\apps\WordCraft\current.
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged upstream documentation](https://github.com/storytold/wordcraft/blob/v0.21.0/README.md). No portable profile marker is present in the downloaded ZIPs. No migration is performed by Scoop. Back up standalone settings; fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall.

## File associations

Optional Open with entries from the [tagged MSI definitions](https://github.com/storytold/wordcraft/blob/v0.21.0/packaging/windows/wordcraft.wxs): `.docx`, `.docm`, `.dotx`, `.dotm`, `.doc`, `.dot`, `.rtf`, `.odt`, `.md`, `.txt`. Separate ProgIDs never set defaults; uninstall removes only these entries. Windows file opening and MSI-specific capabilities/verbs remain untested.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/wordcraft.json). Adds standalone, running-process and CLI conflict checks, optional Open with entries and tagged license/profile evidence. Extras installs without these standalone checks. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/WordCraft.json` (version `0.21.0`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
