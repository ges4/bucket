# PdfCraft

| | |
|---|---|
| Manifest | [`bucket/PdfCraft.json`](../../bucket/PdfCraft.json) |
| Upstream | [storytold/pdfcraft](https://github.com/storytold/pdfcraft) |
| License | [MIT](https://github.com/storytold/pdfcraft/blob/v0.23.2/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/pdfcraft/blob/v0.23.2/LICENSE-APACHE) |
| Install | `scoop install gesu/PdfCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=PdfCraft) (`unigetui://package?manager=scoop&source=gesu&id=PdfCraft`) |

PDF reader and editor. Follows non-prerelease releases. The maintainer's downloads on 13 December 2026 matched GitHub SHA-256 digests and both archive listings. No alternate mirror verified.

## Installation and data

- Use Scoop for updates.
- Numbered releases may still be early development builds.
- Portable data is documented in %USERPROFILE%\scoop\persist\PdfCraft\PdfCraftData. Install without -g.
- Optional Open with entries do not change defaults.
- cmd: reg import "%USERPROFILE%\scoop\apps\PdfCraft\current\install-associations.reg"
- PowerShell: reg import "$env:USERPROFILE\scoop\apps\PdfCraft\current\install-associations.reg"
- Windows runtime behavior and VirusTotal status have not been verified.

[Tagged profile evidence](https://github.com/storytold/pdfcraft/blob/v0.23.2/README.md). Scoop does not migrate standalone settings; back them up before switching. Fresh installs check for known standalone or launcher-managed copies and conflicting CLI shims. Close the app before update or uninstall. Normal uninstall preserves persist; use -p only when data is no longer needed.

## File associations

Optional Open with entries from the [tagged MSI definitions](https://github.com/storytold/pdfcraft/blob/v0.23.2/packaging/windows/pdfcraft.wxs): `.pdf`. Separate ProgIDs never set defaults; uninstall removes only these entries. Windows file opening and MSI-specific capabilities/verbs remain untested and are not included.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/pdfcraft.json). Adds standalone, running-process and CLI conflict checks, a per-user guard, optional Open with entries and tagged license/profile evidence. Extras permits global installation. Uninstall the other manifest before switching; retain backups.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/PdfCraft.json` (version `0.23.2`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
