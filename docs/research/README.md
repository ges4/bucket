# Research

- [`kon-boot.md`](kon-boot.md) documents paid and free editions, official domains and the distribution restrictions behind the packaging decision.

- [`minstall.md`](minstall.md) tracks standalone MInstAll releases and the 1.0.2.4 shell distributed with software collections.

- [`jinnsliveusb.md`](jinnsliveusb.md) covers the 11.8 release and standalone USB builder requirements.

- [`panzoid.md`](panzoid.md): Windows launcher options, browser requirements and editor shortcut validation.

- [`second-life-viewer.md`](second-life-viewer.md): Default and release-line prerelease packages, third-party viewer candidates, OpenSimulator/Hypergrid research and packaging gates.

- [`unity-assets-explorer.md`](unity-assets-explorer.md): preserved test build, provenance, compatibility and packaging validation.

- [`battlelog-web-plugins.md`](battlelog-web-plugins.md): legacy installer inventory, hashes, historical source leads and packaging gates.

- [`teamspeak.md`](teamspeak.md): historical client and server releases, archive recovery, published hashes and packaging gates.

Research behind some manifests, kept as data where it fits:

- [`manifest-notes.md`](manifest-notes.md): 531-manifest notes audit, maintenance-status relocation, preserved security warnings and static verification.

- [`scoop-search.md`](scoop-search.md): 13 search manifest names, duplicate distributions, upstream source review, remote index dependencies and multisource packaging gates.

- [`nvdriver-windows.md`](nvdriver-windows.md): experimental NVIDIA Windows kernel driver, upstream alpha evidence, signing and rollback gates.

- [`scoop-bucket-recovery.md`](scoop-bucket-recovery.md): interrupted fast-forward evidence, preservation-first recovery, maintenance script audit and regression plan.

- [`anydesk.md`](anydesk.md): Windows release history, free-license session notices, historical binary evidence, security and packaging research.

- [`remote-access-and-out-of-band-management.md`](remote-access-and-out-of-band-management.md): remote desktop and support alternatives, fleet management, Intel AMT, AMD DASH security advisory, IPMI/Redfish, KVM appliances and Windows packaging gates.

- [`mesh-radio/meshapp-crash-consistency.md`](mesh-radio/meshapp-crash-consistency.md): tagged-source profile truncation, controlled Java reproduction and Windows validation plan.

- [`mesh-radio/`](mesh-radio/README.md): Meshtastic alternatives, firmware and board coverage, Ripple history, development tools, multi-boot, Linux radio stacks and accessible standalone pagers.

- [`steamcmd-console-output.md`](steamcmd-console-output.md): historical buffering and console-capture defects, process lifetime, unverified protection hypothesis and Windows validation plan.

- [`update-coverage.md`](update-coverage.md): complete checkver/autoupdate gap audit, 24 misclassified driver metapackages, intentional exceptions and reviewed update strategies.

- [`brand.md`](brand.md): centralized brand metadata, fork identity, existing integration surfaces and migration safety.

- [`tixati-software/`](tixati-software/README.md): hosts, redirects and checked release files of Tixati Software (`Tixati`, `Fopnu`, `DarkMX`, Super Simple Server) and of the WinMX community (`WinMX`). [`bin/update-host-notes.py`](../../bin/update-host-notes.py) refreshes it from the live servers. [`family-tree.md`](tixati-software/family-tree.md) traces where these programs come from.
- [`netfx-1.1.md`](netfx-1.1.md): .NET Framework 1.1 on current Windows: support, where the installers still are (archive.org only), and what a `NetFx-1.1` package would take. No package was made.
- [`steamworks-common-redist.md`](steamworks-common-redist.md): Steam's Steamworks Common Redistributables (App 228980): how Steam runs it, its registry keys, and its 26 depots against this bucket's runtime packages.
- [`mi-unlock.md`](mi-unlock.md): Mi Unlock's version numbers, the newest build of each line, English and Chinese archives with hashes on Xiaomi's two hosts, the batch tool hidden under Mi Unlock names, and other unlock tools.
- [`amazing-online.md`](amazing-online.md): AMAZING RolePlay / Amazing Online: its installer, updater, launcher and the SYSTEM service the launcher installs, the APIs that give their downloads, and what a package would take. No package was made.

- [`bareiron/`](bareiron/README.md): exact Windows release hash, VirusTotal detections, APE structure, sandbox observations, historical CVEs and controlled native-build comparison plan.

- [`cosmocc/`](cosmocc/README.md): exact 5.1.0 archive and child hashes, VirusTotal comparison, common APE loader bytes, AMD64 call-site review and remaining trust checks.

- [`americas-launcher/`](americas-launcher/README.md): archive integrity, VirusTotal reports, the certificate-store Sigma event and the scope of the launcher review.

- [`aegis-claude/`](aegis-claude/README.md): tagged-source security review, network destinations, destructive reset and incomplete rollback, Scoop conflicts and outstanding validation.

- [`heltec-v3-usb.md`](heltec-v3-usb.md): Heltec WiFi LoRa 32 V3 ROM download mode, CP210x USB serial driver, Meshtastic port diagnostics and the 11.6.0 driver update candidate.

- [`heltec-t1-buzzer.md`](heltec-t1-buzzer.md): integrated buzzer, firmware-specific mute controls and diagnostics for unexpected beeping.

