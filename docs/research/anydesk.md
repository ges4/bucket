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

## Earlier professional-use monitoring: Windows 6.x (2020–2021)

The 2022 red in-session strip is distinct from the earlier professional-use warnings and forced disconnections. A [21 June 2021 Reddit thread](https://www.reddit.com/r/AnyDesk/comments/o53pkx/) reports a ten-second commercial-use warning despite no client update; this is evidence consistent with policy activation independently of a new release, not proof of the server implementation. The search-index excerpt was available in this follow-up, but the full thread could not be reopened. The July 2021 disconnection reports already listed above predate the 7.1 series; the full 20 July thread was not accessible on this follow-up either.

On 29 October 2021, [AnyDesk's official Professional Use Monitoring statement](https://www.reddit.com/r/AnyDesk/comments/qiid2u/) acknowledged feedback about incorrect professional-use classifications over the preceding months and described improvements to its whitelisting process. This confirms monitoring and false positives by that date, not the first release carrying the mechanism. The statement was reopened and checked in this follow-up.

On 15 November 2021, 14:28, Alexxx_Sh reported in [Mista forum thread 873729, post 122](https://forum.mista.ru/topic/873729) that warnings and a 15-second countdown had ceased after changing from a client identified only as 6.3 to 6.0.8. The author speculated that checking was introduced above 6.1. This was an uncontrolled observation, with no exact 6.3 patch number, no evidence of the red strip, and no proof of the first implementation. The report also mentions another configuration change, so the client version alone cannot be isolated as the cause. The original post was reopened and checked.

### Windows release and evidence matrix

Dates below are from the [official Windows changelog](https://anydesk.com/en/changelog/windows), rechecked on 15 December 2026. A release current when a report was written is not necessarily the release used by its author.

| Windows version | Release date | Historical evidence of free-license enforcement |
|---|---|---|
| 6.0.8 | 1 Sep 2020 | Later reports of absent warnings; not proof of unrestricted operation. |
| 6.1.0 | 8 Dec 2020 | Custom-client session count and idle-disconnect options documented; no explicit free-license onset. |
| 6.1.4 | 21 Jan 2021 | Patch-level onset unknown. |
| 6.1.5 | 27 Jan 2021 | Patch-level onset unknown. |
| 6.2.1 | 12 Feb 2021 | Patch-level onset unknown. |
| 6.2.2 | 18 Feb 2021 | Patch-level onset unknown. |
| 6.2.3 | 8 Mar 2021 | Patch-level onset unknown. |
| 6.3.0 | 7 May 2021 | Patch-level onset unknown. |
| 6.3.1 | 18 May 2021 | Patch-level onset unknown. |
| 6.3.2 | 17 Jun 2021 | Latest listed release at the time of the June and July reports; their actual builds are unverified. |
| 6.3.3 | 7 Sep 2021 | Latest listed release at the time of the 29 October vendor statement; the statement is not specific to this build. |
| 6.3.4 | Not listed | The current Windows changelog jumps from 6.3.3 to 6.3.5; existence and behavior of a public 6.3.4 release are not established. |
| 6.3.5 | 8 Nov 2021 | Latest listed 6.3 release at the time of post 122; the poster did not specify a patch number. |

**Conclusion:** 6.1.0–6.3.2 is a provisional historical investigation range, not a proven introduction interval: even its lower bound is unverified. The June/July 2021 reports, October statement and November 6.3 report establish an earlier enforcement history, not separate confirmation for 6.3.3, 6.3.4 and 6.3.5. Keep the 7.1.x visual-notice timeline separate. Neither an exact first enforcing build nor the last unrestricted build has been demonstrated. Seek dated, versioned screenshots and vendor documentation; do not infer current license behavior from the absence of an old warning. No client execution or new binary analysis was performed for this follow-up.

## Contractual change in June 2021: primary evidence

The [vendor's terms archive](https://anydesk.com/en/terms) provides three historical English PDFs. All three were reopened via the archive links on 15 December 2026; the relevant page images and extracted text were checked, not just search snippets.

| Edition | Location | Scope of section B.2.1 |
|---|---|---|
| [2014](https://download.anydesk.com/docs/legal/archive/2014_AGB_EN.pdf) | Printed p. 11/18 | Both consumers under German Civil Code (BGB) section 13 and entrepreneurs under section 14. |
| [22 February 2021](https://download.anydesk.com/docs/legal/archive/2021-02-22_AGB_EN.pdf) | Printed p. 10/12 | Both groups, for the Essentials and Free offers. |
| [14 June 2021](https://download.anydesk.com/docs/legal/archive/2021-06-14_AGB_EN.pdf) | Printed p. 10/12 | Free is addressed exclusively to consumers under section 13; entrepreneurs are no longer included in this clause. |

The February and June editions both retain B.2.4, which reserves the ability to change or discontinue the free service and does not guarantee a fixed service scope. The 2014 edition also reserves discontinuation rights. The earlier wording therefore does not establish unlimited commercial-use rights or a permanent entitlement. The June document's edition date is not necessarily the effective date for every existing customer, nor evidence of the date a server rule or client code changed.

The 14 June 2021 revision precedes Windows 6.3.2 (17 June) by three days and the 21 June Reddit report by seven days. The July 20 report describes a change from a ten-second nag to a one-minute disconnect. This temporal association makes June 2021 a particularly important period in the enforcement history, with 6.3.2 the latest listed release at the time, not an established first enforcing build. The number of affected users and exact rollout date remain unquantified.

The preceding search pass retrieved June and July Reddit comments attributed to AnyDesk representatives (22 June: incorrect commercial classification; 22 July: periodic commercial-use screening). On this follow-up direct access to both full threads failed again; the indexed titles and July original post were recovered, but the representative comments were not independently rechecked. Retain the attribution as provisional pending complete captures, not a verbatim vendor quotation. The October 2021 official statement remains separate corroboration.

### Later visual notice evidence

- The [21 October 2022 discussion](https://www.reddit.com/r/AnyDesk/comments/ya12s0/now_anydesk_is_going_to_make_us_suffer_with_this/) contains conflicting reports about 7.0.10, according to the preceding search pass. This does not establish the exact build, rollout conditions or absence of the strip before 7.1.5.
- [Sparisoma Viridi, 23 August 2025](https://medium.com/@6unpnp/certain-version-of-anydesk-37b04f0532a1), explicitly identifies Windows 9.5.4 and describes a remaining-session-time notice in a section headed as a reproduction of the five-minute notification. The text was reopened on this follow-up; embedded screenshot pixels were not independently inspected. This is a versioned historical report, not proof of first appearance.
- [4PDA, thread 804625, offset 1340](https://4pda.to/forum/index.php?showtopic=804625&st=1340): indexed snippets around 1 November 2022 mention Windows 7.0.14, Android 6.4.0 and time limits. Full page access failed, so the authors, exact connection direction and whether the statements describe the same installation are unverified. Do not equate Android and Windows builds.

### Outstanding source captures

Request public page captures (HTML or browser SingleFile, including visible dates and comments) of the [21 June thread](https://www.reddit.com/r/AnyDesk/comments/o53pkx/), [20 July thread](https://www.reddit.com/r/AnyDesk/comments/oo6ejl/), [linked Screencast](https://www.screencast.com/t/8UoibpEx) and the [4PDA page](https://4pda.to/forum/index.php?showtopic=804625&st=1340). The 4PDA offset is a relevant newly located candidate, not a verified exact URL from the preceding inaccessible-page report. Capture the page, not forum executable attachments; redact personal account data before sharing. All three legal PDFs are accessible via the vendor archive, although two direct URL opens initially failed. No Windows execution, binary inspection or license enforcement test was performed in this follow-up.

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
| AnyDesk-6 | Investigate the 6.x release history and early professional-use monitoring; see the Windows release and evidence matrix above. Patch-level onset remains unverified. |
| AnyDesk-7 | Investigate 7.0 and 7.1 history; prioritize official documentation of UI transition. 7.0.15 remains unverified. |
| AnyDesk-8 | Investigate latest 8.x, including 8.0.8 as a historical candidate; review security advisories. |
| AnyDesk-9 | Current major line; historical 9.7.9 is the supplied thread subject. Official versions page listed Windows 9.8.5 at review. |
| AnyDesk | Alias to newest major only if separate major packages are approved and safe to maintain. |

If multiple minor lines are retained, apply the repository's hierarchical alias convention. Never publish a version-qualified alias that can silently resolve to a different patch when the name implies an exact version. Legacy versions are archival research, not a recommendation to downgrade or avoid license requirements. The [official versions page](https://www.anydesk.com/en/downloads/versions) does not currently list the historical Windows builds examined here; third-party archives are not automatically trusted.

Outstanding work: seek a vendor statement or contemporaneous versioned screenshot identifying the exact UI and remaining-time message; request official confirmation of the original release and policy rollout; obtain verifiable original historical artifacts for archival inspection; confirm signature and security advisories, official distribution rights and supported platforms. For any proposed package follow the bucket skill: compare other buckets, check direct sources, architecture, hashes, TLS, VirusTotal, file associations, AppData and service ownership, conflict handling and supported Windows installation/uninstallation. No executable downloads, Windows sessions, source-code inspection of the proprietary implementation, or live enforcement tests were performed for this note.

[Research index](README.md) · [TODO](../../TODO.md)
