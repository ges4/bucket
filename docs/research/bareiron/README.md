# bareiron: Windows release security review

**Status: unresolved; no antivirus exclusion recommended.** Reviewed 2026-12-12 UTC. This is a review of one exact binary, not a verdict on all versions, source code, or users of Cosmopolitan.

## Scope and evidence

| Property | Value |
|---|---|
| Upstream | [p2r3/bareiron](https://github.com/p2r3/bareiron) |
| Bucket version | `2026.08.22.011958` |
| Release | [rolling latest](https://github.com/p2r3/bareiron/releases/tag/latest) |
| Asset | `bareiron.exe`, 798454 bytes |
| SHA-256 | `1f6f9133ffeed519bbca6bec456ad578a0e699a67b6b3fd7ebeae539566a7b07` |
| SHA-1 | `9620590cfe22d65965c8a1aefa6fff28c846a45d` |
| MD5 | `7a079eefd503d46e2830e53554860f13` |
| Authenticode | NotSigned (maintainer's Windows output) |
| Last VT analysis | 2026-09-24 23:09:26 UTC |
| VT snapshot | 2026-12-12 23:01 UTC (2026-12-13 02:01 MSK) |

The maintainer downloaded the executable and provided it in a ZIP. The size and SHA-256 agree with the GitHub asset digest; SHA-1 and MD5 also agree with the saved Details tab. Local examination was static only. [Hashes workflow](https://github.com/ges4/bucket/actions/runs/49036407357) independently downloaded the asset and verified the manifest hash. [VirusTotal workflow](https://github.com/ges4/bucket/actions/runs/49036410936) returned DETECTED for this hash. Four maintainer-provided SingleFile snapshots (Detection, Details, Relations and Behavior) were inspected. Raw HTML and the executable are not redistributed here.

## Detection

[Exact file report](https://www.virustotal.com/gui/file/1f6f9133ffeed519bbca6bec456ad578a0e699a67b6b3fd7ebeae539566a7b07) (13/69 flagged; five additional engines unable to process the file type).

| Engine | Label |
|---|---|
| AhnLab-V3 | Malware/Win.AGEN.C5826896 |
| CrowdStrike Falcon | Win/malicious_confidence_70% (W) |
| Fortinet | W32/PossibleThreat |
| Google | Detected |
| MaxSecure | Trojan.Malware.8328611.susgen |
| McAfee Scanner | Ti!1F6F9133FFEE |
| Microsoft | Trojan:Win32/Wacatac.B!ml |
| SecureAge | Malicious |
| Sophos | Generic ML PUA (PUA) |
| Symantec | ML.Attribute.HighConfidence |
| Trapmine | Suspicious.low.ml.score |
| Trellix ENS | Artemis!7A079EEFD503 |
| Varist | W64/ABApplication.HIBG-2387 |

Labels are mostly generic, ML or heuristic; there is no consistent specific malware-family attribution. This does not invalidate detections. The count is a snapshot, not an estimate of probability of infection. Some engines did not support the type; undetected is not proof of safety.

## Static examination

Details identifies a PE64 executable with three sections, an ELF overlay at offset 442368 (0x6c000), and ZIP content. TrID identifies Cosmopolitan Libc Actually Portable Executable (APE) at 92.8% confidence; Magika classifies ZIP; Magic reports an MBR. These classifications are consistent with an APE polyglot, not independent evidence of malicious payloads. The PE timestamp is 2019-02-13; it is not reliable as a build-date indicator for this 2026 release.

Local parsing of the exact supplied bytes confirmed the ELF magic at 0x6c000 and PE header offset 0x10a58. Python's zipfile parser enumerated only:

| Entry | Uncompressed bytes |
|---|---:|
| .symtab.amd64 | 73728 |
| .symtab.arm64 | 61440 |
| .cosmo | 0 |

This confirms the unusual format, not the integrity of all executable code. Imports in the saved report include normal Windows file, event, thread, network and timing APIs (kernel32, advapi32, ws2_32, iphlpapi, BCryptPrimitives and API sets). Import presence does not prove execution of an attack.

See the [APE specification](https://github.com/jart/cosmopolitan/blob/master/ape/specification.md) and [Cosmopolitan distribution site](https://cosmo.zip/), which describes embedded ZIP directories and acknowledges possible Defender false positives for unversioned APE artifacts. The notice is general, not a vendor clearance for bareiron.

## Dynamic examination

[Behavior](https://www.virustotal.com/gui/file/1f6f9133ffeed519bbca6bec456ad578a0e699a67b6b3fd7ebeae539566a7b07/behavior) aggregates C2AE, CAPE Sandbox and Zenbox. The saved Activity Summary reports no sandbox detections, IDS rules, Sigma rules or dropped files, 7 low and 5 informational MITRE signatures, and one IP. This is limited sandbox coverage; the summary is not a clean verdict.

Observed writes attributed to bareiron include ProgramData/cosmo/sig/2/6056.pid, its parent directories, Desktop/world.bin and console device paths. The upstream README documents world.bin as PC world storage. The cosmo signal path is consistent with the Windows POSIX-signal emulation described by [Cosmopolitan documentation](https://justine.lol/cosmopolitan/documentation.html); the exact library version has not been recovered.

Registry observations in the displayed snapshot are key opens, including Image File Execution Options for bareiron.exe and Winsock configuration. Opening is not writing. The displayed process list includes bareiron.exe and conhost.exe. The aggregated tree also contains WMI and a temporary executable; the snapshot alone does not establish that bareiron spawned them or their purpose. No persistence mechanism is demonstrated by the visible rows. Collapsed lists and full sandbox traces were not available.

MITRE T1106 (Native API), T1055 (Process Injection), T1497 (Virtualization/Sandbox Evasion), T1036 (Masquerading), T1574 (Hijack Execution Flow) and T1082 (System Information Discovery) merit context. Generic ATT&CK technique descriptions in the UI are not observations. T1055 and T1574 in particular remain unresolved without the underlying event attribution, target process, modules, access rights and trace. Server idle/long sleep tags could be normal waiting for clients, but this is a hypothesis.

[Relations](https://www.virustotal.com/gui/file/1f6f9133ffeed519bbca6bec456ad578a0e699a67b6b3fd7ebeae539566a7b07/relations) and Behavior report UDP traffic to 162.159.36.2:53 (AS13335, 0/92 address detections in the snapshot). The endpoint is consistent with DNS; the originating process and DNS question are not established by this aggregate view. Memory strings github.com and https://github.com/google/nsync are not proof of network requests. No C2 exchange is established by these data.

## Source and build provenance

The [upstream workflow at 02733bee9](https://github.com/p2r3/bareiron/blob/02733bee9/.github/workflows/build.yml) uses Ubuntu 24.04, Bun latest, an unversioned cosmocc archive from cosmo.zip, OpenJDK 24.0.2 and a Mojang server JAR for registry data. It generates headers and compiles with cosmocc, then publishes bareiron.exe to the mutable latest prerelease. The release asset timestamp closely follows commit 02733bee9. This is consistent with the reported build, but not cryptographic source-to-binary attestation. Unpinned toolchain and mutable release URL limit reproducibility.

The [native build script](https://github.com/p2r3/bareiron/blob/02733bee9/build.sh) documents GCC/MinGW64 compilation. It also launches the compiled executable automatically; do not run the script unmodified during static-only analysis.

## Separate server vulnerabilities

Historical reports [CVE-2025-69806](https://nvd.nist.gov/vuln/detail/CVE-2025-69806), [CVE-2025-69807](https://nvd.nist.gov/vuln/detail/CVE-2025-69807), [CVE-2025-69808](https://nvd.nist.gov/vuln/detail/CVE-2025-69808) and [CVE-2025-69809](https://nvd.nist.gov/vuln/detail/CVE-2025-69809) concern memory-safety bugs in older bareiron source, including remote denial of service, disclosure and potential code execution. Upstream committed [security fixes](https://github.com/p2r3/bareiron/commit/ddb071c36) after the vulnerable revision. The current binary has not been regression-tested for those fixes. CVEs are distinct from antivirus classification. The server lacks Mojang identity verification. Do not expose it directly to the Internet.

## Controlled comparison plan (not yet run)

1. Preserve the original hash and source revision; obtain and record exact toolchain versions and input digests. Review the build scripts and registry generator. Use a disposable VM with no secrets, host mounts or personal accounts.
2. Build the unchanged source with native MinGW64 and separately with cosmocc using the same registry inputs. Do not execute the upstream build.sh directly because its final line starts the server. Record build logs, compiler versions, SHA-256 and PE structure. Also build a trivial benign APE control.
3. Scan the native and APE outputs separately (submit only public, non-sensitive artifacts if the maintainer elects to submit them). Request fresh analysis of the original report. Record engine versions and dates.
4. If execution is necessary, use an isolated VM/network, collect process, file, registry and network logs with attribution, then compare startup, idle and shutdown. Investigate the unresolved MITRE signals from full traces. Do not disable Defender or allowlist the file.
5. A cleaner native build would support the runtime/format hypothesis but would not prove the official APE artifact safe. A reproducible build and benign traced behavior would strengthen the conclusion. Contact upstream or the detecting vendors with the exact hash and evidence before declaring a false positive.

## Decision

The format and several observed actions have plausible benign explanations. The file is not cleared. Keep the warning attached to this exact historical hash/version, do not add an exception to the VirusTotal workflow, and do not recommend execution outside an isolated test VM. Reassess the package and future releases separately. No native build, controlled execution, vendor confirmation, or complete source audit has been performed.
