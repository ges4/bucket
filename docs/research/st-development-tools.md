# ST development tools: supplied archive inventory

Research date: 14 December 2026. All ten supplied ZIPs passed CRC testing, including three identical STSW-LINK009 copies and two identical Bridge API copies. The IAR torrent was parsed as metadata only; no tracker or peer contacted and no payload downloaded. No executable, DLL, firmware, or installation script was run. Hashes below are hashes of supplied files, not vendor-published authenticity attestations.

| Archive | Bytes | SHA-256 |
|---|---:|---|
| stsw-link009.zip (three copies) | 5329298 | `df015c7760f974e9da0f4c5a098d62c72157ea45cd0e80694eb47ab7ef28352b` |
| stm8cubemx.zip | 24379920 | `bb2a967d78787535554e4f7a1256aea8a957e011a926539e4d89bac20101f561` |
| stm32cubeprg-win64-v2-20-0.zip | 260276497 | `9bba204df1e03714b81d742fe9954c3850d8fb48998305ca56ff8a2670f04cee` |
| stm-studio-stm8.zip | 14176485 | `66256cf420d0e8fe7205be26cf786dce0637e367391096f6c1671b8e2c2539f7` |
| ST-Link-V2-1-master.zip | 57870792 | `8c8b105229f73a6d0ff655c4b7ce982d4f12a0fc1c58cbf211d5c7820a456d54` |
| stsw-link004.zip | 26611669 | `c09a492f6df526149eafc20ec3e72b1ed3decb2f5d6d368af65044a1a759f86c` |
| stlink-v3-bridge-v1-2-0.zip (two copies) | 733671 | `af26c949a244026732f7d66d64224c47224cd79d9355690f089034ba9242424f` |

## Package decisions

| Candidate | Evidence and scope | Decision |
|---|---|---|
| ST-LINK-USB-Driver | Official product [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html) 2.0.2; 3 INFs and 6 CATs, x86/x64 | Prioritize; see [driver evidence](st-link-usb.md) |
| STM8CubeMX | [ST product](https://www.st.com/en/development-tools/stm8cubemx.html) 1.5.0; supplied README describes configuration/report tool, Java >= 1.7.0_45, Windows XP x86 and Windows 7/8 x86/x64. No modern Windows certification established | Legacy package candidate; verify local-download terms, Java runtime and installer extraction; do not assume x64 payload from x86 launcher |
| STM32CubeProgrammer | [ST product](https://www.st.com/en/development-tools/stm32cubeprog.html) currently lists 2.24.0 Win32/Win64; supplied ZIP labelled 2.20.0 | Obtain current release, verify signature and unpacking, GUI/CLI paths and separate drivers. Supplied older installer is evidence only |
| STM-STUDIO-STM8 | [ST product](https://www.st.com/en/development-tools/stm-studio-stm8.html) lists 3.6.0; supplied STMStudio_setup.exe does not itself establish version | Legacy monitoring tool; verify exact version, installer payload and clean uninstall |
| STM32-ST-LINK-Utility | [STSW-LINK004](https://www.st.com/en/development-tools/stsw-link004.html) 4.6.0; ZIP contains setup.exe in matching folder | Legacy programmer; verify setup type, signature/provenance, bundled driver conflicts and uninstall |
| STLINK-V3-BRIDGE | [ST bridge API](https://www.st.com/en/development-tools/stlink-v3-bridge.html); version.txt 1.2.0, CHM manual, C++ sources, Visual Studio 2019 example and x64 STLinkUSBDriver.dll | SDK/data package, not an INF driver or standalone GUI; preserve source and docs, do not add DLL to system directories. Verify licence and current release |
| ST-Link-V2-1-master | Third-party board design repository, hardware docs, firmware and older utilities; older nested driver not current | Research only; do not package or flash supplied bootloader or redistribute bundled vendor files |
| IAR Embedded Workbench STM8 | Torrent metadata references an installer and a crack directory with executables/DLLs | Reject this source. Research only [official licensed installer or trial](https://www.iar.com/embedded-development-tools/free-trials); no torrent download or license bypass |

## Windows binary signature triage

Static PE header inspection shows three unsigned outer installers (no embedded PE certificate table). This does not establish that their inner payloads are unsigned or malicious; provenance and runtime review are still required. The CubeProgrammer x86 setup launcher (not proof of payload architecture) and Bridge DLL contain embedded certificates identifying STMicroelectronics International N.V.; this is not a complete Authenticode validation.

| File | SHA-256 | Embedded certificate table |
|---|---|---|
| SetupSTM8CubeMX-1.5.0.exe | `cae2f5cec41440ab244d1a1f0ed14c1aec3696db999a0bc5f88fe794092b2aa0` | Absent |
| SetupSTM32CubeProgrammer_win64.exe | `c8200281a70b95360a55b9e053891fb547e12d28b47efcf080c6b1c01d0ea7e4` | Present |
| STMStudio_setup.exe | `4386bf9e2ba2554c572518c5ca5eda22b03afbb6081b4e2848bb4087c86b5833` | Absent |
| STM32 ST-LINK Utility v4.6.0/setup.exe | `fdd5126ee48dfce9cc3b1fb96861ca295ea1094cabae30ab879871fa2efa0a05` | Absent |
| STLinkUSBDriver.dll (Bridge Visual2019 x64/Debug) | `db2800012907698a2e90b16234cf7048fa772dbead93e7c09cc5438a1e7f580c` | Present |

No fresh VirusTotal reports, installer runtime, upstream byte equivalence or all-bucket comparison established. ST download conditions must be respected; use the existing CubeIDE local-download pattern where no public URL is available. The archive files themselves are not redistributed. The SDK and legacy applications remain separate from driver metapackages.

[ST-LINK driver](st-link-usb.md) · [Research index](README.md)

## Remaining tasks

- [ ] **STLINK-V3-BRIDGE**: Supplied API SDK 1.2.0, C++ source, CHM and x64 DLL; vendor now lists 1.3.0. Obtain current archive and verify licence and DLL signature; data/SDK package, not driver. See [ST tools research](st-development-tools.md).

- [ ] **STM32-ST-LINK-Utility**: STSW-LINK004 4.6.0 supplied; unsigned outer setup; review legacy installer, bundled drivers and conflicts. See [ST tools research](st-development-tools.md).

- [ ] **STM-STUDIO-STM8**: ST lists 3.6.0; supplied unsigned setup requires version/provenance, installer type and removal review. See [ST tools research](st-development-tools.md).

- [ ] **STM32CubeProgrammer**: Supplied Win64 2.20.0 archive inspected; ST currently lists 2.24.0 Win32/Win64. Obtain current official release(s), verify Authenticode and extraction; separate USB drivers from GUI/CLI. See [ST tools research](st-development-tools.md).

- [ ] **STM8CubeMX**: Official 1.5.0 ZIP inspected; unsigned outer installer, Java prerequisite and legacy OS support; inspect installation payload, licence and current Windows compatibility. See [ST tools research](st-development-tools.md).
