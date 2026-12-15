# AnyDesk: release history and free-license session notices

Research date: 15 December 2026. Scope: Windows standard client, historical release identification, licensing behavior and possible Scoop packaging. No runtime reproduction or license bypass is claimed.

## Findings

The exact first build displaying the red in-session notice and five-minute remaining-time warning is not established. Separate the client implementation, the deployment of server-side policy, the persistent license strip, session watermark, pre-connection nag screen and enforced session end. These need not have appeared together.

- **7.1.0 (5 September 2022)** is the leading candidate for the implementation of the new license UI: the vendor records changes to client-side awareness of license restrictions. It does not explicitly say that this exact strip or countdown was introduced.
- **7.1.3 (29 September 2022)** is the earliest explicit reference to a new license banner found in the Windows changelog. It adds purchase/upgrade links to an existing banner. The entry does not establish its appearance, placement, exact wording or countdown length.
- **7.1.5 (7 October 2022)** is the earliest exact build explicitly associated with the red in-session strip AND session duration limits by a contemporary user report located in this search. The report was posted on 19 October. This is strong historical testimony, not a controlled comparison of 7.1.4 and 7.1.5.
- **7.1.6 (13 October 2022)** fixes incorrect display of the license banner in licensed sessions. A same-day community report describes the large red strip with a free-license notice and trial/purchase links. A 21 October discussion describes the strip with a countdown and disconnections. Neither report establishes the five-minute warning specifically.
- **7.1.7 (20 December 2022)** has explicit fixes to free-license banner behavior and session enforcement, including a 30-minute session issue. This does not imply a five-minute total session limit; the screenshot describes remaining time.

Therefore record September–October 2022 as the likely rollout period for this Windows UI, with 7.1.5 as the best directly reported onset, 7.1.3 as the earliest explicit vendor reference, and 7.1.0 as an implementation hypothesis. Do not label any of these the proven first build of the exact five-minute warning.

## Evidence and timeline

