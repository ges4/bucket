# Update coverage audit

Audit date: 14 December 2026. Scope: active Scoop manifests in `bucket/`; retired manifests in `deprecated/` are excluded. This is a manifest and update-source review, not a binary security audit or an installation test.

## Reproducible baseline

The [statistics snapshot](https://github.com/ges4/bucket/blob/04e3b3d800792170b8da78f511279612febd26a2/misc/metrics/statistics.json), published at 21:49 UTC, reports 483 active manifests, 405 applications, 78 aliases, 318 checkver configurations and 314 complete autoupdate configurations. Comparing that commit with the audited main branch found no intervening manifest changes. All 91 entries in its missing-autoupdate list were reviewed individually; the 87 missing-checkver entries are a subset. The 78 already recognised metapackages are intentional exclusions, not update defects.

| Metric | Published | Corrected classification (proposed) |
| --- | ---: | ---: |
| Active manifests | 483 | 483 |
| Applications | 405 | 381 |
| Dependency-only metapackages | 78 | 102 |
| Applications without checkver | 87 | 63 |
| Applications without complete autoupdate | 91 | 67 |
| Checkver coverage | 78.5% | 83.5% |
| Autoupdate coverage | 77.5% | 82.4% |

Including metapackages, 165 manifests lack checkver and 169 lack complete update configuration. Four applications have checkver but not autoupdate: EVE-IPH, NetFx-4, Rodina-Demo and SiLabs-CP210x-Driver. Coverage is configuration coverage, not a guarantee of working update discovery or safe binaries. Corrected numbers are calculations, not published CI results.

## P0: classification defect

[is_alias()](../../bin/bucket-statistics.py) currently requires a top-level pinned placeholder URL, rejects any architecture object and accepts only one specific global-install guard. The following 24 dependency-only manifests have no independent upstream payload. Their architecture restrictions and global/admin refusal guards must remain in place.

| Type | Names |
| --- | --- |
| Single-target aliases (12) | CH341SER-Driver, CH343SER-Driver, CP210x-Driver, ESP-Prog-Driver, ESP32-S2-DFU-Driver, Heltec-V1-USB-Driver, Heltec-V2-USB-Driver, Heltec-V3-USB-Driver, Heltec-V4-USB-Driver, Heltec-WiFi-Kit-32-V3-USB-Driver, Heltec-Wireless-Tracker-V1.1-USB-Driver, Heltec-Wireless-Tracker-V2-USB-Driver |
| Dependency bundles (12) | Adafruit-Drivers-All, Arduino-Drivers-All, DFRobot-Drivers-All, ESP32-Drivers-All, Embedded-Drivers-All, Espressif-Drivers-All, LILYGO-Drivers-All, M5Stack-Drivers-All, Seeed-Drivers-All, USB-Debug-Drivers-All, USB-Serial-Drivers-All-With-FTDI, WEMOS-Drivers-All |

Permit only known pinned dummy downloads for every effective architecture; allow narrowly recognised refusal-only guards, not arbitrary pre_install scripts. Keep excluding actual installers, launchers, executable payloads, persist and update hooks. Test positive cases from this list, negative cases including a placeholder plus real install script, unexpected architecture fields and mixed payloads. Do not remove architecture constraints or introduce fake checkver just to improve badges.

## Candidates for automation or reviewed updates (31 applications)

### Drivers and debug tools (9)

| Manifest | Pinned version | Source and proposed strategy |
| --- | --- | --- |
| ST-LINK-USB-Driver | 2.0.2 | [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html): metadata-only checkver; gated local ZIP, pinned helper and INF/CAT review. [Existing research](st-link-usb.md). |
| SEGGER-J-Link | 10.12 | [SEGGER downloads](https://www.segger.com/downloads/jlink/): release metadata; licensed local x64/ARM64 installers; verify separate pins and Authenticode. Tool suite, not a driver-only package. |
| FTDI-CDM-Driver | 2.12.36.20 | [FTDI VCP](https://ftdichip.com/drivers/vcp-drivers/): verify official payload equivalence to reviewed ATAC archives, desktop/ARM64 differences and FT2232 conflicts. [Research](ftdi-cdm.md). |
| WCH-CH341SER-Driver | 3.9.2024.9 | [Microsoft Update Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=wch.cn%20Ports): exact CH340/CH341 INF and supported IDs/architectures. |
| WCH-CH343SER-Driver | 2.2.2026.05 | [WCH ZIP page](https://www.wch-ic.com/downloads/CH343SER_ZIP.html): mutable download, inspect INF version and digest, not only marketing version. [Research](wch-ch343ser.md). |
| Samsung-USB-Driver | 2.21.4.0 | [Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=Samsung%20USB%20Driver) and [vendor installer page](https://developer.samsung.com/android-usb-driver): distinguish INF version from installer version; match existing INF family and all supported architectures. |
| MediaTek-VCOM-Driver | 3.0.1504.0 | [Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=MediaTek%20Ports): match exact BootROM/preloader/DA and related INF IDs, do not switch to arbitrary MediaTek drivers. |
| Qualcomm-QDLoader-Driver | 2.1.2.2 | [Catalog](https://www.catalog.update.microsoft.com/Search.aspx?q=Qualcomm%20Incorporated%20Ports): match qcser INF and QDLoader IDs; preserve serial vs WinUSB distinction. |
| SiLabs-CP210x-Driver | 11.6.0.420 | Existing custom checkver, candidate checker and explicit digest approval; complete scheduled CI and changed-candidate validation. [Research](heltec-v3-usb.md). |

A shared Microsoft Update Catalog provider should discover candidate CABs without automatically accepting them. Match provider, device class, INF name, complete relevant hardware ID set, OS and architecture before comparing driver versions; download legally, verify CAB/ZIP integrity, catalog membership, signatures and hashes. Detect loss of hardware coverage, new competing IDs and same-version repacks. For ST/SEGGER, do not bypass sign-in, terms or redistribution restrictions; metadata can be monitored separately from acquisition. The exact source and parser for each provider still require live tests. No certificate trust modification, forced binding, driver installation or firmware flashing during discovery.

### Seeed configuration tools (3)

GitHub Releases latest endpoints were inspected during the audit. The installed manifest versions matched the latest published releases:

| Manifest | Version | Latest release published (UTC date) | Upstream |
| --- | --- | --- | --- |
| SenseCAP-Node-Configuration-Tool | 1.0.5 | 2022-06-13 | [Releases](https://github.com/Seeed-Solution/SenseCAP-Node-Configuration-Tool/releases) |
| SenseCAP-One-Configuration-Tool | 1.4.0 | 2024-09-29 | [Releases](https://github.com/Seeed-Solution/SenseCAP-One-Configuration-Tool/releases) |
| Sensor-Hub-Configuration-Tool-NG | 2.0.6 | 2023-10-10 | [Releases](https://github.com/Seeed-Solution/SenseCAP-Sensor-Hub-Configuration-Tool-NG/releases) |

The manifests patch hash-pinned ASAR contents to disable the embedded scheduled updater; the Windows certificate chain is not trusted according to the existing notes. Add release discovery, keep review-required updates, revalidate the exact patch target and output, installer payload and architecture, and do not automatically import certificates or accept changed ASAR hashes. Old Electron releases also merit separate security review.

### Other special updates (11)

| Manifest | Version | Proposed route |
| --- | --- | --- |
| Steam-Link | 1.4.5 | [Official mutable ZIP](https://media.steampowered.com/steamlink/windows/latest/SteamLink.zip), vendor release announcements and executable version/signature; reviewed candidate before a new digest is accepted. |
| Steam | 2.10.91.91 | [Official bootstrapper](https://cdn.akamai.steamstatic.com/client/installer/SteamSetup.exe), file version and signature. Bootstrapper version is not the self-updated client version. |
| VSTOR-4 | 10.0.60917 | [Microsoft VSTO runtime documentation](https://learn.microsoft.com/visualstudio/vsto/visual-studio-tools-for-office-runtime) and Download Center; check standalone installer version, not Office patch version. |
| osmo-fl2k | 2026.10.18 | [Official Windows archive index](https://ftp.osmocom.org/binaries/windows/osmo-fl2k/): newest matching x86/x64 date, inspect binary versions and content; date alone is not a source release. |
| OS-Debloater | 1.1.0 | Bucket-owned scripts; deliberate version bumps with changes to pinned source commits and hashes, not external checkver. |
| Rodina-Demo | 1.4 | [itch.io](https://raptormeat.itch.io/rodina): checkver exists; establish stable lawful demo acquisition and real payload hash before changing download logic. |
| EVE-IPH | 5.1.9721.41630 | Existing [review workflow](../../.github/workflows/iph-watch.yml), metadata validation and PR/issue process; retain human gate. |
| NetFx-4 | 4.8.1 | [Microsoft Framework downloads](https://dotnet.microsoft.com/download/dotnet-framework): checkver exists; Windows Update handles servicing; retain manual installer version review. |
| WinMX | 3.54b4 | [Community patch](https://patch.winmxconex.com): original client abandoned; monitor patch and community installer independently, with provenance review. |
| SP-Flash-Tool-5 | 5.2404 | [Current mirror](https://spflashtools.com/windows/sp-flash-tool-v5-2404/): unsigned third-party archive, discovery only until provenance and integrity reviewed. |
| SP-Flash-Tool-6 | 6.2404 | [Current mirror](https://spflashtools.com/windows/sp-flash-tool-v6-2404/): same restrictions, maintain V5/V6 separation. |

The most promising ordinary update candidates are Steam-Link and VSTOR-4, subject to reproducible version/download mapping. A mutable URL alone is not a trusted version source. No provider implementation or live download verification is claimed here.

### Version-named Xiaomi packages (8)

| Manifest | Version |
| --- | --- |
| Mi-Unlock-5.5.224.55-EN | 5.5.224.55 |
| Mi-Unlock-6.5.406.31-EN | 6.5.406.31 |
| Mi-Unlock-6.6.510.37-CN | 6.6.510.37 |
| Mi-Unlock-6.6.510.37-EN | 6.6.510.37 |
| Mi-Unlock-7.6.727.43-CN | 7.6.727.43 |
| Mi-Unlock-7.6.727.43-EN | 7.6.727.43 |
| MiFlash-2020 | 2020.3.14.0 |
| MiFlash-2022 | 20220507 |

See [Mi Unlock research](mi-unlock.md). Track new releases centrally; create new version-specific packages and review alias retargeting instead of rewriting pinned historical manifests. Separate CN/EN variants and official Xiaomi archives from third-party repacks. MiFlash-2022 is documented as an unsigned unofficial repack; do not promote a later mirror automatically.

## Intentional exceptions (36 applications)

These should not receive fake updater fields. Continue source availability and hash checks when the payload is accessible, and document unsupported software and security limitations.

### Frozen .NET branches (11)

| Manifest | Pinned version |
| --- | --- |
| DotNet-AspNetCore-2.0 | 2.0.9 |
| DotNet-Runtime-2.0 | 2.0.9 |
| DotNet-Runtime-2.1 | 2.1.30 |
| DotNet-Runtime-2.2 | 2.2.8 |
| DotNet-Desktop-3.0 | 3.0.3 |
| DotNet-Desktop-3.1 | 3.1.32 |
| DotNet-Desktop-5 | 5.0.17 |
| DotNet-Desktop-6 | 6.0.36 |
| DotNet-Desktop-7 | 7.0.20 |
| DotNet-Desktop-8 | 8.0.34 |
| DotNet-Desktop-9 | 9.0.23 |

These are last-release pins according to their manifests; see [Microsoft support policy](https://dotnet.microsoft.com/platform/support/policy/dotnet-core) and [release metadata](https://github.com/dotnet/core/tree/main/release-notes). The 8 and 9 manifest notes record support ending 10 November 2026.

### Legacy Visual C++ runtimes (7)

| Manifest | Pinned version |
| --- | --- |
| VCRedist-7.0 | 7.0.9975.0 |
| VCRedist-7.1 | 7.10.6119.0 |
| VCRedist-8 | 8.0.50727.6195 |
| VCRedist-9 | 9.0.30729.6161 |
| VCRedist-10 | 10.0.40219.325 |
| VCRedist-11 | 11.0.61030.0 |
| VCRedist-12 | 12.0.40664.0 |

[Microsoft redistributable documentation](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist). Legacy standalone installers are fixed; 7.0 and 7.1 use separately extracted, hash-pinned DLLs. Preserve newer system-serviced builds.

### Other legacy releases (11)

| Manifest | Pinned version | Rationale |
| --- | --- | --- |
| Arduino-IDE-1 | 1.8.19 | Final legacy IDE 1 line; IDE 2 is separate. |
| DirectX-June2010 | 9.29.1974 | Fixed optional legacy runtime package. |
| JkDefrag | 3.36 | Discontinued open-source line. |
| OpenAL | 2.0.7.0 | Legacy Creative system installer; OpenAL Soft separate. |
| Paint.NET-3 | 3.5.11 | XP/Vista compatibility pin. |
| PhysX-Legacy | 9.13.0604 | Fixed legacy AGEIA-era runtime. |
| Python-2 | 2.7.18 | Final Python 2 release, unsupported. |
| Twine-1 | 1.4.3 | Discontinued classic line. |
| XNA-3.0 | 3.0.11010.0 | Fixed legacy runtime. |
| XNA-3.1 | 3.1.10527.0 | Fixed legacy runtime. |
| XNA-4 | 4.0.30901.0 | Final XNA 4 runtime. |

### Windows and Steam-managed components (7)

IIS 10.0, AspNet-4 4.8 and NetFx-3.5 3.5.1 enable Windows features; Windows-Character-Map 1.0 provides a shortcut to the OS component. Counter-Strike-Source, PlanetSide-2 and Spacewar use version `steam` and delegate content updates to Steam. These seven packages have no independent upstream application release to track through Scoop.

## Implementation and validation

Reuse [Automation](../automation.md#custom-downloads), [Excavator](../../.github/workflows/excavator-4h.yml) and [Watch-Tiers](../../bin/Watch-Tiers.ps1). Custom payload v1 is deliberately limited to one registered public HTTPS SiLabs provider, one hash-pinned payload and lookup-only policy. Gated downloads, multiple architectures and catalog queries require a separately reviewed provider/format or metadata-only discovery. Do not silently reinterpret v1 or use the LICENSE placeholder's digest as the real binary's digest.

1. P0: fix the classification and add regression tests, then regenerate statistics.
2. P1: shared reviewed-candidate reporting and Steam-Link/VSTOR-4 discovery; Microsoft Update Catalog provider; ST-LINK and SEGGER metadata checks.
3. P2: FTDI and WCH CH343SER payload providers; Seeed release watchers and Xiaomi version discovery.
4. P3: Steam bootstrapper, osmo-fl2k, OS-Debloater, Rodina, WinMX and SP Flash Tool; distinguish intentional exceptions in coverage. Complete existing EVE-IPH/SiLabs review tasks.

Suggested update strategies: automatic, review-required, externally managed, frozen, metapackage. Keep configuration coverage distinct from actionable coverage; do not count a review workflow as unattended autoupdate.

Candidate checks should distinguish unchanged, new candidate, blocked and failed outcomes; keep failures isolated and visible in existing CI summaries, deduplicate notifications and explicitly approve exact digests. Update manifest, version-specific helper pins and the actual payload checksum index together where applicable; reject downgrades and unapproved same-version replacements. Test rollback, source failure, changed payload, sparse checkout, scheduled CI and Windows lifecycle/ownership preservation. Do not run newly discovered installers in CI merely to inspect them.

Limitations: the audit used the repository's current statistics snapshot, GitHub API and individual manifest reads; official release metadata was checked selectively, including the three Seeed repositories. Other source routes above are research candidates, not proven working parsers. FTDI's full official page was not accessible during the prior review. No fresh binaries were downloaded, no signatures or hashes were newly verified, no Windows tests were run, and no manifest, updater or statistics code was changed. The 67 applications are fully accounted for (31 candidates/review cases plus 36 intentional exceptions), along with all 24 misclassified metapackages.

[TODO](../../TODO.md#missing-update-configuration-audit) · [Research index](README.md)

## Remaining tasks

### Missing update configuration audit

Audit of 14 Dec 2026: 483 active manifests; the CI report counted 405 applications and 78 aliases, with 87 applications missing checkver and 91 missing full autoupdate configuration. Review found 24 further dependency-only aliases/bundles; the corrected population is 381 applications, 102 metapackages, and 67 applications without full update automation. See [detailed per-package research](update-coverage.md); the [source statistics snapshot](https://github.com/ges4/bucket/blob/04e3b3d800792170b8da78f511279612febd26a2/misc/metrics/statistics.json) remains reproducible.

- [ ] **P0 — Fix metapackage statistics**: extend `is_alias()` in `bin/bucket-statistics.py` to recognise dependency-only architecture-specific pinned placeholders and the existing global/admin refusal guards, without classifying real install hooks as aliases. Add positive and negative regression fixtures; verify the 24 affected driver aliases/bundles, update counts and badge documentation, preserve architectural restrictions.
- [ ] **P1 — Shared reviewed update candidates**: extend existing Excavator/Custom Downloads machinery, rather than introduce redundant schedules. Separate metadata-only discovery, public payload checks and gated/local archives; distinguish unchanged, candidate, blocked and failed outcomes, deduplicate review notifications, pin approved digests and update manifest/helper/index atomically. Test changed and unchanged versions, same-version replacements, failure isolation, downgrade rejection and rollback.
- [ ] **P1 — Steam-Link and VSTOR-4**: validate official version metadata and stable download URLs, inspect signed Windows payload versions and SHA-256; add checkver, and autoupdate only if a trustworthy, reproducible download/version mapping is established.
- [ ] **P1 — Microsoft Update Catalog driver candidates**: research a shared read-only provider for WCH-CH341SER-Driver, Samsung-USB-Driver, MediaTek-VCOM-Driver and Qualcomm-QDLoader-Driver. Match exact hardware IDs, INF names, class, provider, architectures and signed catalog membership; compare INF versions, not installer marketing versions. Require explicit review before changing CAB URLs or hashes.
- [ ] **P1 — ST-LINK and SEGGER**: use the existing ST-LINK CI update-tracking TODO and SEGGER validation entry; add metadata-only checkver for gated vendor releases, then inspect legally acquired local archives, signatures, architecture-specific pins and installer compatibility before updating. No duplicate workflow or automatic acceptance of a vendor archive.
- [ ] **P2 — FTDI and WCH CH343SER**: extend the existing validation tasks with provider-specific review checks. Verify the official FTDI source and equivalence to the pinned ATAC files; for WCH inspect mutable ZIP, INF version, hardware IDs and catalogs. Do not equate signed catalogs with validation of every archive member.
- [ ] **P2 — Seeed configuration tools**: add read-only release checks for SenseCAP-Node-Configuration-Tool, SenseCAP-One-Configuration-Tool and Sensor-Hub-Configuration-Tool-NG. Validate pinned ASAR patches, changed application contents and signatures before approving any new release; do not enable unattended autoupdate.
- [ ] **P2 — Xiaomi release discovery**: track Mi Unlock EN/CN and MiFlash releases independently of existing version-named manifests. Report proposed new package/alias changes for review; preserve older pinned packages and do not accept unofficial repacks automatically.
- [ ] **P3 — Other special updates**: investigate Steam bootstrapper, osmo-fl2k official Windows archive dates and binary versions, OS-Debloater's repository-owned versioning, Rodina-Demo's gated/indirect itch.io payload, WinMX community patch and SP-Flash-Tool-5/6 provenance. Keep existing EVE-IPH and SiLabs review mechanisms, finish their outstanding validation, and retain NetFx-4 manual installer review.
- [ ] **P3 — Update strategy metadata**: distinguish automatic, review-required, externally managed, frozen and metapackage strategies in statistics; consider a separate coverage metric for actionable packages without implying safety or penalising intentional exceptions. Keep source availability and integrity checks for frozen releases, do not add fake checkver/autoupdate to aliases, Steam-managed games or Windows feature wrappers.
