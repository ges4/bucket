# cosmocc 5.1.0: archive and APE executable security review

**Status: plausible false positives for the four examined executables; not cleared.**
Reviewed on 2026-12-16 UTC. No antivirus exclusions, detection suppressions or
changes to installation behavior are recommended. This review is specific to
one release and four exact file hashes, not the entire compiler toolchain.

## Scope and evidence

| Property | Value |
|---|---|
| Upstream | [jart/cosmopolitan](https://github.com/jart/cosmopolitan) |
| Release | [5.1.0](https://github.com/jart/cosmopolitan/releases/tag/5.1.0), published 2026-12-14 04:23:47 UTC |
| Archive | `cosmocc-5.1.0.zip`, 443880999 bytes |
| Archive SHA-256 | `5b315854a1700760dbb9bd4b0278e924b55cbc368d233cce429c7e6d0ea2ca69` |
| Declared upstream mirror | [cosmo.zip](https://cosmo.zip/pub/cosmocc/cosmocc-5.1.0.zip), bytes not independently checked |
| Source tag | `5.1.0` |
| Source tree | `3b5cef4ad7a0c6b5e7517491d97eaeae9565278c` |
| Archive report | [VirusTotal](https://www.virustotal.com/gui/file/5b315854a1700760dbb9bd4b0278e924b55cbc368d233cce429c7e6d0ea2ca69) |

The manifest and GitHub release asset digest agree. The maintainer verified
that archive SHA-256 locally, extracted four selected files and supplied a
separate ZIP. Their bytes were independently hashed here and match the exact
VirusTotal child reports. The full 5.1.0 archive was not supplied to this
analysis environment; its full entry list, CRCs, links and remaining executable
content have not been independently checked here.

Evidence includes saved archive Detection, Details and Relations pages (two
copies of Detection, no archive Behavior page), four child file-report JSONs
and four behavior-response JSONs retrieved through API v3 on
2026-12-16 00:20:41 UTC, and the four extracted files. All four behavior
responses contain an empty data array and `meta.count=0`; this is missing
behavior evidence, not a clean sandbox verdict. No new scans or file uploads
were performed. Raw HTML, API responses and executable samples are not
redistributed in this repository.

## VirusTotal findings

The saved archive report shows 5 malicious, 50 undetected, 9 timeouts, 8
unsupported types and 1 failure (73 listed engines). Its 5/55 ratio excludes
engines without a determinate result. The archive labels are:

| Engine | Label |
|---|---|
| Elastic | Malicious (moderate Confidence) |
| Ikarus | Trojan.Win64.Krypt |
| SentinelOne (Static ML) | Static AI - Suspicious Archive |
| TrendMicro-HouseCall | TROJ_GEN.R002H09LE26 |
| VirIT | Win32.Scribble.A |

The four examined child reports are linked below. The selection includes two
more heavily flagged build tools and two simple utilities as comparisons; it
is not representative sampling of all archive contents.

| Entry | Bytes | SHA-256 / report | Last analysis (UTC) | Flagged / determinate |
|---|---:|---|---|---:|
| `bin/cocmd` | 1233236 | [90483282096c0eec4cb1265779dc3b634171a7fa269205765816e5f8804ecb94](https://www.virustotal.com/gui/file/90483282096c0eec4cb1265779dc3b634171a7fa269205765816e5f8804ecb94) | 2026-12-15 12:03:30 | 12/69 |
| `bin/apelink` | 815155 | [7ff28545cf3bced99bbecd910a3d1397e487b7d630b19e8f154d58e7f3cbf1b8](https://www.virustotal.com/gui/file/7ff28545cf3bced99bbecd910a3d1397e487b7d630b19e8f154d58e7f3cbf1b8) | 2026-12-15 12:04:10 | 9/68 |
| `bin/cp.ape` | 652473 | [729b9deb246c10dae30932d49ec71a989cbf1b3325d95bc23b00b5b8479d00ab](https://www.virustotal.com/gui/file/729b9deb246c10dae30932d49ec71a989cbf1b3325d95bc23b00b5b8479d00ab) | 2026-12-15 06:53:50 | 6/69 |
| `bin/echo.ape` | 595487 | [ea183c25ea97ec4ba6568008dbcb4574790081ccb84610e870a7dfccc43acce4](https://www.virustotal.com/gui/file/ea183c25ea97ec4ba6568008dbcb4574790081ccb84610e870a7dfccc43acce4) | 2026-12-15 06:53:51 | 6/69 |

All four have four unsupported engines; apelink additionally has one timeout.
None reports a suspicious-category verdict separate from its malicious count.
All five shared engine labels are identical:

| Engine | Shared label |
|---|---|
| Cylance | Unsafe |
| DeepInstinct | MALICIOUS |
| Sophos | Generic ML PUA (PUA) |
| Trapmine | suspicious.low.ml.score |
| VirIT | Win32.Scribble.A |

Other positive results:

| Entry | Additional engine labels |
|---|---|
| cocmd | CrowdStrike `win/malicious_confidence_90% (W)`; Cynet `Malicious (score: 100)`; Google `Detected`; Ikarus `Trojan.Win64.Krypt`; Paloalto `generic.ml`; SentinelOne `Static AI - Suspicious PE`; Symantec `ML.Attribute.HighConfidence` |
| apelink | CrowdStrike `win/malicious_confidence_60% (W)`; Google `Detected`; Ikarus `Trojan.Win64.Krypt`; Tamiza `ML:Win64/Generic.T5` |
| cp.ape | Elastic `malicious (moderate confidence)` |
| echo.ape | Microsoft `Trojan:Win32/Wacatac.B!ml` |

Twenty of the 33 positive engine/file pairs repeat identical labels across
all four utilities. This is consistent with shared runtime or format-related
heuristics, but a shared compromised runtime could also cause correlated
results. There is no consistent specific malware-family attribution. Engine
confidence and detection ratios are not probabilities of infection. The cocmd
report also lists `dfrstxc.exe` as an alternative submitted name; its origin is
unknown, and names alone do not establish provenance or malicious behavior.

## Static byte and PE examination

Python's `zipfile.testzip()` returned no bad entries for the supplied sample
ZIP and all four embedded ZIPs. Every embedded ZIP contains exactly
`.symtab.amd64`, `.symtab.arm64` and `.cosmo`. No additional executable entries
were present in those embedded ZIPs. The embedded symbol tables were parsed
using the tagged [SymbolTable layout](https://github.com/jart/cosmopolitan/blob/5.1.0/libc/runtime/symbols.internal.h).

All four files start with the APE `MZqFpD=` magic, have a PE32+ header at
file offset `0x10ca8`, and have AMD64 ELF magic at `0x11000`. The other ELF
header has AArch64 machine type, at offsets `0xa8000` (cocmd), `0x70000`
(apelink), `0x5c000` (cp.ape) and `0x54000` (echo.ape). The 12288-byte
interval `[0x11000, 0x14000)` is byte-identical across all four files; its
SHA-256 is `800d566344efa1a88670550fa8f12975c71fddbd5560fd859b0be8f917dd5c68`.
This shared loader-region evidence is consistent with the
[APE specification](https://github.com/jart/cosmopolitan/blob/5.1.0/ape/specification.md).
The precise origin and integrity of the shared block have not been verified
by rebuilding it from source.

| PE property | cocmd | apelink | cp.ape | echo.ape |
|---|---:|---:|---:|---:|
| DLL imports | 11 | 5 | 5 | 5 |
| Imported function names | 130 | 88 | 96 | 85 |
| Common imported names | 85 | 85 | 85 | 85 |
| Writable + executable sections | 0 | 0 | 0 | 0 |

The section permissions are RX for `.text`, R for `.rdata`, and RW for
`.idata` and `.data`. NX compatibility is set; `DYNAMIC_BASE` is not set.
The PE declares only two data directories (export and import); no declared
Authenticode security directory is present. These are structural observations,
not a signature-chain validation or a security verdict. APE files have a
nonstandard multi-format layout, so do not treat bytes past the declared PE
data-directory count as populated directories.

## AMD64 code and tagged-source comparison

GNU `objdump -p` and `objdump -d` were used without executing any sample.
The four disassembly outputs contain 333148 lines in total, including headers
and padding; this is not a count of fully reviewed instructions. The embedded
AMD64 symbol intervals were used to identify callers and direct call/jump
targets, including imported API thunks. Symbol names are evidence from the
sample, not independently authenticated source provenance. The following
observations were cross-checked against source at tag `5.1.0`:

- [cocmd entry point](https://github.com/jart/cosmopolitan/blob/5.1.0/tool/build/cocmd.c)
  calls `_cocmd`; the [interpreter](https://github.com/jart/cosmopolitan/blob/5.1.0/libc/system/cocmd.c)
  invokes `fork()` and `execvpe()` in its Windows process/pipeline handling.
  Direct references to the `WriteProcessMemory` import/wrapper in cocmd
  resolve to the wrapper itself and `sys_fork_nt_parent`. The tagged
  [Windows fork implementation](https://github.com/jart/cosmopolitan/blob/5.1.0/libc/proc/fork-nt.c#L231-L330)
  creates a suspended child and copies parent memory into that child as
  part of POSIX fork emulation. `OpenProcess` references outside its wrapper
  resolve to `sys_execve_nt_impl` and `sys_kill_nt`; the former has a
  corresponding [Windows exec implementation](https://github.com/jart/cosmopolitan/blob/5.1.0/libc/proc/execve-nt.c).
- [apelink](https://github.com/jart/cosmopolitan/blob/5.1.0/tool/build/apelink.c)
  has direct calls from `main` to ELF/PE validation, Mach-O generation,
  loader handling, MBR copying and ZIP handling functions. This is consistent
  with an APE linker, not proof that all paths are benign.
- [cp](https://github.com/jart/cosmopolitan/blob/5.1.0/tool/build/cp.c)
  calls `GetOpts`, `Cp`, `tinyprint` and `exit` from `main`, consistent with
  argument parsing and file copying.
- [echo](https://github.com/jart/cosmopolitan/blob/5.1.0/tool/build/echo.c)
  has only `fputs` and `putc` as direct calls from its AMD64 `main`.
  The tagged source prints command-line arguments and optional newline
  to stdout or stderr. The common runtime still contains many more functions.

Across the four binaries, direct references to `SetThreadContext` resolve to
`__sig_killer`. `SuspendThread` and `ResumeThread` references outside the
wrappers resolve to `__sig_killer` and `__sig_stop`, with an additional
`ResumeThread` caller `sys_fork_nt_parent` in cocmd. No separate arbitrary
process-injection path was identified in these selected direct call sites.
This is not a full call graph: indirect calls, runtime dispatch, ARM64 code,
loader paths and the remainder of the linked runtime were not exhaustively
reviewed. A matching source implementation explains the observed mechanism
but is not a reproducible-build attestation.

## Decision and remaining work

Historical upstream reports [#90](https://github.com/jart/cosmopolitan/issues/90)
and [#342](https://github.com/jart/cosmopolitan/issues/342) provide context
for APE antivirus flags; see also the separate [bareiron review](../bareiron/README.md).
The repeated signatures, identical loader region, common imports and selected
source-correlated call sites make format/runtime-related false positives a
plausible explanation for many of the examined detections. The exact triggers
have not been established by the detecting vendors. No finding clears all
four files, the compiler distribution, or programs built by the compiler.

Keep the current package with this warning, retain normal VirusTotal failures
for detections, and do not disable endpoint protection or add exclusions.
Reassess future versions separately. Outstanding validation:

- Independently verify all archive entries, link targets and executable hashes
  against the release; compare the upstream mirror byte for byte.
- Pin source revision, bootstrap compiler, build inputs and environment;
  reproduce all four utilities, compare bytes and investigate differences.
  Do not assume a build made by the unverified toolchain is an independent
  reference. Record any non-reproducible inputs and trusted bootstrap limits.
- If execution is necessary, use a disposable, isolated Windows VM with no
  secrets, shared host directories or personal accounts. Keep protection
  enabled. Record attributed process, file, registry and network activity for
  startup and bounded benign test cases. Do not execute blocked samples merely
  to force a result. Compare with independently built control programs.
- Perform normal unattended Scoop install, compile, update and uninstall tests
  in a clean VM only after the remaining trust questions are addressed.
- Ask the vendors to review the exact hashes if the independent comparison
  supports false positives; retain the original detections and dates.

No samples were executed, no compiler was rebuilt, and no new VirusTotal
requests were made during this static recheck. This report does not claim that
Windows integration or unattended installation has been validated.