| Date | Version / source | Observation and limits |
|---|---|---|
| 18 Dec 2019 | 5.4.2 | Historical executable supplied by maintainer; version resource and hash checked below. |
| 1 Sep 2020 | 6.0.8 | Frequently mentioned in later community discussions. No evidence that it is the definitive last build without restrictions. |
| 8 Dec 2020 | 6.1.0 | Added custom-client connection-count settings; distinct from free-license policy. Fixes CVE-2020-35483. |
| 7 May 2021 | 6.3.0 | Start of 6.3 line. |
| 1 Jul 2021 | [Reddit report](https://www.reddit.com/r/AnyDesk/comments/oblofz) | Connection-delay warnings and one-minute disconnections discussed; precise client build not verified. |
| 20 Jul 2021 | [Reddit report](https://www.reddit.com/r/AnyDesk/comments/oo6ejl) | User describes transition from a 10-second interruption to one-minute session termination. No proof of the later red strip. |
| 29 Oct 2021 | [Professional Use Monitoring statement](https://www.reddit.com/r/AnyDesk/comments/qiid2u) | Public statement distinguishes professional and personal use. |
| 15 Nov 2021 | 7.0.0 | Start of 7.x. |
| 11 Aug 2022 | 7.0.14 | Last 7.0 release listed immediately before 7.1.0 in the official Windows changelog; no conclusion about unlisted builds. |
| 5 Sep 2022 | 7.1.0 | User accounts and improved client handling of license restrictions. |
| 21 Sep 2022 | 7.1.1 | No explicit first-introduction notice found. |
| 28 Sep 2022 | 7.1.2 | Fixes lingering session watermark; watermark is not necessarily the red strip. |
| 29 Sep 2022 | 7.1.3 | New banner receives purchase/upgrade links. |
| 3 Oct 2022 | 7.1.4 | No explicit introduction statement found. |
| 7 Oct 2022 | 7.1.5 | Identified as onset by Kalief on Tweakers, 19 Oct 2022. Vendor entry itself does not announce this. |
| 13 Oct 2022 | 7.1.6 | Fixes license banner showing in licensed sessions. |
| 13 Oct 2022 | [Reddit report](https://www.reddit.com/r/AnyDesk/comments/y2s4s6/red_bar_free_license_please_get_a_trial_license/) | User describes red strip after moving to version 7 from earlier versions, no exact patch level. |
| 19 Oct 2022 | [Tweakers, Kalief comment](https://tweakers.net/downloads/62104/anydesk-716.html) | Explicitly attributes red strip and session duration limit to 7.1.5. Other users acknowledge the issue. |
| 21 Oct 2022 | [Reddit discussion](https://www.reddit.com/r/AnyDesk/comments/ya12s0/now_anydesk_is_going_to_make_us_suffer_with_this/) | Users report countdown and forced disconnections, and conflicting behavior on 7.0.10. Exact enforcement conditions and five-minute wording unknown. |
| 20 Dec 2022 | 7.1.7 | Free-license banner, watermark, license restrictions and session duration fixes. |
| 24 Mar 2023 | 7.1.9 | Historical changelog copy mentions an incorrect remaining-seconds display: [Freeware-base](https://www.freeware-base.de/internet/sonstiges/anydesk). Treat as secondary evidence. |
| 28 Jun 2023 | 7.1.13 | Banner removed from incoming-only custom clients. Not a general removal. |
| 15 Aug 2023 | [Linux 6.3.0 discussion](https://www.reddit.com/r/AnyDesk/comments/15ronyu) | Reports red strip and timeouts on Linux; Linux version numbers and dates cannot be mapped directly to Windows 6.3.0. |
| 4 Apr 2024 | [Vendor network discontinuation](https://support.anydesk.com/discontinuation-of-older-anydesk-versions) | Windows builds below 5.0.0 no longer connect to vendor network. This is a separate compatibility policy. |

Primary release-date and change source: [AnyDesk Windows changelog](https://anydesk.com/en/changelog/windows). Vendor's earliest explicit banner reference in the search is in the 7.1.3 entry. The first client implementation and activation dates remain different questions.

## Maintainer-supplied evidence

The screenshot supplied on 15 Dec 2026 displays a red strip with the text `Free license (non-professional use). Start trial license or buy. Session will be closed in 5 min...`. It has no visible client version or date of original capture. The maintainer says they routinely upgraded to the newest version and cannot identify the original appearance date. The screenshot is not published here.

The saved [NNM-Club thread](https://nnmclub.to/forum/viewtopic.php?t=1880441), captured 15 Dec 2026, contains references to 5.5.3 (suggested as a historical version), 6.0.8 (claimed to be the last unrestricted version), 7.0.15 (reported as working for four years) and the thread's subject, 9.7.9. These are forum statements, not vendor guarantees. 7.0.15 was not independently established as a public Windows release in this review; do not silently substitute 7.0.14. A filename or recollection alone is not a version check.

The maintainer also supplied an executable named `AnyDesk (ban bypass).exe`, reportedly obtained from Archive.org. Its SHA-256 was independently recomputed for this note; PE type and UTF-16 version-resource strings were checked without execution:

| Property | Value |
|---|---|
| File version string | 5.4.2.0 |
| Company name string | philandro Software GmbH |
| PE type | PE32, Intel i386 |
| Size | 3,153,872 bytes |
| SHA-256 | `b9ad79eaf7a4133f95f24c3b9d976c72f34264dc5c99030f0e57992cb5621f78` |

The exact Archive.org item URL is unknown. A previous conversation reported matching embedded Authenticode digests and historical Chocolatey checksum; these checks were not independently repeated in this pass. The name is not evidence of modification or of bypass functionality. Certificate chain, timestamp trust, revocation and VirusTotal verdict remain unverified here. No uploaded executable or screenshot is redistributed.

## Security and licensing

[NVD CVE-2020-35483](https://nvd.nist.gov/vuln/detail/CVE-2020-35483) identifies a local DLL-loading issue in Windows portable builds from 5.4.2 up to but excluding 6.1.0, CVSS 3.1 7.8. The issue requires attacker write access to the application directory. See also [OpenCVE record](https://app.opencve.io/cve/CVE-2020-35483). The correction in 6.1.0 does not make that historical release generally secure. No connection between the CVE and license enforcement is demonstrated.

The vendor's [personal/professional use policy](https://anydesk.com/en/professional-use) requires a license for work-related use. A historical client does not grant commercial-use rights. For misclassified personal use the vendor offers a [fair-use request](https://anydesk.com/en/whitelist-request). The conflicting historical observations and account-specific fair-use process are reasons not to infer the server policy from client version alone. No binary patching, identity resetting or circumvention is proposed.

## Packaging research plan

The bucket already lists AnyDesk in TODO, with a choice between portable mode and a separate unattended-access service package. No manifest exists in the retrieved AnyDesk search results; that search is not an exhaustive tree inventory. Do not add a package until original sources, license, checksums, security and conflict handling are established.

| Candidate | Scope / status |
|---|---|
| AnyDesk-1 through AnyDesk-4 | Historical archive candidates only; final patch levels not verified. |
| AnyDesk-5 | Investigate latest 5.x and historical 5.4.2 / 5.5.3. |
| AnyDesk-6 | Investigate latest 6.x and 6.0.8 / 6.1.0; older restriction reports do not establish patch-level onset. |
| AnyDesk-7 | Investigate 7.0 and 7.1 history; prioritize official documentation of UI transition. 7.0.15 remains unverified. |
| AnyDesk-8 | Investigate latest 8.x, including 8.0.8 as a historical candidate; review security advisories. |
| AnyDesk-9 | Current major line; historical 9.7.9 is the supplied thread subject. Official versions page listed Windows 9.8.5 at review. |
| AnyDesk | Alias to newest major only if separate major packages are approved and safe to maintain. |

If multiple minor lines are retained, apply the repository's hierarchical alias convention. Never publish a version-qualified alias that can silently resolve to a different patch when the name implies an exact version. Legacy versions are archival research, not a recommendation to downgrade or avoid license requirements. The [official versions page](https://www.anydesk.com/en/downloads/versions) does not currently list the historical Windows builds examined here; third-party archives are not automatically trusted.

Outstanding work: seek a vendor statement or contemporaneous versioned screenshot identifying the exact UI and remaining-time message; request official confirmation of the original release and policy rollout; obtain verifiable original historical artifacts for archival inspection; confirm signature and security advisories, official distribution rights and supported platforms. For any proposed package follow the bucket skill: compare other buckets, check direct sources, architecture, hashes, TLS, VirusTotal, file associations, AppData and service ownership, conflict handling and supported Windows installation/uninstallation. No executable downloads, Windows sessions, source-code inspection of the proprietary implementation, or live enforcement tests were performed for this note.

[Research index](README.md) · [TODO](../../TODO.md)
