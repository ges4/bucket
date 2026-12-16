# Aegis Claude: source and security review

Review date: 2026-12-13 UTC. Status: deferred; no Scoop manifest.

## Scope and distribution

| Item | Finding |
|---|---|
| Upstream | [Soulringen/aegis-claude](https://github.com/Soulringen/aegis-claude) |
| License | [MIT](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/LICENSE) |
| Stable release | [v2.0.0](https://github.com/Soulringen/aegis-claude/releases/tag/v2.0.0), published 2026-11-28 |
| Reviewed revision | [a7dc2a500c2fa3b0346934e431aff1e15afa3799](https://github.com/Soulringen/aegis-claude/tree/a7dc2a500c2fa3b0346934e431aff1e15afa3799) |
| Candidate download | https://github.com/Soulringen/aegis-claude/archive/refs/tags/v2.0.0.zip |
| Release assets | No uploaded binaries; GitHub-generated source archive |
| Windows entry point | Aegis-Claude.bat; Windows PowerShell 5.1 |
| Platforms | Windows and macOS (Windows source paths reviewed here) |

GitHub metadata on the review date: repository created 2026-10-02, not archived, 104 stars, 3 forks, last push 2026-12-13. Popularity and activity are not security evidence. The upstream README recommends a moving main.zip. That is not equivalent to the released source; the stable candidate should be reviewed and hashed separately.

This is a targeted static review of source files retrieved through GitHub, not an exhaustive audit. The maintainer downloaded the release ZIP and supplied its bytes for independent integrity verification (see below). No Windows execution was performed; The maintainer's subsequent VirusTotal screenshot shows 0/64 detections for the supplied archive. macOS behavior was not audited. No known malicious behavior was established in the inspected sections; no trust certification is implied.

## Archive integrity and VirusTotal

The maintainer downloaded the public tagged ZIP on 2026-12-13. Independent local inspection of the supplied archive reproduced the reported SHA-256 and size. Python zipfile.testzip returned no CRC failures. The ZIP comment identifies the reviewed commit.

| Property | Verified result |
|---|---|
| Archive | aegis-claude-2.0.0.zip |
| Bytes | 121,951 |
| SHA-256 | `8db7b191b1c30d1ca50b40edcb8659cea19d66ee1fc8431a49b1155f292b7054` |
| Uncompressed file bytes | 421,469 |
| Files / directories | 20 / 4 |
| ZIP comment | a7dc2a500c2fa3b0346934e431aff1e15afa3799 |
| Git blob hashes | 20 of 20 match |
| Added / missing files | None |

Every file's Git blob SHA-1 was independently calculated as SHA-1 of the standard Git blob header followed by its contents and compared against the [recursive Git tree](https://api.github.com/repos/Soulringen/aegis-claude/git/trees/a7dc2a500c2fa3b0346934e431aff1e15afa3799?recursive=1). Only CRLF to LF normalization of .bat and .ps1 files was necessary, consistent with the [tagged .gitattributes](https://github.com/Soulringen/aegis-claude/blob/v2.0.0/.gitattributes). The normalized file total is 416,233 bytes; the 5,236-byte difference consists of line-ending conversions. No executable files in PE format or packaged DLLs were listed. This establishes source correspondence for the supplied archive, not publisher authentication or benign runtime behavior. No independently published upstream archive checksum was identified.

**VirusTotal: 0/64 detections (2026-12-13).** The maintainer initially supplied a screenshot showing Item not found for the exact archive SHA-256. A subsequent screenshot on the same day shows [0/64 detections](https://www.virustotal.com/gui/file/8db7b191b1c30d1ca50b40edcb8659cea19d66ee1fc8431a49b1155f292b7054/detection), with the filename aegis-claude-2.0.0.zip, the matching SHA-256 and a fresh analysis. The initial NO_REPORT state is therefore superseded by this observed result. The reviewer did not submit the archive or independently retrieve the live report. No Behavior, Relations or individual extracted-file reports were supplied for this scan. Zero detections is not a safety guarantee or evidence of successful Windows execution.

## Architecture and external effects

The [main script](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/Aegis-Claude.ps1) coordinates the console UI and PowerShell modules. The batch launcher invokes Windows PowerShell with a process-scoped ExecutionPolicy Bypass; this is not itself elevation or a permanent execution-policy change. User data is outside the distribution, normally under %LOCALAPPDATA%\\AegisClaude (with an AEGIS_CLAUDE_HOME override).

| Component | Observed responsibility |
|---|---|
| [NetworkCheck](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/NetworkCheck.ps1) | HTTPS connectivity, IP/ASN classification, DNS and UDP diagnostics |
| [SystemProxy](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/SystemProxy.ps1) | Reads system proxy configuration |
| [RuntimeProfile](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/RuntimeProfile.ps1) | Writes CLI wrappers, launchers, browser profile references and user PATH |
| [ConfigAudit](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/ConfigAudit.ps1) | Checks settings, TLS and MCP endpoints; can rewrite configuration |
| [NetworkTime](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/NetworkTime.ps1) | Checks and can repair Windows time synchronization |
| [SafeFsBackup](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/SafeFsBackup.ps1) | Backup manifests, content hashes, file and state restoration |
| [Reset-ClaudeIdentity](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/Reset-ClaudeIdentity.ps1) | Independent destructive reset of local Claude data |

Installation of a source archive alone need not apply any of these changes. Running the application and selecting an action is a separate trust boundary.

## Network observations

The following destinations appear in the tagged Windows network module. These are source-level observations, not captured traffic.

| Destination | Purpose |
|---|---|
| api.anthropic.com | API reachability |
| cloudflare.com | HTTPS egress check |
| reallyfreegeoip.org | IP geolocation |
| api.ipapi.is | IP/ASN reputation query |
| whatismyip.ai | Fallback IP information |
| stun.l.google.com | UDP STUN |
| origin.asn.cymru.com / asn.cymru.com | DNS TXT ASN lookup |

[API reachability check](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/NetworkCheck.ps1#L132-L178) sends an empty unauthenticated POST. A 401 or 429 is treated as reachable; this cannot establish that an authenticated account is permitted, and a 403 does not uniquely identify a geographic restriction. No API key is needed for this particular probe.

[STUN handling](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/NetworkCheck.ps1#L350-L425) collapses exceptions and missing responses into not_available. The UI can describe this as no UDP leak, but a timeout is not proof of isolation. Tests deliberately contact external services; those services can observe the request source address. HMAC storage of an egress identifier does not prevent disclosure to those services. DNS/ASN information and differing egress addresses alone are not definitive evidence of a leak. The release provides no continuously enforced network kill switch.

## Findings and failure modes

Severity here describes local impact, not a CVSS score or malware verdict.

| Finding | Impact | Evidence |
|---|---|---|
| Whole-PATH restoration | High: later changes from unrelated software can be lost | [RuntimeProfile](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/RuntimeProfile.ps1#L383-L470) |
| Reset deletes credential and backup files | High: loss of authentication and recovery data | [Reset-ClaudeIdentity](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/Reset-ClaudeIdentity.ps1#L433-L539) |
| Reset removes session-related metadata | High: local session state may be lost even if project/chat folders remain | [Reset-ClaudeIdentity](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/Reset-ClaudeIdentity.ps1#L433-L539) |
| Reset stops processes and services | High: unsaved work or unrelated broadly matched services could be affected | [Reset-ClaudeIdentity](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/Reset-ClaudeIdentity.ps1#L302-L355), [execution](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/Reset-ClaudeIdentity.ps1#L680-L731) |
| Time repair changes machine settings | Medium/high: elevated registry and service operations; incomplete rollback | [NetworkTime](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/NetworkTime.ps1#L92-L156) |
| Backup files contain raw configuration bytes | Medium/high: secrets in configuration may also exist in backups; ACLs and encryption not verified | [SafeFsBackup](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/SafeFsBackup.ps1#L233-L316) |
| Restore depends on local manifest and matching hashes | Medium: consistency check, not an authenticated signature; corrupted state entries can be skipped | [SafeFsBackup](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/SafeFsBackup.ps1#L350-L460) |
| Wrapper and shortcut lifetime outside Scoop | Medium/high: installed runtime artifacts may survive package removal | [RuntimeProfile](https://github.com/Soulringen/aegis-claude/blob/a7dc2a500c2fa3b0346934e431aff1e15afa3799/lib/RuntimeProfile.ps1#L520-L625) |

### Reset is not a reversible cleanup

The reset preview enumerates targets, and confirmation is normally required. The explicit apply path performs removal without further confirmation. It can stop running Claude-related services and processes. It deletes more than device identifiers, including credential files, backups, logs, local session metadata and browser storage. The preserved folders listed in the script do not establish that all sessions, account state or recovery data survive. Its deletion loop is separate from the repair backup mechanism; Restore is not a guarantee of recovering deleted data. Do not use a real profile for testing.

### Repair and restore limitations

RuntimeProfile prepends its directory to the user's PATH and stores the original registry value. Restore writes that snapshot back wholesale instead of merging subsequent changes. A later Scoop install or other PATH modification can therefore be lost. Restore checks post-repair file hashes unless forced, but this file check does not protect the user PATH against later edits.

The time repair enables the NTP client, changes synchronization type, changes the W32Time startup type and starts the service. The state snapshot only records the NTP client setting and synchronization type; the restore routine does not restore the original service startup or running state.

The backup mechanism stores before/after content and SHA-256 values. It includes atomic-write helpers and checks for reparse points, but the reviewed code does not establish a complete, authenticated rollback of all side effects. In particular, backup integrity is not the same as protection from a malicious local actor, and a hash is not encryption.

## Stable release versus current main

The current default branch inspected on 2026-12-13 contains additional code not present in the v2.0.0 tree. The tagged release already has a browser launcher; the distinction is a later dedicated BrowserGuard module and new runtime behavior, not the existence of browser support.

| Feature | v2.0.0 | Inspected main |
|---|---|---|
| Browser launch default | claude.ai | check.aigis.help |
| Dedicated BrowserGuard.ps1 | Absent | Present |
| Dedicated PreflightGuard.ps1 | Absent | Present |
| Automatic classic Desktop installation / MSIX migration | Absent | Present |
| Browser native helper DLL compilation | Absent | Present |

See the [tagged tree](https://github.com/Soulringen/aegis-claude/tree/v2.0.0/lib), [main RuntimeProfile](https://github.com/Soulringen/aegis-claude/blob/main/lib/RuntimeProfile.ps1), and [main BrowserGuard](https://github.com/Soulringen/aegis-claude/blob/main/lib/BrowserGuard.ps1). The latter compiles a C# DLL at runtime and loads it for native window/icon functionality. The main branch also checks Authenticode on the downloaded classic Desktop installer; this check does not certify Aegis itself. Main is moving and these observations must be revalidated at the next release.

## Scoop compatibility

Proposed name: Aegis-Claude; category: Security. No required external dependency is declared upstream beyond the Windows facilities used by the scripts; actual architecture compatibility still needs testing. The archive checksum is verified for the supplied ZIP; no manifest or automatic update configuration is proposed as ready to publish.

- [Claude-Code](../../../bucket/Claude-Code.json) owns the claude.exe shim. RuntimeProfile searches PATH and installs its own claude wrapper in a higher-priority user directory. The effective command can change independently of Scoop; verify resolution after install, update and removal.
- [Claude-Desktop](../../../bucket/Claude-Desktop.json) provisions the official MSIX for all users. The stable release detects MSIX, but runtime isolation is unverified. The later main branch offers removal of the Store package and replacement with the classic installer; this can leave Scoop's recorded package state inconsistent. Do not automate migration in a Scoop hook.
- [Claude-Code-Usage-Monitor](../../../bucket/Claude-Code-Usage-Monitor.json) has no direct conflict established by this review. A reset could still affect the local state it reads.
- Runtime files, backups, browser profiles, shortcuts and registry changes outside the app directory are not automatically governed by Scoop persist or uninstall. Do not remove shared user data or invoke Reset or an unverified Restore from package hooks.

## Outstanding validation

- Archive integrity and source correspondence: completed for the supplied ZIP. VirusTotal: 0/64 detections for the archive, based on the maintainer's screenshot dated 2026-12-13. Dynamic analysis and any separate script-level reports remain outstanding.
- Main, Extras and Versions: recursive repository trees checked on 2026-12-13; no Aegis Claude manifest found. All-bucket search remains incomplete; the scoop.sh JavaScript index was not accessible to the reviewer. Record any counterpart under the bucket comparison convention.
- Use an isolated Windows VM with a snapshot, synthetic settings and no real credentials. Capture file, registry, process and network changes separately for startup, diagnostics, repair, restore and reset. Verify the permissions and contents of backup files using dummy secrets.
- Test Windows PowerShell 5.1 on supported architectures, Scoop install/update/uninstall and purge, shim precedence, MSIX coexistence, and later PATH edits. Check which runtime files and shortcuts survive removal. Verify rollback failures and interruption handling.
- Re-review the entire next release, including new download/install and browser code, rather than inheriting the conclusion for v2.0.0.

**Disposition:** retain the [TODO entry](../../../TODO.md#security). Do not publish a manifest until the outstanding checks and lifecycle decisions are resolved. Neither a clean antivirus report nor successful connectivity checks would establish account eligibility or guarantee protection from restrictions.

[Research index](../README.md)

## Remaining tasks

### Security

- [ ] **Aegis-Claude**: [Soulringen/aegis-claude](https://github.com/Soulringen/aegis-claude) (MIT; Windows PowerShell 5.1 and batch scripts, macOS shell scripts). [Static review on 13 Dec 2026](README.md): stable [v2.0.0](https://github.com/Soulringen/aegis-claude/tree/v2.0.0), commit `a7dc2a500c2fa3b0346934e431aff1e15afa3799`; release has no uploaded binaries. The tagged source ZIP is the candidate, not the moving main branch. Runtime Guard changes the user PATH and creates Claude wrappers/shortcuts outside Scoop (`%LOCALAPPDATA%\AegisClaude`); Restore can overwrite later PATH changes and does not undo the separate destructive identity reset. The reset removes credentials, backups and session metadata, and the time repair changes W32Time. Current main additionally offers MSIX removal and replacement with the classic installer, which conflicts with the bucket's `Claude-Desktop` package. The network checks contact third-party IP/ASN and STUN services. ZIP verified (121,951 bytes, SHA-256 `8db7b191b1c30d1ca50b40edcb8659cea19d66ee1fc8431a49b1155f292b7054`, all 20 normalized Git blob hashes match); [VirusTotal 0/64](https://www.virustotal.com/gui/file/8db7b191b1c30d1ca50b40edcb8659cea19d66ee1fc8431a49b1155f292b7054/detection) on 13 Dec 2026 (maintainer screenshot, supersedes NO_REPORT; not a safety guarantee). Main, Extras and Versions have no matching manifest; all-bucket search incomplete. Before adding: complete other-bucket checks; test in an isolated Windows VM without real credentials, including install/update/uninstall, backup and rollback, CLI shim precedence and MSIX compatibility. Do not apply settings or reset identities from Scoop hooks. No manifest until these questions are settled; no claim that the tool prevents account restrictions.
