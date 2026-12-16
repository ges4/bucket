# AnyDesk: release history and free-license session notices

Research date: 15 December 2026. Scope: Windows standard client, historical release identification, licensing behavior and possible Scoop packaging. No runtime reproduction or license bypass is claimed.

## Findings

The exact first build displaying the red in-session notice and five-minute remaining-time warning is not established. Separate the client implementation, the deployment of server-side policy, the persistent license strip, session watermark, pre-connection nag screen and enforced session end. These need not have appeared together.

- **7.1.0 (5 September 2022)** is the leading candidate for the implementation of the new license UI: the vendor records changes to client-side awareness of license restrictions. It does not explicitly say that this exact strip or countdown was introduced.
- **7.1.3 (29 September 2022)** is the earliest explicit reference to a new license banner found in the Windows changelog. It adds purchase/upgrade links to an existing banner. The entry does not establish its appearance, placement, exact wording or countdown length.
- **7.1.5 (7 October 2022)** is the build explicitly identified as the onset of the red in-session strip and session duration limits in the 19 October contemporary report. A later discussion reports conflicting behavior on 7.0.10; 7.1.5 is not a proven minimum build. The report was posted on 19 October. This is strong historical testimony, not a controlled comparison of 7.1.4 and 7.1.5.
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

The 2022 red in-session strip is distinct from the earlier professional-use warnings and reported forced disconnections. The [21 June 2021 Reddit thread](https://www.reddit.com/r/AnyDesk/comments/o53pkx/) and [20 July 2021 thread](https://www.reddit.com/r/AnyDesk/comments/oo6ejl/) were initially only partly accessible. The maintainer subsequently supplied full visible SingleFile captures, resolving the earlier source-access problem. The June author identifies 6.0.8 on the remote server, but later locates the warning on the controlling PC of unspecified version. An undated edit describes a ten-second commercial-use countdown. See the recovered evidence section below; the post creation date cannot independently date every edit.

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

The June and July support comments have now been verified in the maintainer's saved HTML, including their timestamps, account name and AnyDesk flair. On 22 June support suggested a false-positive classification; on 22 July it described periodic screening; on 23 July it denied blocking sessions. These are attributed public statements, not independent verification of the technical implementation. The October 2021 official statement remains separate corroboration.

### Later visual notice evidence

- The [21 October 2022 discussion](https://www.reddit.com/r/AnyDesk/comments/ya12s0/now_anydesk_is_going_to_make_us_suffer_with_this/) contains conflicting reports about 7.0.10, according to the preceding search pass. This does not establish the exact build, rollout conditions or absence of the strip before 7.1.5.
- [Sparisoma Viridi, 23 August 2025](https://medium.com/@6unpnp/certain-version-of-anydesk-37b04f0532a1), explicitly identifies Windows 9.5.4 and describes a remaining-session-time notice in a section headed as a reproduction of the five-minute notification. The text was reopened on this follow-up; embedded screenshot pixels were not independently inspected. This is a versioned historical report, not proof of first appearance.
- [4PDA, thread 804625, offset 1340](https://4pda.to/forum/index.php?showtopic=804625&st=1340): the maintainer's saved page now resolves the authors and post IDs. A user reporting five-second access subsequently identifies file version 7.0.7.0; another reports successful use of Windows 7.0.14 and Android 6.4.0. See the recovered evidence section below. The opposite endpoint and exact UI remain unknown.

### Source capture status

All four requested sources were supplied by the maintainer and inspected locally. The initial scripted retrieval returned HTTP 200 with a Reddit shell, HTTP 403 for 4PDA and Screencast metadata rather than image pixels. Browser SingleFile captures and the separately downloaded PNG resolved those content gaps. All three legal PDFs were accessible via the vendor archive in the preceding pass. No raw HTML, account data, signed media URL, executable attachment or screenshot is redistributed here.

## Recovered historical sources: June 2021 to November 2022

The maintainer supplied three SingleFile HTML captures saved 16 December 2026 Moscow time (15 December UTC) and the original Screencast PNG. The HTML was parsed locally without executing page scripts; dates, author names, post identifiers and text were checked against the captured markup. Reddit timestamps below are UTC; 4PDA dates/times are displayed forum times, with no independently verified timezone. These are preserved public reports, not controlled client tests.

### June 2021: advertisement, detection and 6.0.8

- [gleep52, 21 June 2021, 19:46 UTC](https://old.reddit.com/r/AnyDesk/comments/o53pkx/): remote Windows Server 2019 instance identified as 6.0.8 with automatic updates disabled. An edit locates the advertisement on the controlling PC instead, with no version given for that PC. A later edit reports a ten-second full-window commercial-use countdown; edit chronology is not established by the original post timestamp. This does not demonstrate that 6.0.8 itself rendered the warning, nor that it was immune.
- [AnyDeskSupport, 22 June](https://old.reddit.com/r/AnyDesk/comments/o53pkx/_/h2mqwf6/): acknowledges possible incorrect professional-use detection and offers to remove the classification. [24 June follow-up](https://old.reddit.com/r/AnyDesk/comments/o53pkx/_/h2wpjcl/) says the user should have been removed from the detection list; [the user reports another pop-up](https://old.reddit.com/r/AnyDesk/comments/o53pkx/_/h2wsiir/) the same day.
- [bilago, 14 July](https://old.reddit.com/r/AnyDesk/comments/o53pkx/_/h54hbld/): reports the advertisement covering the session window less than five minutes after connection. This comment belongs to the June thread, not the July 20 thread. Time until an overlay is not a five-minute remaining-session countdown.

The recovered [Screencast image](https://app.screencast.com/EN6zkqN4DN2lc), linked in the June thread via [its old address](https://www.screencast.com/t/8UoibpEx), is a 625 x 500 PNG, 236,501 bytes. Locally recomputed SHA-256: `10ea42e9fac773964238683c5f776c5e400f9af4abb86436703e8a47d89fa9d0`. Size agrees with the previously recovered metadata. That metadata associates the publication with 21 June 2021 and a later upload/migration date; it is not an authenticated original capture timestamp. The image shows a business-license advertisement with a 15% discount and close control. It contains neither the red in-session strip, a countdown, a visible running client version nor proof of a forced disconnection. It documents the earlier advertisement design, not the exact UI under investigation.

### July 2021: enforcement reports and vendor denial

| Date | Captured source | Observation |
|---|---|---|
| 20 Jul | [doomandgloom4u, original post](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/) | Reports transition from a ten-second nag to disconnection after one minute. The five-minute comparison in this post refers to TeamViewer, not AnyDesk. |
| 21 Jul | [Mocji1](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/_/h5xymnk/) | Reports hours-long sessions on the latest version; no exact build provided. |
| 22 Jul | [AnyDeskSupport](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/_/h64k4ep/) | Describes periodic commercial-use screening and possible removal from its detection list. |
| 23 Jul | [AnyDeskSupport](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/_/h692cge/) | Explicitly denies blocking sessions and suggests the messages could be closed. |
| 24 Jul | [doomandgloom4u](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/_/h6dsvr5/) | Disputes the denial, reports repeated 60-second interruptions, claims video evidence and says the disconnections have now ceased without having supplied an ID. The video itself was not supplied. |
| 25 Jul | [TX_Byte](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/_/h6g72m0/) | Reports disappearance of countdowns, nags and disconnections/freezes after contacting support. |
| 13 Oct | [AnarchicAsylum](https://old.reddit.com/r/AnyDesk/comments/oo6ejl/_/hgh61df/) | Reports a usage notice referring to more than 25 hours. |

The vendor denial and user reports conflict. The comments are consistent with classification-dependent behavior, including changes without a reported client update, but do not prove the implementation or that a disconnect was an intended policy rather than a defect. The accounts' claimed evidence and exact binary versions were not independently verified.

### 1 November 2022: explicit Windows 7.0.7 report

The saved [4PDA discussion](https://4pda.to/forum/index.php?showtopic=804625&st=1340) identifies the following separate observations on the same day.

| Post | Author | Observation |
|---|---|---|
| [#1350](https://4pda.to/forum/index.php?act=findpost&pid=118378922) | andy_22 | Reports commercial-use notice and access for five seconds. |
| [#1351](https://4pda.to/forum/index.php?act=findpost&pid=118379210) | -batonchik- | Reports successful use on five PCs and a smartphone for about four months without paying. |
| [#1352](https://4pda.to/forum/index.php?act=findpost&pid=118380111) | andy_22 | Says previously successful use has changed and access is now severely limited. |
| [#1353](https://4pda.to/forum/index.php?act=findpost&pid=118382858) | -batonchik- | Identifies Windows 7.0.14 on PCs and Android 6.4.0 on the phone. |
| [#1354](https://4pda.to/forum/index.php?act=findpost&pid=118383084) | -batonchik- | Relays complaints about newer versions disconnecting every 15 minutes; not a controlled observation of their own stated 7.0.14 installation. |
| [#1356](https://4pda.to/forum/index.php?act=findpost&pid=118383518) | andy_22 | Identifies file version 7.0.7.0 and product version 7.0. |

The complainant's reported version 7.0.7.0 is a concrete pre-7.1 Windows build associated with a restriction in November 2022. The other endpoint, exact notice design and whether the installed executable was original remain unknown. The report does not establish that restrictions existed on 7.0.7's original release date or that it contained the specific red strip. The successful 7.0.14 report does not guarantee absence of restrictions for other users.

### Revised interpretation

The June 2021 contractual revision, contemporaneous advertisement, support's classification statements and November 2022 report for 7.0.7 support separating client capabilities from activation and classification policy. A single universally applicable last unrestricted Windows version may not exist. Keep 6.3.2 as the latest listed build at the time of the June 2021 complaints, 7.1.3 as the earliest located explicit changelog reference to the new license banner, 7.1.5 as a reported onset of the red strip, and 9.5.4 as a later versioned report of the five-minute notice. None establishes the exact first build of the five-minute warning. No client execution, binary comparison, or present-day enforcement test was performed.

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

## Archived Windows executables: provenance and static inspection

Follow-up on 16 December 2026: the maintainer supplied a Wayback CDX index, Windows download/verification transcript and two ZIP archives containing the recovered collection. The [CDX query](https://web.archive.org/cdx/search/cdx?url=download.anydesk.com%2FAnyDesk.exe&from=2019&to=2025&output=json&filter=statuscode%3A200&collapse=digest) returned 109 records with 89 distinct digest values. The dates span January 2019 to December 2025; repeated digests remain in the returned index despite the collapse parameter. CDX `length` is the archived record length, not the executable byte count. A capture date is not a release date or a guarantee of which version it contains.

### Provenance and verification scope

- CDX JSON SHA-256: `d893ee0da90e1f096c75b81291e776d1aa54b368727e004b8b02e919cc178d42`.
- First ZIP SHA-256: `cddb1dda1f15b50079042df9323ad15d2f7a0e67fd080423e105f289ab9cfa23`; second ZIP SHA-256: `f0335bc2bb9c628e3d13b6f3c33fdb5ee75f3ce1620c9b1eaa2e472865cc085e`.
- The first ZIP contains 11 executables and the original collector CSV for those 11. The second contains the remaining eight executables without an additional Windows CSV. Both ZIPs pass CRC verification. SHA-1 was independently recomputed for all 19 executables and encoded as Base32; all match the respective CDX digest. The first 11 SHA-256 values match the original Windows CSV; all 19 match the generated static-analysis CSV on a further local recheck.
- Generated `AnyDesk-Static-Analysis.csv` SHA-256: `77fb3227e4b342cafe0b360b958fbc244df52052ca3b7423b45978d2eab344c4`. It records the version, capture timestamp, size, SHA-256, Base32 SHA-1, CDX match, PE architecture, section names, entropy, resource counts, literal hits and certificate-table size. Neither archive nor CSV is republished here.
- The maintainer's Windows transcript reports Authenticode `Valid` for all 19. The original CSV also identifies philandro Software GmbH for the first 11. Local inspection confirms a nonempty certificate table for all specimens; this is not a separate signature-chain, timestamp-trust or revocation verification.
- The recovered 5.4.2.0 executable from 21 December 2019 is byte-for-byte identical to the earlier maintainer-supplied executable. This establishes a match with the archived official download URL; the filename assigned to the earlier copy has no evidentiary value for licensing behavior.

### All 19 locally verified specimens

The version column uses the four-component numerical PE file version (`VS_FIXEDFILEINFO`); the Windows collector's human-readable `FileVersion` strings for some builds omit the final zero. Capture timestamps are UTC. Sizes, hashes and raw `.data` section entropy come from local static analysis. Links identify the selected archived official URL captures, not current vendor downloads or a recommendation to install legacy software.

| Fixed file version | Capture timestamp (UTC) | Bytes | SHA-256 | Data entropy (bits/byte) |
|---|---|---:|---|---:|
| 5.4.2.0 | [20191221001349](https://web.archive.org/web/20191221001349id_/https://download.anydesk.com/AnyDesk.exe) | 3,153,872 | `b9ad79eaf7a4133f95f24c3b9d976c72f34264dc5c99030f0e57992cb5621f78` | 7.999940 |
| 6.0.8.0 | [20200904143608](https://web.archive.org/web/20200904143608id_/https://download.anydesk.com/AnyDesk.exe) | 3,670,480 | `fb8fb89b5f56ce2acd9668021a470a18b7898808750800861151e908d5b1a20e` | 7.999953 |
| 6.1.0.0 | [20201211005308](https://web.archive.org/web/20201211005308id_/https://download.anydesk.com/AnyDesk.exe) | 3,706,832 | `8d7a66b358a2aa010b3eca61f1881daa0a3a480b620cf1704361ce956f5b3a08` | 7.999955 |
| 6.1.5.0 | [20210127153552](https://web.archive.org/web/20210127153552id_/https://download.anydesk.com/AnyDesk.exe) | 3,713,760 | `ea08e06199e45a123b8930664a7a63197068e4c6655e91bca7b79f72faab37ba` | 7.999949 |
| 6.2.1.0 | [20210213125013](https://web.archive.org/web/20210213125013id_/https://download.anydesk.com/AnyDesk.exe) | 3,720,416 | `a036ca1adc7f96d01e028f4eeae4162cda3e01deff3c48ac46134c0e784680be` | 7.999953 |
| 6.2.2.0 | [20210218195042](https://web.archive.org/web/20210218195042id_/https://download.anydesk.com/AnyDesk.exe) | 3,720,920 | `39ba5236a2afa04fd27d87daa9e43ef1e943025d59a45e24dbcfc28d3d145fdb` | 7.999943 |
| 6.2.3.0 | [20210309130651](https://web.archive.org/web/20210309130651id_/https://download.anydesk.com/AnyDesk.exe) | 3,743,464 | `1c702e234542e2bb53e45211cc3ae4426a5088de9510dae58a9ff8b7a65e294f` | 7.999950 |
| 6.3.0.0 | [20210507195048](https://web.archive.org/web/20210507195048id_/https://download.anydesk.com/AnyDesk.exe) | 3,761,896 | `a2e447f3cb8265e7365922a41c4489a757e5079b5203d97ff4a3597fcd9a6a88` | 7.999950 |
| 6.3.1.0 | [20210603041513](https://web.archive.org/web/20210603041513id_/http://download.anydesk.com/AnyDesk.exe) | 3,763,944 | `4857b57e94a509a0cedd1f9fe38b0807d5dd2727012fe6c06c40413a45275c13` | 7.999952 |
| 6.3.2.0 | [20210618122825](https://web.archive.org/web/20210618122825id_/https://download.anydesk.com/AnyDesk.exe) | 3,765,992 | `8f09c538fc587b882eecd9cfb869c363581c2c646d8c32a2f7c1ff3763dcb4e7` | 7.999946 |
| 6.3.3.0 | [20210907225332](https://web.archive.org/web/20210907225332id_/https://download.anydesk.com/AnyDesk.exe) | 3,766,512 | `4a9dde3979c2343c024c6eeeddff7639be301826dd637c006074e04a1e4e9fe7` | 7.999960 |
| 6.3.5.0 | [20211109071956](https://web.archive.org/web/20211109071956id_/https://download.anydesk.com/AnyDesk.exe) | 3,766,512 | `36d9e08b2f2599e2886f2959d3ef4171ceebe8e3435b07905d21d6ca8cc7744b` | 7.999954 |
| 7.0.7.0 | [20220324233816](https://web.archive.org/web/20220324233816id_/https://download.anydesk.com/AnyDesk.exe) | 3,829,888 | `af61905129f377f5934b3bbf787e8d2417901858bb028f40f02200e985ee62f6` | 7.999950 |
| 7.0.10.0 | [20220604095251](https://web.archive.org/web/20220604095251id_/https://download.anydesk.com/AnyDesk.exe) | 3,847,864 | `d7b9f1141c649c08254a4978f98211a5ab3b10591693fcf271409e36beae2933` | 7.999947 |
| 7.0.14.0 | [20220922045937](https://web.archive.org/web/20220922045937id_/https://download.anydesk.com/AnyDesk.exe) | 3,853,384 | `109b03ffc45231e5a4c8805a10926492890f7b568f8a93abe1fa495b4bd42975` | 7.999952 |
| 7.1.3.0 | [20221003184021](https://web.archive.org/web/20221003184021id_/https://download.anydesk.com/AnyDesk.exe) | 3,985,472 | `cd3ac89e91ee242560e4f30763ddf79b6a93cf68b7480ffe8e22b8c5487ae53e` | 7.999961 |
| 7.1.5.0 | [20221009191951](https://web.archive.org/web/20221009191951id_/https://download.anydesk.com/AnyDesk.exe) | 3,987,016 | `94fe42af4a67ed5be45bd7913d8a8aebc4e35afddd5675d01bd37df8e9b399ae` | 7.999955 |
| 7.1.6.0 | [20221019033335](https://web.archive.org/web/20221019033335id_/https://download.anydesk.com/AnyDesk.exe) | 3,999,808 | `0f4bf8506a2560c568b9815124dfc43a11c561ed611829df841ec7aba8302359` | 7.999952 |
| 9.5.4.0 | [20250513144120](https://web.archive.org/web/20250513144120id_/https://download.anydesk.com/AnyDesk.exe) | 7,775,040 | `9303b671778422754bcf8fc97cd99f9f19173473ff515a6956bc61bc1de84389` | 7.999975 |

Earlier retrieved Chocolatey checksums for [6.3.1](https://community.chocolatey.org/packages/anydesk.portable/6.3.1), [6.3.2](https://community.chocolatey.org/packages/anydesk.portable/6.3.2), [6.3.3](https://community.chocolatey.org/packages/anydesk.portable/6.3.3) and [6.3.5](https://community.chocolatey.org/packages/anydesk.portable/6.3.5) agree with the locally recomputed SHA-256 values. Chocolatey references were not reopened in this pass. Its historic manifests point to a mutable upstream download URL; a checksum is not a preserved executable.

The September 2022 capture initially guessed to be 7.1.1 actually contains 7.0.14; the October 3 capture initially guessed to be 7.1.4 actually contains 7.1.3. Do not assign version-qualified package names from capture dates. The selected 19-file collection is complete, but 6.1.4, 7.1.0, 7.1.1, 7.1.2, 7.1.4 and 7.1.7 remain absent from it. Completeness of this collection does not imply completeness of the Windows release archive.

### Static inspection of all 19 specimens

Read-only PE parsing, resource enumeration, entropy calculation and case-insensitive ASCII/UTF-16LE literal searches were performed without launching any executable. All 19 are PE32 (machine 0x14c, Intel i386; optional-header magic 0x10b) with the six sections `.text`, `.itext`, `.rdata`, `.data`, `.rsrc` and `.reloc`. Raw `.data` Shannon entropy ranges from 7.999940 to 7.999975 bits per byte. This is consistent with packed, compressed or encrypted content but does not identify a specific packing algorithm or prove encryption.

| Standard PE resource type | 5.4.2–6.3.5 (12 specimens) | 7.0.7–9.5.4 (7 specimens) |
|---|---:|---:|
| RT_ICON (3) | 5 | 7 |
| RT_GROUP_ICON (14) | 1 | 2 |
| RT_VERSION (16) | 1 | 1 |
| RT_MANIFEST (24) | 1 | 1 |
| RT_DIALOG (5) | 0 | 0 |
| RT_STRING (6) | 0 | 0 |
| Total resource entries | 8 | 11 |

The five common icon payloads and the original icon-group payload match across all 19 in the preceding resource comparison. Additional icon resources are present by the sampled 7.0.7 build; the exact release introducing them is not established by this sample. The 6.3.2 file is exactly 2,048 bytes larger than 6.3.1. Versions 6.3.3 and 6.3.5 have the same size (3,766,512 bytes) but distinct SHA-256 values. Neither size nor resource counts identify a license-related change.

No literal hits were found in any of the 19 complete files for `Free license`, `non-professional use`, `Session will be closed`, `Start trial license`, `commercial use`, `business license`, `license` or `session` in either searched encoding. Crucially, 9.5.4 also produces no hits, despite the separate August 2025 report naming that version and describing the five-minute notice. This is an external historical reference, not a locally reproduced positive control. The negative byte-search result therefore cannot discriminate between builds reported with or without the notice. The lack of standard dialog/string resources is not proof of absent UI or enforcement.

### Research limits and next checks

Independent static inspection and CDX digest checks now cover all 19 received executables. No unpacked payload, source-code comparison, live session or license enforcement test has been performed. The exact first build displaying the five-minute notice and a universal last unrestricted build remain unestablished. Additional archival releases would improve coverage but are unlikely to resolve the question using the same literal-search method. Prioritize dated vendor documentation and versioned visual evidence; maintain the distinction between historical reports, client capabilities and current policy. Do not infer current security, license rights or supported network operation from archival availability or a valid signature. No executable or private archive is redistributed here.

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

Outstanding work: seek a vendor statement or contemporaneous versioned screenshot identifying the exact UI and remaining-time message; request official confirmation of the original release and policy rollout; obtain verifiable original historical artifacts for archival inspection; confirm signature and security advisories, official distribution rights and supported platforms. For any proposed package follow the bucket skill: compare other buckets, check direct sources, architecture, hashes, TLS, VirusTotal, file associations, AppData and service ownership, conflict handling and supported Windows installation/uninstallation. The maintainer downloaded archival executables; see the static-inspection section for local verification scope. No Windows sessions, source-code inspection of the proprietary implementation, or live enforcement tests were performed for this note.

[Research index](README.md) · [TODO](../../TODO.md)