- [`heltec-v3-stability.md`](heltec-v3-stability.md): historical Meshtastic and MeshCore lockups, evidence of heap fixes, unresolved cases and a long-duration verification plan.

- [`heltec-usb-drivers.md`](heltec-usb-drivers.md): Heltec and other ESP32 board compatibility, native JTAG versus UART bridge, USB IDs, driver aliases and bundle selection diagrams.

- [`windows-inbox-usb-drivers.md`](windows-inbox-usb-drivers.md): Windows-owned CDC, MSC, UASP and WinUSB validation packages, T1 dependencies and test plan.

- [`mesh-node-usb-drivers.md`](mesh-node-usb-drivers.md): documented mesh-board USB/UF2 aliases, firmware-only candidates and interface exclusions.

- [`wch-ch343ser.md`](wch-ch343ser.md): current WCH 2.2 archive, catalog signature and USB ID overlap.

- [`embedded-usb-drivers.md`](embedded-usb-drivers.md): verified Espressif and WCH archives, overlapping FT2232 IDs and native S2 DFU.

- [`board-driver-bundles.md`](board-driver-bundles.md): USB driver aliases, bundle/architecture matrix, examples and dependency diagram.

- [`embedded-board-coverage.md`](embedded-board-coverage.md): expanded vendor matrix, remaining driver candidates, Windows x64 installation evidence and aria2 fallback.

- [`ftdi-cdm.md`](ftdi-cdm.md): supplied 2.12.36.20 desktop and ARM64 archive hashes, catalog signatures, hardware IDs, licence warning and FT2232 overlap.

- [`st-link-usb.md`](st-link-usb.md): STSW-LINK009 2.0.2 scope, gated source, CubeIDE overlap and standalone packaging plan.

- [`st-development-tools.md`](st-development-tools.md): STM8/STM32 tool archive inventory, hashes, PE signature triage and packaging decisions.

- [`iar-st-link-tools.md`](iar-st-link-tools.md): IAR toolchain editions, licensing, ST-LINK software, STM8/STM32 tools, open-source alternatives and packaging decisions.

- [`hackalice.md`](hackalice.md): eight Windows package candidates, pinned sources, release channels, installer/update boundaries, licence and dependency gates.

- [`virustotal-batch-scanning.md`](virustotal-batch-scanning.md): archive relationship lookups, individual report coverage, quota accounting, opt-in submission boundaries and controlled validation plan.

- [`boorusama.md`](boorusama.md): Windows x64 release metadata, archive packaging, update ownership, user data and outstanding validation.

- [`ckan-dev.md`](ckan-dev.md): official development binaries, rolling S3 downloads, package variants and outstanding acceptance checks.

## Additional research and work plans

- [File associations](file-associations.md)
- [External distribution and package managers](external-package-managers.md)
- [Steam game packaging](steam-games.md)
- [Quake packaging](quake.md)
- [Other games](games.md)
- [Game launchers and tools](game-launchers.md)
- [Apple tools](apple-tools.md)
- [Android tools and flashing](android-tools.md)
- [Qin F22 flashing tools](qin-f22.md)
- [Communication tools](communication.md)
- [Network tools](network-tools.md)
- [Browsers](browsers.md)
- [Document tools](document-tools.md)
- [Media tools](media-tools.md)
- [Desktop tools](desktop-tools.md)
- [OS maintenance](os-maintenance.md)
- [Hardware tools](hardware-tools.md)
- [MATLAB ecosystem and runtimes](matlab.md)
- [Development tools and SDKs](development-tools.md)
- [SEGGER J-Link and driver](segger-j-link.md)
- [Microcontroller tools](microcontrollers.md)
- [esptool.js packaging](esptool-js/README.md)
- [Miles Sound System](miles-sound-system.md)
- [Game development tools](game-development.md), including [Entropier and Source engine compression](game-development.md#entropier-and-source-engine-compression).
- [SDR applications](sdr.md)
- [Reticulum ecosystem](reticulum.md)
- [Frida ecosystem](frida.md)
- [Reverse engineering tools](reverse-engineering.md)
- [Android USB drivers](android-usb-drivers.md)
- [Redistributables](redistributables.md)
- [Databases](databases.md)
- [Fonts](fonts.md)
- [AI tools](ai-tools.md)
- [Microsoft Edge without EdgeUpdate](microsoft-edge.md)
- [UniGetUI icons](unigetui-icons.md)
- [Windows validation](windows-validation.md)
- [Upstream fixes](upstream-fixes.md)
- [CI architecture and implementation roadmap](ci/README.md)
- [CI email alerts and incident recovery](ci/email-alerts.md)
- [Shared check results cache](ci/shared-cache.md)
- [Renovate integration](ci/renovate.md)
- [Authenticode checks](ci/authenticode.md)
- [Supply-chain checks](ci/supply-chain.md)
- [VirusTotal reporting and durable storage](ci/virustotal.md)
- [Link validation](ci/links.md)
- [Package lifecycle checks](ci/package-lifecycle.md)
- [Package quality and availability checks](ci/package-quality.md)
- [Bucket statistics](ci/statistics.md)
- [Package and repository badges](ci/badges.md)

[Back to the main README](../../README.md)
