# ST-LINK USB driver (STSW-LINK009)

Research date: 14 December 2026.

## Official distribution

[STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html) is listed as version 2.0.2. ST documents signed drivers and WinUSB coinstallers for Windows 10/11 x86 and amd64. ARM64 is not listed; do not infer support from the use of WinUSB alone. The website describes a myST sign-in or email download flow. No unrestricted official ZIP URL has been verified. Three supplied ZIP copies were inspected and match byte-for-byte by SHA-256. Respect the vendor's download conditions and do not redistribute gated files.

| Hardware | Interface / requirement |
|---|---|
| ST-LINK/V2 | Debug; ST instructs installing the driver before connecting |
| ST-LINK/V2-1 | Debug and, depending on board, VCP; install before connection as directed by ST |
| STLINK-V3 | Debug, bridge and VCP where provided; vendor driver optional for custom COM-port names according to ST |
| STM32 Nucleo / Discovery / evaluation boards | Depends on embedded ST-LINK revision |
| STM32 native ROM DFU | Separate USB interface; do not assume STSW-LINK009 covers it |

See the [official product description](https://www.st.com/en/development-tools/stsw-link009.html) and [download flow](https://www.st.com/en/development-tools/stsw-link009.html?id=TN1235&rt=tn). The official [firmware update utility STSW-LINK007](https://www.st.com/en/development-tools/stsw-link007.html) is a different product. Do not mix firmware updates with driver staging.

## Existing bucket integration

[STM32CubeIDE](../packages/stm32cubeide.md) 2.3.0 already uses a user-supplied official archive and [Install-STM32CubeIDE.ps1](../../scripts/stm32cubeide/Install-STM32CubeIDE.ps1) to verify ST's installer signature and unpack it. It keeps ST-LINK and SEGGER setup files in the IDE's setup subfolder without executing them. That does not install either driver or establish the embedded driver's version. A separate driver package must not require installing the entire IDE.

## Supplied archive evidence

All three supplied ZIPs (stsw-link009.zip, stsw-link009-2.zip, stsw-link009 (2).zip) are 5,329,298 bytes, with SHA-256 `df015c7760f974e9da0f4c5a098d62c72157ea45cd0e80694eb47ab7ef28352b`. All 20 entries passed CRC testing. The three INFs declare DriverVer=04/01/2021,2.02 (the vendor product version is 2.0.2). No ARM64 models or payloads are present. The amd64 and x86 coinstaller DLLs and DPInst binaries have corresponding PE machine codes 8664 and 014C. No vendor setup was executed.

| INF | Active unique IDs per architecture | SHA-256 |
|---|---:|---|
| stlink_dbg_winusb.inf | 12 | `8f4fc247f28503300cef0e4fd2ba1ff87ecb35790a152da072f8c8451255bd61` |
| stlink_bridge_winusb.inf | 3 | `3a97705bc06a90e90cc12224127d2838f21fb2954c1b6b14314cc7937469e270` |
| stlink_VCP.inf | 10 | `a7faff1014716865e5d7458977ac94b95295108558fee0c830f984f23942c33d` |

All IDs use USB VID_0483. Suffixes are listed below; the two architecture sections have identical ID sets.

| Debug / USB loader | Bridge | Virtual COM port |
|---|---|---|
| 3748, 374D, 3755 | 374F MI_04 | 374A MI_02 |
| 374A MI_00 and MI_01 | 3753 MI_03 | 374B MI_02 |
| 374B MI_00, 374E MI_00 | 3757 MI_03 | 374E MI_02 |
| 374F MI_00, 3752 MI_00 | — | 374F MI_02 |
| 3753 MI_00, 3754 MI_00 | — | 3752 MI_01 |
| 3757 MI_00 | — | 3753 MI_01 and MI_04 |
| — | — | 3754 MI_01 |
| — | — | 3757 MI_01 and MI_04 |

None is the STM32 ROM DFU VID_0483&PID_DF11. The debug and bridge INFs use inbox WinUSB.sys with KMDF 1.9 and legacy WDF/WinUSB coinstallers; VCP uses inbox usbser.sys. The included quiet batch calls dpinst_x86.exe /q or dpinst_amd64.exe /q. Direct PnPUtil staging of the three exact INFs without /install or /force is a proposed alternative, not a proven equivalent to DPInst; actual binding may trigger coinstaller behavior. Do not edit INF files to remove coinstallers, because this invalidates catalog coverage.

| Catalog | SHA-256 |
|---|---|
| stlinkdbgwinusb_x64.cat | `57dddb5f1b4e7b22d0ed2d37fc31e06bcee0ae5d956975693550563d347638a0` |
| stlinkdbgwinusb_x86.cat | `5de4ab39be95d4064b10e668d9a6c23589c6fc104743b2868be6a92a08ee37f3` |
| stlinkbridgewinusb_x64.cat | `25093d0fd0a51a5b735d5da236fbb38704e4eeb5c035c5ba79cf94cf45080daf` |
| stlinkbridgewinusb_x86.cat | `cf93d88b9e7b84bce01db9ae5ff62d5390aa18538cf895773e7c4765dbb83cc9` |
| stlinkvcp_x64.cat | `0e8510316270a5a46fd925b2b01d2c104406d4c98f42d2f2000a5e90257bf9e5` |
| stlinkvcp_x86.cat | `c0e7ea851bba63a840eb52fccd7966adfef9a54eedb5d96850eee02d91ba3782` |

All six PKCS#7 content signatures verified with OpenSSL smime -verify -noverify. Embedded certificates identify STMicroelectronics International N.V., issued by DigiCert Trusted G4 Code Signing RSA4096 SHA384 2021 CA1. This is not a Windows trusted chain, revocation or kernel policy check and not a WHQL claim. Raw INF SHA-256 bytes were not found in the decoded catalogs; this alone does not establish a mismatch (catalog digest algorithms/format may differ). Verify catalog membership with SignTool and actual staging on Windows. Do not disable signature enforcement or import certificates to make the package work.

A third-party ST-Link-V2-1-master archive contains a nested driver ZIP (5,343,466 bytes, SHA-256 `687e82e3b5cdf956fca1306edd387ab04a454678568ea40a09a3e913e7bb14f8`). All three INFs and all six CATs differ from the supplied STSW-LINK009; nested INF versions are 2.01 (debug/VCP) and 1.00 (bridge), dated 8 June 2017. The six coinstaller/DPInst binaries match, but the nested archive is not a byte-identical current mirror. Do not use it as the production source.

```mermaid
flowchart TD
    A["STSW-LINK009 2.0.2"] --> B["Debug / loader INF (12 IDs)"]
    A --> C["Bridge INF (3 IDs)"]
    A --> D["VCP INF (10 IDs)"]
    B --> E["Windows WinUSB"]
    C --> E
    D --> F["Windows usbser"]
    G["STM32 native ROM DFU"] -. separate .-> H["DFU driver review"]
```

[Other supplied STM8/STM32 tools](st-development-tools.md) are tracked separately.

## Proposed standalone package

Use a user-downloaded STSW-LINK009 archive if no permitted public direct download exists, following the existing CubeIDE local-download pattern. Keep a version-specific SHA-256 for the actual archive; verify exact signed INFs and CATs and inspect the supplied installation script before choosing PnPUtil or the official installer. Do not execute legacy coinstallers unnecessarily or assume direct INF staging is equivalent until tested. No force binding, no certificate import, and only remove matching published INFs demonstrably added by the package. Keep unrelated debug/VCP/DFU interfaces separate.

Next: verify all six CATs on Windows, check kernel-policy and catalog membership with the Windows SDK where available, confirm the applicable download licence, then test direct staging with PnPUtil on modern Windows. ARM64, VirusTotal, device binding, removal, and equivalence to CubeIDE's embedded driver remain unverified. No manifest was published by this research step.

STM32-Drivers-All remains pending until this dependency and native DFU scope are settled.

[Board coverage](embedded-board-coverage.md) · [Research index](README.md)

## Remaining tasks

- [ ] **ST-LINK-USB-Driver — validation**: Initial package implemented; live Scoop lifecycle, physical binding and x86 validation pending. [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html), ST-LINK/V2, V2-1, V3, Nucleo and Discovery. Vendor lists 2.0.2, Windows 10/11 x86/x64; ARM64 not documented. Download through myST or emailed link; obtain original ZIP, verify hashes, INF/CAT, exact hardware IDs, license and coinstaller behavior. Existing STM32CubeIDE extracts but does not run driver setups. See [ST-LINK research](st-link-usb.md). Three previously supplied ZIPs and the newly supplied copy match SHA-256 df015c7760f974e9da0f4c5a098d62c72157ea45cd0e80694eb47ab7ef28352b; all CRCs and six ST PKCS#7 content signatures passed. Three INF versions 2.02 (2021-04-01), 25 distinct IDs total, x86/x64. Maintainer's Windows PowerShell 7.7.1 log (14 Dec 2026) confirms successful ZIP extraction and Get-AuthenticodeSignature Valid for all six CATs (debug, bridge and VCP, both x86/x64). Windows Authenticode trust confirmed on that host. Subsequent SignTool verify /kp /v /c tests (14 Dec 2026) found all three INFs in both matching architecture catalogs (six pairs), with timestamp verification and SHA-1 catalog member digests, but all six exited 1: Signing Cert does not chain to a Microsoft Root Cert. ST signer certificate expired 13 Jan 2023; all six signatures timestamped 15 Mar 2022. No Microsoft kernel-policy pass or WHQL claim. The packages use inbox WinUSB.sys/usbser.sys, so distinguish catalog Authenticode/PnP signing from kernel binary loading; see [Microsoft PnP signing requirements](https://learn.microsoft.com/en-us/windows-hardware/drivers/install/pnp-device-installation-signing-requirements--windows-vista-and-later-). Maintainer's subsequent SignTool /pa /v /c log (14 Dec 2026) confirms all six architecture-specific INF/catalog pairs successfully verified, exit code 0, zero warnings and errors; /kp failure remains recorded. Maintainer's PnPUtil /add-driver test (14 Dec 2026) succeeded for all three unmodified INFs without /install or /force, exit code 0 each. Newly published oem68.inf (debug), oem69.inf (bridge), oem70.inf (VCP) matched the original INF SHA-256 values exactly. PnPUtil reports driver version 2.2.0.0 (1 Apr 2021), signer STMicroelectronics International N.V., Legacy, WHCP Unknown. Windows displayed an interactive publisher confirmation; the screenshot shows Always trust software from this publisher checked, but final persistent trust-store state was not checked. Document possible interaction, never automatically import a publisher certificate or suppress the security prompt. Stage-only installation demonstrated on the maintainer host, not actual device binding or x86 runtime. Maintainer's subsequent removal test (14 Dec 2026) succeeded for all three newly staged, hash-matched OEM INFs in reverse order using PnPUtil /delete-driver without /force or /uninstall, exit code 0 each. Do not hardcode OEM numbers in the manifest; track ownership and hash, preserve preexisting packages. Stage/remove cycle demonstrated on one Windows host; physical binding, coinstaller behavior, x86 runtime and Scoop lifecycle remain untested. Official product page identifies SLA0048; exact applicable archive terms and any redistribution rights still need review. Use the user's original local archive, not a mirrored binary. VirusTotal report URL inaccessible via web retrieval; verdict unknown. Never disable signature enforcement or import certificates to make the package work. Add ST-LINK-Driver search alias after the base package is verified.
- [ ] **ST-LINK-USB-Driver — CI update tracking**: Integrate a custom `checkver` into the existing Excavator schedules and reuse the [Custom downloads](../automation.md#custom-downloads) review/approval architecture where appropriate; do not add a separate workflow. Track the STSW-LINK009 vendor version and detect same-version archive replacements when a lawful, accessible source or supplied local ZIP permits it. Investigate official metadata access and distinguish a failed check from an unchanged release. The current custom payload v1 and candidate/updater scripts only support the registered public HTTPS SiLabs provider; extend them deliberately for the gated/local ST archive, or use a metadata-only check with manual archive acquisition. Never bypass myST access or accept unreviewed hashes. Validate ZIP integrity, SHA-256, INF/CAT membership and signatures, hardware IDs, architecture, licensing and driver conflicts before approval; report new candidates through the existing CI review path. Update the manifest, version-specific installer pins and actual archive checksum index together after explicit approval; test scheduled detection, same-version replacement, failed checks, downgrade rejection, rollback and Scoop upgrade/ownership preservation. Do not automatically install drivers, change trust settings or flash firmware in CI.
