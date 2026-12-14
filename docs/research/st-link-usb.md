# ST-LINK USB driver (STSW-LINK009)

Research date: 14 December 2026.

## Official distribution

[STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html) is listed as version 2.0.2. ST documents signed drivers and WinUSB coinstallers for Windows 10/11 x86 and amd64. ARM64 is not listed; do not infer support from the use of WinUSB alone. The website describes a myST sign-in or email download flow. No unrestricted official ZIP URL or archive bytes have been verified in this review. Respect the vendor's download conditions and do not redistribute gated files.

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

## Proposed standalone package

Use a user-downloaded STSW-LINK009 archive if no permitted public direct download exists, following the existing CubeIDE local-download pattern. Keep a version-specific SHA-256 for the actual archive; verify exact signed INFs and CATs and inspect the supplied installation script before choosing PnPUtil or the official installer. Do not execute legacy coinstallers unnecessarily or assume direct INF staging is equivalent until tested. No force binding, no certificate import, and only remove matching published INFs demonstrably added by the package. Keep unrelated debug/VCP/DFU interfaces separate.

Next: download 2.0.2 from the official product page, send the ZIP (often named en.stsw-link009.zip), calculate SHA-256 and CRC, enumerate the actual INF model sections and catalog signatures, verify license and x86/x64 payloads, compare with CubeIDE's embedded files where available. Then test fresh Windows installation and removal. ARM64, exact hardware IDs, archive hash, VirusTotal and package runtime are not verified. No manifest was published by this research step.

STM32-Drivers-All remains pending until this dependency and native DFU scope are settled.

[Board coverage](embedded-board-coverage.md) · [Research index](README.md)
