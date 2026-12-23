# Second Life Viewer

## Scope and evidence

- [Official Default release](https://releasenotes.secondlife.com/categories/viewer.html): 26.5.1.44796176794 as of 23 December 2026. Its [release notes](https://releasenotes.secondlife.com/viewer/26.5.1.44796176794.html) compare GitHub tag `Second_Life_Release#a29aae20-26.5.1`; GitHub's latest endpoint returns an older 26.4 build.
- [Release-line candidate](https://github.com/secondlife/viewer/releases/tag/Second_Life_Release%2322c7d038-26.5.2): 26.5.2.48603193851, GitHub prerelease. This is not a Develop or Project build and is not listed as Default.
- [Upstream portable data detection](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/llfilesystem/lldir_win32.cpp), [UserData name and cache location](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/llfilesystem/lldir.cpp), [updater startup flag](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/newview/app_settings/cmd_line.xml), [protocol registration](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/newview/llvelopack.cpp).
- Independent SHA-256 matches GitHub digests for both complete ZIPs. ZIP CRC validation succeeded; actual viewer PE is AMD64 and bundled root launcher is x86. No redistributable installer is run; runtime DLLs are bundled.
- Scoop search index queries `secondlife`, `"second life"` and `firestorm` found Firestorm, Firestorm beta and Aurora, not the official viewer. Main, Extras and Games trees have no matching manifest. Firestorm is a third-party viewer, also distributed via Chocolatey; it is not a counterpart of this package.
- Both manifests pass the Scoop JSON schema; all hooks and checkver scripts parse in PowerShell 7.5.4. Scoop checkver.ps1 -ForceUpdate ran against copies of both manifests on Linux, rediscovering exact versions, encoded tags, URLs and API digests without semantic changes.
- VirusTotal API returned HTTP 401 without credentials; no report status established.

| Package | Version | SHA-256 |
|---|---|---|
| [Second-Life-Viewer](../packages/second-life-viewer.md) | 26.5.1.44796176794 | `f5527c3f63c2f94bf6b7014457d65111b7d3e8eef958cc06146915f4a4a6bb28` |
| [Second-Life-Viewer-RC](../packages/second-life-viewer-rc.md) | 26.5.2.48603193851 | `2764a3625c59d940af2f4b27e2248b1b66ac8636ee45e7340c9eeb9233e6f1e4` |

## Second Life and OpenSimulator ecosystem

Research snapshot: 23 December 2026. Package names and priorities below are proposals, not installed or published packages. The existing official viewer manifests are unchanged.

### Architecture and compatibility

[OpenSimulator](https://opensimulator.dev/wiki/Main_Page) is an independently developed open-source virtual world **server**, not another Second Life viewer or a Linden Lab server release. A region hosts a simulated area; a grid supplies shared services, such as user identity and inventory. In standalone mode the simulator and services run together in `OpenSim.exe`; in grid mode simulator processes connect to grid services hosted by `Robust.exe` or compatible implementations ([services](https://opensimulator.dev/wiki/Services), [FAQ](https://opensimulator.dev/wiki/FAQ)).

The optional Hypergrid federation permits travel between participating OpenSimulator installations from a home grid. An isolated/private standalone installation is also possible. Linden Lab's Second Life service is not part of Hypergrid; accounts, inventory, currency and access rules are not universally interchangeable. A viewer supporting Second Life is not necessarily compatible with OpenSimulator. Test against the target server and renderer/protocol version; see [compatible viewers](https://opensimulator.dev/wiki/Compatible_Viewers).

Examples of independent grids: [OSgrid](https://www.osgrid.org/) ([connection instructions](https://www.osgrid.org/download)) and [Kitely](https://www.kitely.com/). They are services, not Scoop packages. Grid operators have their own rules, hosting terms and account systems.

### Candidate inventory and order

Priorities are packaging and practical-use priorities, not market-share rankings. Linden Lab [identifies Firestorm as the most popular third-party viewer](https://secondlife.com/downloads); no comparable usage counts were established for the other candidates. The [Third Party Viewer Directory](https://wiki.secondlife.com/wiki/Third_Party_Viewer_Directory) and [application tracker](https://github.com/secondlife/third-party-viewers) are starting points, not a security certification. Review the [Third-Party Viewer Policy](https://go.secondlife.com/corporate/third-party-viewers), upstream privacy/support disclosures and actual distribution terms.

| Proposed package | Priority | Upstream and evidence | Packaging questions |
|---|---|---|---|
| `Firestorm-Viewer` | High | [Website](https://www.firestormviewer.org/), [source](https://github.com/FirestormViewer/phoenix-firestorm), [Chocolatey SL package](https://community.chocolatey.org/packages/firestorm-secondlife/7.2.5.81788) | [Prepared](../packages/firestorm-viewer.md) stable SL-only 7.2.5.81788 AVX2 x64 package; exact official tag and installer verified. Windows lifecycle checks remain. |
| `Firestorm-Viewer-OpenSim` | High | [Source](https://github.com/FirestormViewer/phoenix-firestorm), [OSgrid viewer information](https://www.osgrid.org/download), [Chocolatey OpenSim package](https://community.chocolatey.org/packages/firestorm-opensim) | Separate official installer verified for 7.2.5.81788; deferred because the installer requires Vivox AUP acceptance. Check supported consent-preserving installation and OpenSim login, grid manager and Hypergrid. |
| `OpenSimulator` | High | [Downloads](https://opensimulator.dev/wiki/Download), [0.9.3.0 release notes](https://opensimulator.dev/wiki/0.9.3.0_Release), [BSD license](https://opensimulator.dev/wiki/BSD_License), [source mirror](https://github.com/opensim/opensim) | Official download page lists 0.9.3.0 binary ZIP, requiring .NET 8. Verify file contents, architecture, digest and runtime dependency; exact builds and unattended initialization not yet validated. |
| `Alchemy-Viewer` | High | [Website](https://alchemyviewer.org/), [releases](https://github.com/AlchemyViewer/Alchemy/releases) | Performance and rendering-oriented viewer; verify stable and experimental channels, asset layout and Windows architectures. |
| `Black-Dragon-Viewer` | High | [Author download page](https://niranv-sl.blogspot.com/p/pre-download-page.html) | Graphics/photography-focused Windows x64 viewer; author lists 5.6.4 (5 November 2026) and VC++ 2013 + 2015–2022 runtimes. Verify official download, license and unattended extraction; avoid unofficial mirrors. |
| `Cool-VL-Viewer` | Medium | [Website](https://sldev.free.fr/), [directory entry](https://wiki.secondlife.com/wiki/Third_Party_Viewer_Directory/CoolVL) | Long-lived classic-interface viewer for Windows, Linux and macOS. Verify Windows archive, release tracks, upstream license and OpenSim support. |
| `Genesis-Viewer` | Medium | [Website](https://genesisviewer.org/), [source](https://github.com/GenesisViewer/Genesis), [FAQ](https://genesisviewer.blogspot.com/p/faqs.html) | Windows 10/11 x64, stable and nightly; project support is restricted to the Second Life grid. Verify both channels separately. |
| `Radegast` | Medium | [Source and releases](https://github.com/cinderblocks/radegast/releases) | Lightweight client for Second Life and OpenSim without full 3D rendering; verify Windows binaries, runtime, architectures and current versus legacy channels. |
| `Aperture-Viewer` | Medium | [Source and releases](https://github.com/ApertureViewer/Aperture-Viewer/releases) | Photography and creative tools; directory describes SL/OpenSim support. Check Windows release assets, license and project maintenance. |
| `Megapahit` | Medium | [Downloads](https://megapahit.net/~remmy/downloads.html), [directory entry](https://wiki.secondlife.com/wiki/Third_Party_Viewer_Directory/Megapahit) | Cross-platform fork; upstream download page lists Windows x64 and ARM64 for 26.5.0.56847. Especially interesting for native ARM64; verify both binaries and their dependencies. |
| `Aurora-Viewer` | Research | [Site](https://aurora-viewer.org/), [releases](https://github.com/Aurora-Viewer/Aurora-Viewer/releases), [NOTICE](https://github.com/Aurora-Viewer/Aurora-Viewer/blob/main/NOTICE.md), [directory application](https://github.com/secondlife/third-party-viewers/issues/19) | Rust/Vulkan implementation, stated GPL-3.0-or-later; stable 0.9.15 and beta 0.9.16-beta.20261222.2 appear in the releases list. Verify current application status, security/privacy behavior, compatibility and source-to-binary relationship before packaging. |
| `Kirstens-Viewer-Beta` | Low | [Release files](https://sourceforge.net/projects/kirstensviewers/files/kirstensviewers/) | Experimental graphical viewer; November 2026 beta files, including S24(8)-(4706) Beta 2.0. Investigate release naming, checksums and distribution license. |
| `OpenSimulator-Dev` | Deferred | [Source mirror](https://github.com/opensim/opensim), [development documentation](https://opensimulator.dev/wiki/Developer_Documentation) | Add only after establishing a reproducible official development build or a separately approved build-from-source variant; use upstream channel naming. |

The non-graphical web/mobile clients SpeedLight, MetaChat and Mobile Grid Client are outside the initial Windows Scoop scope. Historical clients and forks should be researched separately if there is evidence of current utility. For candidates whose license is not specified in the table, exact SPDX identifier, bundled-component terms and direct release asset provenance remain open; the inventory does not imply a verified license or Windows lifecycle.

### OpenSimulator server implementation plan

- Start with the official binary ZIP; prefer an unpack-only install, with no automatic service registration, firewall exception, public listener or network federation. Confirm whether the release supplies a supported Windows x64 executable and whether additional builds exist.
- Check the existing .NET runtime packages and select the correct supported .NET 8 runtime dependency or detect a genuine system prerequisite safely. 0.9.3.0 moved to .NET 8; legacy 0.9.2.2 targets older runtimes. Do not silently substitute one version for the other.
- Discover actual configuration, region databases, asset stores, user data and logs before specifying `persist` or a safe migration strategy. Preserve existing configuration without overwriting it on update. Separate versioned binaries from writable world state; consider external database configuration and credentials without storing secrets in the manifest or repository.
- Prefer a local, non-public default setup. Determine whether upstream console startup requires interactive configuration; prepare supported safe defaults in `pre_install` only if verified. Do not automate passwords, consent or public access. Expose appropriate CLI commands and a usage shortcut.
- Standalone mode first; assess a named grid-service variant only if installation or lifecycle materially differs. Document `OpenSim.exe`, `Robust.exe`, stop-before-update checks, backups, restore and clean removal. Test persistent regions, objects and inventory across update and reinstall with explicit backup/restore.
- Check an official download endpoint and trustworthy version selector. Match any published upstream checksum, independently compute SHA-256, inspect the archive and binaries, run version/autoupdate checks, then record VirusTotal by exact hash; do not infer cleanliness from missing reports.
- Develop an interoperability matrix with candidate viewers: account/login and grid selector, inventory, world navigation, PBR/legacy rendering, teleport, and Hypergrid between two explicitly configured test grids. No claim that every SL viewer supports OpenSim.

### Third-party viewer acceptance gates

- Verify each official distribution, channel, license, privacy/support disclosures, architecture and exact binary hash; search indexed Scoop and other manifests, document comparison where relevant. Check CPU requirements and dependencies. Prefer native portable distributions or safe extraction over installers.
- Preserve normal license/consent requirements; do not use UI automation to accept EULAs or silently adopt an external installation. If no supported unattended mode exists, leave the candidate deferred with factual evidence.
- Check profile/cache persistence, executable and updater behavior, shared SLURL/grid URL protocols, shortcuts, registry cleanup and conflicts with external or mutually exclusive variants. A separate SL/OpenSim or stable/prerelease package must have a predictable identity and lifecycle.
- Validate `scoop install`, update, launch, uninstall, schema, URLs, hashes, forced autoupdate, TLS and VirusTotal. Check security and account handling before using real credentials. Add only confirmed functionality and report pending verification separately.

### Firestorm distribution evidence (23 Dec 2026)

- [Upstream source tag](https://github.com/FirestormViewer/phoenix-firestorm/tree/Firestorm_Release_7.2.5.81788) is the highest exact stable release tag in the [matching refs API](https://api.github.com/repos/FirestormViewer/phoenix-firestorm/git/matching-refs/tags/Firestorm_Release_). Source is LGPL-2.1-only; individual bundled-component terms differ. GitHub Releases contains no binary assets; downloads use the project's CDN.
- SL: [installer](https://downloads.firestormviewer.org/release/windows/Phoenix-Firestorm-Releasex64_AVX2-7-2-5-81788_Setup.exe), 226889240 bytes, SHA-256 `faac17c3507e14f9a26f6cec2568df00b7e93a8af792522f72b4a4421236b0f0`.
- OpenSim: [installer](https://downloads.firestormviewer.org/release/windows/Phoenix-FirestormOS-Releasex64_AVX2-7-2-5-81788_Setup.exe), 227543176 bytes, SHA-256 `b869784c92aa8a81bdd9497c97a5db62e22138cb22440fc4b1d66180276a7a9d`. Both values independently computed and matched Chocolatey, both full 7-Zip extractions passed. Main executables are PE x64.
- [Pinned installer source](https://github.com/FirestormViewer/phoenix-firestorm/blob/Firestorm_Release_7.2.5.81788/indra/newview/installers/windows/installer_template.nsi) presents a Vivox AUP page only when ISOPENSIM is 1. OpenSim contains `VivoxAUP.txt`, `SLVoice.exe` and Vivox DLLs; SL does not. Do not automate agreement to the AUP, including by bypassing that page with extraction. Determine if upstream supports OpenSim without Vivox or a genuine separate user-consent flow.
- Vendor website access returned HTTP 403 in this environment. CDN AVX2 assets returned 200; guessed filenames without AVX2 returned 404. Legacy CPU availability has not been established. Do not claim AVX2 is the only upstream CPU build.
- [SL Chocolatey](https://community.chocolatey.org/packages/firestorm-secondlife/7.2.5.81788) and [OpenSim Chocolatey](https://community.chocolatey.org/packages/firestorm-opensim/7.2.5.81788) use installer automation; not a consent-preserving basis for OpenSim. [OpenSim verification failure](https://gist.github.com/choco-bot/2b8f0bd2f269eacb0f434a0982048dd0) provides further evidence.
- [SL VirusTotal](https://www.virustotal.com/gui/file/faac17c3507e14f9a26f6cec2568df00b7e93a8af792522f72b4a4421236b0f0) and [OpenSim VirusTotal](https://www.virustotal.com/gui/file/b869784c92aa8a81bdd9497c97a5db62e22138cb22440fc4b1d66180276a7a9d): reports not retrieved.

### OpenSim without Vivox: feasibility investigation

The requested OpenSim edition remains a separate candidate, not an installed package. The goal is to omit the Vivox service and proprietary payload rather than silently accept its AUP.

- The [Windows package manifest](https://github.com/FirestormViewer/phoenix-firestorm/blob/Firestorm_Release_7.2.5.81788/indra/newview/viewer_manifest.py) explicitly includes `SLVoice.exe`, `vivoxsdk_x64.dll` and `ortp_x64.dll` only for OpenSim. The voice policy text is a separate file. Keep upstream license notices intact.
- [Voice client selection](https://github.com/FirestormViewer/phoenix-firestorm/blob/Firestorm_Release_7.2.5.81788/indra/newview/llvoiceclient.cpp) compiles both Vivox and WebRTC into the OpenSim viewer; grids without an explicit voice-server type default to Vivox. [Vivox client implementation](https://github.com/FirestormViewer/phoenix-firestorm/blob/Firestorm_Release_7.2.5.81788/indra/newview/llvoicevivox.cpp) checks whether voice is disabled before launching a separate daemon. It checks for `SLVoice.exe` beside the executable and returns false if missing. The main executable's PE import table contains no Vivox or ortp DLL import.
- [Command-line configuration](https://github.com/FirestormViewer/phoenix-firestorm/blob/Firestorm_Release_7.2.5.81788/indra/newview/app_settings/cmd_line.xml) maps `--novoice` to `CmdLineDisableVoice`. The client checks this in `voiceEnabled()`; it disables both voice systems, not just Vivox. The normal `EnableVoiceChat` setting defaults to enabled and is persisted, so merely changing a default is not sufficient.
- A selective 7-Zip extraction of the exact official OpenSim installer passed: 24,738 files, 782306351 bytes. Excluded `SLVoice.exe`, `vivoxsdk_x64.dll`, `ortp_x64.dll`, installer plugins and the NSIS uninstaller; kept license documentation. The main PE x64 executable remains present; none of those three voice binaries were extracted. The extraction did not execute the installer, accept the AUP, or connect to a Vivox service. This proves only selective extraction and static dependency facts, not a working viewer.
- Candidate design: an explicitly named `Firestorm-Viewer-OpenSim-NoVoice` variant (or agree on the default OpenSim name before implementation). Download and hash the official installer, extract only allowlisted/non-Vivox payload with 7-Zip exclusions before installation, fail if the excluded binaries are present, retain copyright/license notices, and launch with upstream `--novoice`. Every shortcut and optional grid URL association would use the same launch restriction, with `-url` last. Do not install or activate an external Vivox gateway. Do not claim WebRTC voice is available in this no-voice variant.
- A WebRTC-only OpenSim edition needs a different investigation: the existing CMake/source condition ties Vivox support to OPENSIM, with no established independent official build switch. Prefer upstream confirmation or an upstream-supported build without Vivox; do not strip source-level grid support by turning OPENSIM off.
- Before adding any OpenSim variant: confirm upstream distribution terms for this selective installation, test clean Windows launch with `--novoice`, persisted voice-enabled profile, login/inventory/chat/navigation in a controlled OpenSim grid and Hypergrid, verify logs and network show no Vivox startup or connection, test URL and direct-executable behavior, update/uninstall and shared-profile conflicts. A voice-capable OpenSim edition still requires a genuine consent-preserving mechanism. No package is published on the strength of static evidence alone.

## Remaining tasks

- [ ] Validate non-interactive installation, launch/login, shortcut arguments, portable data location, preservation across updates, and normal uninstall on Windows for both variants.
- [ ] Validate standalone and mutually exclusive variant conflicts, global install rejection, protocol registration/uninstall and protection of an unrelated handler.
- [ ] Run Windows bucket wrappers and PSScriptAnalyzer; confirm schema, URLs, hashes, checkver, forced autoupdate and TLS in the supported Windows environment.
- [ ] Retrieve VirusTotal reports for both exact hashes, record detections or NO_REPORT.
- [ ] Monitor changes in the official Default promotion process and candidate build naming.

- [x] Prepare stable Firestorm Second Life package.
- [ ] Verify a supported unattended installation of Firestorm OpenSim that preserves Vivox consent; investigate legacy CPU downloads.
- [x] Validate Firestorm Viewer manifest schema, PowerShell syntax, live Scoop checkver and forced autoupdate.
- [ ] Validate Firestorm Viewer Windows installation, launch, login, update, uninstall, profile preservation, AVX2 guard and VirusTotal.
- [ ] Research and prepare the remaining high-priority third-party viewers and OpenSimulator using the candidate inventory and acceptance gates above.
- [ ] Establish the OpenSimulator standalone and Hypergrid interoperability matrix; assess development/server variants after the base installation is validated.
