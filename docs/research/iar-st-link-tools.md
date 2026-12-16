# IAR and ST-LINK ecosystem: package candidates

Research date: 14 December 2026. This is a catalog and packaging feasibility review, not a verified set of installers. Existing binary evidence is in [ST development tools](st-development-tools.md) and [ST-LINK USB driver](st-link-usb.md). [STM32CubeIDE](../packages/stm32cubeide.md) is already packaged.

## IAR

The [official evaluation catalog](https://www.iar.com/embedded-development-tools/free-trials) lists the following 13 Embedded Workbench editions. Evaluation licensing is free for 14 days, non-commercial only, with C-STAT and library source excluded. C-RUN is limited for Arm and RX. Use a user-obtained official installer and legitimate license; do not redistribute gated files, keys or patched executables. The previously supplied STM8 torrent is rejected as a source.

| Proposed package | Target |
|---|---|
| IAR-EWARM | Arm |
| IAR-EWSTM8 | STM8 |
| IAR-EWRISCV | RISC-V |
| IAR-EWAVR | AVR |
| IAR-EWAVR32 | AVR32 |
| IAR-EW430 | MSP430 |
| IAR-EW8051 | 8051 |
| IAR-EWRX | Renesas RX |
| IAR-EWRL78 | Renesas RL78 |
| IAR-EWRH850 | Renesas RH850 |
| IAR-EWV850 | Renesas V850 |
| IAR-EWM16C | M16C/R8C |
| IAR-EW78K | Renesas 78K |

The [Workbench product page](https://www.iar.com/embedded-development-tools/iar-embedded-workbench) also lists legacy architectures available by request: ColdFire, CR16C, H8, HCS12, M32C, MAXQ, R32C, S08, SAM8 and SH. Record as conditional candidates only; availability of trials or current Windows-compatible installers is not established.

The [Build Tools matrix](https://www.iar.com/embedded-development-tools/iar-build-tools) lists Arm, RISC-V, RL78, RH850, RX and AVR. Proposed IAR-Build-Tools-ARM, -RISCV, -RL78, -RH850, -RX and -AVR. Confirm Windows builds individually rather than assuming Linux/container editions can be installed on Windows. Do not mix functional-safety-certified and ordinary releases or alter certified toolchains. See [Arm installation documentation](https://updates.iar.com/FileStore/STANDARD/001/003/387/arm/doc/infocenter/installation.ENU.html) for the network-license prerequisite for that release.

| Other product or integration | Packaging decision |
|---|---|
| IAR Visual State | Separate trial in the official evaluation catalog; local installer candidate |
| IAR License Server Tools (LMS2) | Separate network license service; [historical official update](https://updates.iar.com/?key=c61afc353eec4c9cb43646b950065df6&version=2.18); current release, service account, firewall, upgrade and license compatibility to verify |
| License Manager / Light License Manager / dongle driver | Inspect official product payloads, driver signatures and licensing; separate only when supported by vendor |
| C-SPY, C-STAT, C-RUN, compiler, assembler, ILINK/XLINK, ielftool, IarBuild | Product components, not independent downloads by default; expose useful CLIs without conflicting shims between architectures |
| [iar-vsc-build](https://github.com/iarsystems/iar-vsc-build), [iar-vsc-debug](https://github.com/iarsystems/iar-vsc-debug), Eclipse plugins | IDE-managed extensions, document install path and dependency requirements; no duplicate IDE packages |
| [cspy-mcp](https://github.com/iarsystems/cspy-mcp) | Python MCP bridge to C-SPY Thrift services; verify release/lockfile, license, local transport, authorization and matching licensed debugger; do not expose debug service publicly |
| cspy-py / documentation MCP | Leads only; exact official distribution and licensing not verified in this pass |
| [C-SPY Target Access demo](https://github.com/IARSystems/cspy-target-access-demo) | Example for SDK included in Workbench, not standalone debugger |
| I-jet / I-jet Trace | Physical probes; investigate actual separately distributed driver or firmware tools, not hardware metapackages |

For each IAR edition: establish current vendor version, installer and host architecture, signature and SHA-256, license type, coexistence of versions, registry and user data, upgrade/uninstall, driver selection, file associations and whether an official update feed works. Prefer separate architecture-specific products over a single misleading alias. Avoid unattended upgrade of a pinned licensed toolchain. The [Arm installation requirements](https://updates.iar.com/FileStore/STANDARD/001/003/793/arm/doc/infocenter/installation.ENU.html) specify 64-bit Windows 10/11 for that release; do not extrapolate to older editions.

## Official ST-LINK software

| Candidate | Official source / observed version | Packaging decision |
|---|---|---|
| ST-LINK-USB-Driver | [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html), 2.0.2 (existing research) | Global driver only; exact INF/CAT, Windows trust and staging still pending; no assumed ARM64 |
| ST-LINK-Firmware-Upgrade | [STSW-LINK007](https://www.st.com/en/development-tools/stsw-link007.html), 3.18.12 | Inspect Windows launcher, Java/runtime and archive; never flash probe automatically on install/update |
| STM32-ST-LINK-Utility | [STSW-LINK004](https://www.st.com/en/development-tools/stsw-link004.html), supplied 4.6.0 | Legacy application; inspect bundled driver and silent extraction |
| ST-LINK-Server | [ST-LINK-SERVER](https://www.st.com/en/development-tools/st-link-server.html), 2.1.1 | Shared access to hardware; inspect process/service, bind address and port; not GDB server |
| STLINK-V3-BRIDGE | [bridge API](https://www.st.com/en/development-tools/stlink-v3-bridge.html?id=TN1235&rt=tn), 1.3.0; supplied 1.2.0 | SDK source/docs and libraries for V3/V3PWR; verify latest archive and license; no system DLL copying |
| ST-LINK-GDB-Server | Component of [STM32CubeCLT](https://www.st.com/en/development-tools/stm32cubeclt.html) / CubeIDE | Prefer CLT or a documented component launcher; standalone only if permitted; avoid extracting proprietary files for redistribution |

## STM8/STM32 adjacent software

ST catalogs: [STM8](https://www.st.com/en/development-tools/stm8-software-development-tools/products.html), [STM32](https://www.st.com/en/development-tools/stm32-software-development-tools/products.html), [programmers](https://www.st.com/en/development-tools/stm32-programmers/products.html).

| Candidate | Evidence / next action |
|---|---|
| [STM32CubeProgrammer](https://www.st.com/en/development-tools/stm32cubeprog.html) | Existing research lists 2.24.0; supplied 2.20.0. Current signed archive, CLI/GUI and driver separation |
| [STM32CubeCLT](https://www.st.com/en/development-tools/stm32cubeclt.html) | Windows 1.23.0, release note dated 16 Nov 2026; inventory GCC, GDB, GDB server, programmer and licenses; compare [announced bundle-manager direction](https://community.st.com/stm32cubeide-for-visual-studio-code-mcus-133/the-future-of-stm32cubeclt-164398) without assuming CLT is already deprecated |
| [STM32CubeMX](https://www.st.com/en/development-tools/stm32cubemx.html) | GUI configurator, local download and Java/payload review |
| [STM32CubeMonitor](https://www.st.com/en/development-tools/stm32cubemonitor.html) | Windows listing 1.13.0; inspect Node-RED/runtime, settings, listener and update |
| [STM32CubeMonPwr](https://www.st.com/en/development-tools/stm32cubemonpwr.html) | Power monitor supporting V3PWR; catalog lists 1.2.0, confirm latest Windows installer |
| [STM32CubeMonRF](https://www.st.com/en/development-tools/stm32cubemonrf.html) | RF measurement; ST catalog references 2.20.0 release note, confirm Windows distribution |
| [STM32CubeMonUCPD](https://www.st.com/en/development-tools/stm32cubemonucpd.html) | USB-C/PD monitor; catalog lists 1.2.0, confirm latest Windows installer |
| [STM8CubeMX](https://www.st.com/en/development-tools/stm8cubemx.html) | Supplied 1.5.0; legacy Java requirements |
| [STVD-STM8](https://www.st.com/en/development-tools/stvd-stm8.html), [STVP-STM8](https://www.st.com/en/development-tools/stvp-stm8.html) | ST MCU Toolset includes IDE, assembler/linker and programmer; STVP lists 42.0.0. Compare installer contents before deciding split or aliases |
| [STVP-STM32](https://www.st.com/en/development-tools/stvp-stm32.html) | 42.0.0 listed, replaced by CubeProgrammer; check whether same Toolset distribution |
| [STVP-LIB-STM8](https://www.st.com/en/development-tools/stvp-lib-stm8.html), [STVP-LIB-STM32](https://www.st.com/en/development-tools/stvp-lib-stm32.html) | Programming SDKs, STM32 superseded; source/library packages only if useful and licensed |
| [STM-STUDIO-STM8](https://www.st.com/en/development-tools/stm-studio-stm8.html), [STM-STUDIO-STM32](https://www.st.com/en/development-tools/stm-studio-stm32.html) | Legacy monitors; exact version and runtime review |
| [STSW-STM32103](https://www.st.com/en/development-tools/stsw-stm32103.html) | Legacy trace-tool lead; exact payload and compatibility not established |
| ST-MCU-FINDER-PC | Supplied 6.1.0 reported in preceding archive review; former [product page](https://www.st.com/en/development-tools/st-mcu-finder-pc.html) redirects to MCU portfolio. Archive-only candidate, verify end-of-support date and hash independently before manifest |
| STM32CubeIDE | Already in bucket; no duplicate. Review optional ST-LINK and SEGGER components separately |

Not all adjacent software uses ST-LINK directly. Keep device firmware, driver installation, debuggers, SDKs and IDEs independent; no automatic device flashing or blanket replacement of vendor drivers.

## Open-source alternatives

| Project | Windows packaging route to investigate | Main/Extras comparison |
|---|---|---|
| [stlink](https://github.com/stlink-org/stlink) | Upstream Windows archives; one package with available st-flash, st-info, st-util, st-trace, st-server and GUI if shipped; inspect release architecture and libusb | [Main 1.9.0](https://github.com/ScoopInstaller/Main/blob/master/bucket/stlink.json) |
| [stm8flash](https://github.com/vdudouyt/stm8flash) | SWIM tool; check official Windows assets or reproducible pinned build | No exact-name Main/Extras manifest |
| [pystlink](https://github.com/pavelrevak/pystlink) | Python tool for ST-LINK/V2; verify release/Python dependencies and USB backend | No exact-name Main/Extras manifest |
| [OpenOCD](https://github.com/openocd-org/openocd) | Windows build provenance, scripts and GDB integration; don't install alternate USB driver automatically | [Main 0.12.0](https://github.com/ScoopInstaller/Main/blob/master/bucket/openocd.json) |
| [pyOCD](https://github.com/pyocd/pyOCD) | Python CLI/library; isolated environment, target packs/cache and probe compatibility | No exact-name Main/Extras manifest |
| [probe-rs](https://github.com/probe-rs/probe-rs) | Rust tools; Windows release contents, supported probes and CLI shims | [Main 0.32.0](https://github.com/ScoopInstaller/Main/blob/master/bucket/probe-rs.json) |
| [Cortex-Debug](https://github.com/Marus/cortex-debug) | VS Code extension; document rather than duplicate extension manager | Not checked |

Comparison is based on exact manifest paths in Main/Extras for the six CLI projects and CubeProgrammer/CubeMX (no exact matches for the latter two); other names and all-bucket search remain unverified. Versions in the comparison are manifest versions, not necessarily latest upstream versions. Check licenses, upstream releases and asset hashes before publishing.

## Next steps

1. Prioritize ST-LINK driver validation and STSW-LINK007, ST-LINK Server, CubeCLT, stlink and stm8flash.
2. Obtain official latest Windows archives or authorized local installers, verify integrity, signatures, terms and architecture; compare with existing packages and other buckets. Never mirror gated proprietary binaries without permission.
3. Review installer/service behavior, persistence, associations, conflict and removal handling. Driver packages require global install, signature-policy checks and hardware tests.
4. Only then create manifests, SHA256SUMS and package pages; run Windows Scoop tests and check existing VirusTotal reports. No downloads, fresh hashes, signatures, VT checks or Windows runtime tests were performed for this catalog pass. GitHub web retrieval for cspy-mcp and cspy-py failed; the former is corroborated by indexed repository documentation, the latter remains a lead.

[Research index](README.md) · [TODO](../../TODO.md)

## Remaining tasks

IAR and ST-LINK ecosystem (14 Dec 2026): see [catalog and packaging research](iar-st-link-tools.md). Names below are proposals, not published manifests.

- [ ] **IAR Embedded Workbench editions**: official 14-day non-commercial trials via vendor registration. Separate architecture packages: `IAR-EWARM`, `IAR-EWRISCV`, `IAR-EWAVR`, `IAR-EWAVR32`, `IAR-EW430`, `IAR-EW8051`, `IAR-EWRX`, `IAR-EWRL78`, `IAR-EWRH850`, `IAR-EWV850`, `IAR-EWM16C`, `IAR-EW78K`; STM8 is tracked below. Verify licensed official Windows installers, versions, signatures, side-by-side installation, shared components and conflicting CLI shims.
- [ ] **IAR legacy Workbench editions**: ColdFire, CR16C, H8, HCS12, M32C, MAXQ, R32C, S08, SAM8 and SH; vendor lists by-request availability. Conditional on legal installer and Windows compatibility.
- [ ] **IAR Build Tools**: separate Arm, RISC-V, RL78, RH850, RX and AVR packages if official Windows distributions exist; licensed headless builds, no automatic changes to certified toolchains.
- [ ] **IAR Visual State** and **IAR License Server Tools (LMS2)**: separate official distributions; inspect installer, license, network service and upgrade compatibility. Check License Manager, Light License Manager and dongle driver only if separately distributed.
- [ ] **IAR integrations**: `iar-vsc-build`, `iar-vsc-debug`, Eclipse plugins, `cspy-mcp`, C-SPY Target Access SDK/demo; document extensions and bundled tools rather than duplicating them. Verify cspy-py and documentation MCP distribution before considering separate packages.
- [ ] **ST-LINK-Firmware-Upgrade**: STSW-LINK007 3.18.12; inspect official Windows archive/runtime; never flash hardware during installation or update.
- [ ] **ST-LINK-Server**: 2.1.1; inspect standalone installer, network binding and service behavior. Distinct from **ST-LINK-GDB-Server**, which should be exposed through CubeCLT/IDE unless standalone distribution is permitted.
- [ ] **STM32CubeCLT**: Windows 1.23.0; inspect bundled programmer, GDB server, GCC/GDB and licensing, overlap with CubeIDE and CubeProgrammer; follow official bundle-manager transition.
- [ ] **STM32CubeMX**: official configurator; verify installer, Java/runtime, settings and updates.
- [ ] **STM32CubeMonitor**, **STM32CubeMonPwr**, **STM32CubeMonRF**, **STM32CubeMonUCPD**: separate monitoring tools; catalog evidence and versions in research; check exact Windows assets and runtimes.
- [ ] **STVD-STM8**, **STVP-STM8**, **STVP-STM32**: ST MCU Toolset may share one distribution; inspect contents before choosing independent manifests or aliases. STM32 STVP superseded by CubeProgrammer.
- [ ] **STVP-LIB-STM8**, **STVP-LIB-STM32**, **STM-STUDIO-STM32**, **STSW-STM32103**: legacy SDKs/monitor/trace tools; confirm license, release, actual payload and Windows compatibility.
- [ ] **ST-MCU-FINDER-PC**: supplied 6.1.0 reported; old product page redirects to MCU portfolio. Verify archive hash, support status and lawful local-installer route; archive-only candidate.
- [ ] **stlink**, **OpenOCD**, **probe-rs**: official Main has 1.9.0, 0.12.0 and 0.32.0 respectively at review time. Research upstream Windows releases, licenses, shims and driver interaction; one stlink package for shipped tools.
- [ ] **stm8flash**, **pystlink**, **pyOCD**: verify upstream Windows build or isolated Python route, dependencies, licenses and USB backend; no exact-name Main/Extras manifests found.
- [ ] **Cortex-Debug**: VS Code extension; document extension-manager installation and debugger dependencies, not an independent IDE package.

- [ ] **IAR Embedded Workbench STM8 (official only)**: Research licensed vendor installer/trial. Supplied torrent references crack files and is rejected; no peer download. See [ST tools research](st-development-tools.md).
