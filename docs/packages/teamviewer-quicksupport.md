# TeamViewer QuickSupport

| | |
|---|---|
| Manifest | [`bucket/TeamViewer-QuickSupport.json`](../../bucket/TeamViewer-QuickSupport.json) |
| Upstream | [TeamViewer](https://www.teamviewer.com/en-us/download/windows/) (proprietary, [EULA](https://www.teamviewer.com/en/eula/)) |
| Install | `scoop install gesu/TeamViewer-QuickSupport` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=TeamViewer-QuickSupport) (`unigetui://package?manager=scoop&source=gesu&id=TeamViewer-QuickSupport`) |

On-demand attended remote support using the official [QuickSupport executable](https://www.teamviewer.com/en-us/global/support/knowledge-base/teamviewer-classic/modules/quicksupport/). The package does not run it during installation, register a permanent service or enable unattended access. Launch the **TeamViewer QuickSupport** shortcut in Scoop Apps and accept only trusted support sessions. Close the program when finished. The executable self-extracts when run; Scoop does not unpack or modify its signed contents.

## Builds and verification

| Architecture | Official file | SHA-256 |
|---|---|---|
| x86 | `TeamViewerQS.exe` | `3511aef00114ea845c8b4695505e4e21c2affe7de90b4b2299212f58317df800` |
| x64 | `TeamViewerQS_x64.exe` | `a3851723e9825b72d13ae56b57ae400d6934b02902701905cb946a8860405435` |

Both supplied files independently matched the maintainer's hashes and contain numeric PE version 15.84.8.0, despite blank string version fields. Signed by TeamViewer Germany GmbH on 9 Dec 2026. Offline Authenticode file and CMS digests, RSA signatures and RFC 3161 timestamps verified; certificate trust/revocation not independently checked. Windows reported Valid. All installers were left unexecuted. VirusTotal results and Windows behavior have not been verified. [Security bulletin TV-2026-1017](https://www.teamviewer.com/apac/resources/trust-center/security-bulletins/tv-2026-1017/) specifies 15.84.7 as the minimum fixed desktop release for the critical December 2026 vulnerability chain.

## Settings and conflicts

Per-user installation only. No data migration, file associations, protocol registration or cleanup of existing TeamViewer data. Settings and logs outside the Scoop directory are outside persist; their exact paths and the self-extraction lifecycle need Windows validation. The x64 download is renamed locally to TeamViewerQS.exe for a consistent shortcut. Existing TeamViewer services are not changed. Installation rejects the Extras QuickSupport package and running TeamViewer sessions; update/uninstall refuses while TeamViewer or QuickSupport processes are running, even outside Scoop, without killing them.

## Licence and limitations

TeamViewer is proprietary, free personal use subject to its terms; commercial use requires the appropriate licence. [Privacy policy](https://www.teamviewer.com/en-us/legal/privacy-and-cookies/) describes vendor data processing. Regional service restrictions and dependence on vendor infrastructure apply; see [vendor announcement](https://community.teamviewer.com/English/discussion/122828/teamviewer-stands-with-ukraine-and-is-withdrawing-from-russia-belarus). Actual regional connectivity was not tested. No verified alternative mirror. ARM64 QuickSupport availability and version were not verified; no ARM64 download is claimed.

Extras' [teamviewer-qs](https://github.com/ScoopInstaller/Extras/blob/master/bucket/teamviewer-qs.json) uses one x86 executable. This package selects verified x86/x64 binaries. Its version check follows the official Windows portal as in Extras; independent download and live checkver testing remain blocked by DNS. The generic download URLs are mutable and may change before Excavator updates the manifest; never bypass a hash mismatch. Use Scoop updates rather than keeping old copies.

## Windows validation

Test `scoop install gesu/TeamViewer-QuickSupport`, launch from Scoop Apps, close the app, then test `scoop update -f TeamViewer-QuickSupport` and `scoop uninstall TeamViewer-QuickSupport`. Verify no unintended service, no stale running session and no unrelated data removal. No icon added yet.
