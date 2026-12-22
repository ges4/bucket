# Battlelog Web Plugins

Research status: preliminary binary inventory, 2026-12-22. No manifest or binary redistribution is proposed until the source and lifecycle gates are satisfied.

## Binary evidence

Three supplied installers were inspected without execution. File type and hashes were recomputed locally: all are PE32 i386 NSIS self-extracting installers.

| Filename | Bytes | SHA256 |
| --- | ---: | --- |
| battlelog-web-plugins_2.6.2_154.exe | 1534736 | d74ed17d3dc7b816076c50f1940b5c349e4e6e73d5039ebec5f85a8448f572e8 |
| battlelog-web-plugins_2.7.0_160_R2.exe | 1640200 | e96f1711246c397b30b5e7b82414fcea420c8f585ba094a7e0c15606e42dcbf9 |
| battlelog-web-plugins_2.7.1_162.exe | 1640768 | 756cda2c67850cf7f5ae314b677af573fd1c57271b35a9a822fae14048001a88 |

MD5 values in the same order: `63ad40795fef4deaad4283e081c11f6f`, `3098aa9190ab9fc1b5776bdc88076453`, `80cda2fcf0165b9b2eabb1dddfa3601a`.

Earlier preliminary research reported Electronic Arts signing certificates, VeriSign issuance and Symantec timestamping. Certificate chain, timestamp validity and revocation remain to be verified. The 2.7.1 MD5 reportedly matches a historical herdProtect record; this is a lead, not independently reproduced source verification. Current VirusTotal verdicts are unknown.

## Historical source leads

- [Battlelog](https://battlelog.battlefield.com/)
- Historical CDN hostnames reported in preliminary research: `eaassets-a.akamaihd.net`, `battlelog-cdn.battlefield.com`.
- [Internet Archive](https://web.archive.org/): recover exact historical download URLs and captures.
- Reported additional builds: 2.4.0-141, 2.5.1-149, 2.6.2-157 and 2.7.0-160. These are unverified leads; the ordinary 160 build reportedly differs from R2.
- 2.7.1-162 is the latest candidate, not a confirmed final upstream release.

## Packaging proposal

Candidate name: `Battlelog-Web-Plugins`. Proprietary legacy browser integration. Historical component names include BFWS.exe, ChromeHelper.exe, helper.exe, helperx64.exe, npbattlelog.dll, npbattlelogx64.dll, launcher-162.dll and launcherx64-162.dll; confirm against the installer payload. NPAPI support in modern browsers is absent; verify whether any supported Battlelog launch path still requires the package.

Prefer native unattended installation only if registration requires it. Test NSIS /S for installation and removal, machine-wide registry ownership, elevation requirements, external-install conflicts, and cleanup. Do not silently adopt existing installations. No executable shim is proposed; resolve shortcut conventions for a non-interactive plugin. Fixed version tracking may be appropriate if upstream is discontinued; document the evidence and exception. Do not redistribute proprietary binaries without permission.

## Remaining tasks

- [ ] Recover exact official and archived URLs, verify downloaded bytes against the inventory, and establish final release status.
- [ ] Recover missing historical builds and distinguish R2 from ordinary build 160.
- [ ] Verify Authenticode signatures and timestamps on Windows.
- [ ] Retrieve current VirusTotal reports by exact SHA256 for all three installers and any additional builds.
- [ ] Inspect NSIS payload and registration behavior; identify supported browsers, games and Windows versions.
- [ ] Search existing Scoop buckets and record comparison.
- [ ] Establish licence and distribution terms.
- [ ] Test unattended installation, upgrade and removal in an isolated Windows VM, including external-install conflict checks.
- [ ] Prepare manifest and package documentation only after source and lifecycle gates are met.
