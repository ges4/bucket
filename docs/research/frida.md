# Frida ecosystem and Scoop packaging research

Research snapshot: 2026-12-16. Status: release inventory and packaging design; no manifests implemented.

## Sources and scope

- [Frida](https://frida.re/) is a cross-platform dynamic instrumentation toolkit.
- [Main release repository](https://github.com/frida/frida), [17.32.1 release](https://github.com/frida/frida/releases/tag/17.32.1), [release API](https://api.github.com/repos/frida/frida/releases/tags/17.32.1): 249 assets, published 2026-12-16T16:08:40Z.
- [CLI source](https://github.com/frida/frida-tools), [CLI project metadata](https://github.com/frida/frida-tools/blob/HEAD/pyproject.toml), [CLI distribution](https://pypi.org/project/frida-tools/), [Python bindings](https://pypi.org/project/frida/), [Node.js bindings](https://www.npmjs.com/package/frida).
- [Luma](https://github.com/frida/luma), [5.1.0 release](https://github.com/frida/luma/releases/tag/5.1.0).
- Bucket snapshot: [fc86e3c99b79](https://github.com/ges4/bucket/commit/fc86e3c99b799e7f8f8d51f246b5b0e32949625a). No Frida-named files or matching TODO entries were found before this research. Main and Extras recursive tree searches found no Frida or Objection file names. All-bucket search and comparison remain incomplete.
- Repository instructions, Scoop skill and conventions were inspected. Package names and bundles below are proposals, not installed or tested packages.

## Native Windows candidates

| Proposed package | x86 | x64 | ARM64 | Format |
| --- | --- | --- | --- | --- |
| Frida-Server | Yes | Yes | Yes | exe.xz |
| Frida-Inject | Yes | Yes | Yes | exe.xz |
| Frida-Portal | Yes | Yes | Yes | exe.xz |
| Frida-Gadget | Yes | Yes | Yes | dll.xz |
| Frida-Core-DevKit | Yes | Yes | Yes | tar.xz |
| Frida-Gum-DevKit | Yes | Yes | Yes | tar.xz |
| Frida-GumJS-DevKit | Yes | Yes | Yes | tar.xz |
| Frida-QML | No | Yes | No | tar.xz |

Use normal Scoop architecture selection for native host builds. Prefer TAR.XZ over the x86/x64 self-extracting SDK EXE alternatives, subject to extraction tests. Provide stable executable names and CLI help shortcuts; libraries and SDKs are data/development components rather than commands. Check archive paths, dependency and runtime requirements, file ownership, licences and per-package update behavior. Server packages should not start a service or expose a network listener merely by being installed.

## CLI and language packages

Frida Tools has an independent version stream from Frida core. Its upstream project metadata specifies Python >=3.7, frida >=17.26.0,<18.0.0, colorama >=0.2.7,<1.0.0, prompt-toolkit >=2.0.0,<4.0.0, pygments >=2.0.2,<3.0.0 and websockets >=13.0.0,<14.0.0. These are source-tree constraints; verify against the exact released distribution. The metadata declares LGPL-2.0-or-later WITH WxWindows-exception-3.1 for the CLI. Other components require independent licence checks.

The 17 declared commands are: frida, frida-ls-devices, frida-ps, frida-kill, frida-ls, frida-rm, frida-pull, frida-push, frida-discover, frida-trace, frida-strace, frida-itrace, frida-join, frida-create, frida-compile, frida-pm and frida-apk. Treat these as one CLI package, not 17 separate manifests.

Propose Frida-Tools with a private uv-managed Python environment (see [Meshtastic-CLI](../packages/meshtastic-cli.md)) and Frida as an alias. Verify PyPI version and actual distribution type, compatible wheels and Python version per architecture, dependency locking and hash coverage, no source compilation in ordinary installation, and CLI smoke tests. Avoid global pip or npm mutations. Native library versions and client/server compatibility must be checked independently; Scoop dependency names alone do not guarantee matching versions.

| Candidate | Source / distribution | Research question |
| --- | --- | --- |
| Frida-Python | [PyPI](https://pypi.org/project/frida/) | Separate library environment vs existing CLI dependency |
| Frida-Node | [npm](https://www.npmjs.com/package/frida) | Native addon compatibility and private npm dependency layout; release has Windows x64/ARM64 N-API artifacts |
| Frida-Net / CLR | [.NET lead](https://github.com/frida/frida-net) | Confirm canonical project and NuGet distribution; latest GitHub release endpoint returned 404 |
| Frida-Go | [Go lead](https://github.com/frida/frida-go) | Go module distribution and native dependencies |
| Frida-Rust | [Rust lead](https://github.com/frida/frida-rust) | Crate distribution and toolchain dependencies |
| Frida-Pharo | [Pharo lead](https://github.com/frida/frida-pharo) | Library rather than standalone app |

## Luma

Luma 5.1.0 publishes Luma-5.1.0-x86_64.msi and Luma-5.1.0-arm64.msi. Propose Luma with Frida-Luma alias. Confirm licence, hashes, signatures, dependencies, MSI contents, portable operation or supported silent installation, and clean update/uninstall. No x86 MSI was listed. Do not claim portability until tested.

## Android target artifacts

Official release assets exist for ARM, ARM64, x86 and x86_64 for Server, Gadget, Inject, Portal, Core DevKit, Gum DevKit and GumJS DevKit. Candidate family names: Frida-Server-Android, Frida-Gadget-Android, Frida-Inject-Android, Frida-Portal-Android, Frida-Core-DevKit-Android, Frida-Gum-DevKit-Android, Frida-GumJS-DevKit-Android. Use explicit target ABI suffixes (-ARM, -ARM64, -x86, -x64) for individual packages; host architecture does not select an Android device ABI. Architecture-independent bundles may depend on all target packages, after storage and conflict checks. Installation should stage files on the PC only, without modifying connected devices. Verify ABI, archive type and intended use before packaging.

## Complete release inventory by family

| Family | Asset count |
| --- | ---: |
| Gum DevKit | 40 |
| GumJS DevKit | 40 |
| Core DevKit | 35 |
| Gadget | 30 |
| Portal | 27 |
| Server | 25 |
| Inject | 25 |
| Barebone Agent | 10 |
| Node.js prebuilds | 8 |
| Apple DEB | 4 |
| QML | 3 |
| Gum Graft | 2 |
| Total | 249 |

Barebone Agent includes win9x-x86 and winnt-x86, winnt-x86_64 and winnt-arm64 assets. This is a separate research lead, not a claim that the files are ordinary runnable Windows programs. Other targets (Linux, Apple platforms and additional systems) are outside the first Windows packaging pass.

## Related projects

Investigate [frida](https://github.com/frida), [frida-packages](https://github.com/frida-packages), [frida-forks](https://github.com/frida-forks) and [frida-labs](https://github.com/frida-labs). Organization split and canonical repository locations need independent confirmation before manifest creation; do not assume every repository in a prior organization remains there.

Additional leads: frida-compile, frida-itrace, frida-java-bridge, frida-objc-bridge, frida-swift-bridge, frida-bindgen, frida-web-client, SwiftyPharo, releng and frida-codeshare. Check whether each is already part of another package, a language package, a build tool, a web service or a standalone distributable. Avoid duplicate CLI shims and wrapping every fork or library without a concrete use case.

[Efni](https://github.com/frida/efni) and [Idun](https://github.com/frida/idun) 1.0.0 release inventories contain Linux packages only; defer Windows packaging until suitable upstream assets or a justified build plan exist.

## Proposed aliases and bundles

- Frida -> Frida-Tools.
- Frida-Luma -> Luma.
- Frida-Native-All -> Server, Inject, Portal and Gadget.
- Frida-DevKit-All -> Core, Gum and GumJS DevKits.
- Frida-Android-All -> selected complete Android target families.
- Frida-All -> compatible component bundles, CLI and GUI. Exact scope remains open; QML is x64-only and must not break ARM64/x86 installs. Language libraries are not implicit dependencies.

These are proposed package identities. Prefer named installation variants, ordinary dependencies and automatic preparation over user-supplied environment switches. A normal installation must remain unattended, with safe conflict handling and no automatic execution against external processes or devices.

## Verification and next steps

The asset names, sizes and published digest metadata below were retrieved from GitHub. They are **not independently computed hashes**. No binaries were downloaded, opened, signature-checked, executed or submitted to VirusTotal in this research. No Windows install/update/uninstall tests have been run; unattended installation is unverified. The GitHub connector cannot download binary assets. Search all Scoop buckets, check mirrors and exact licenses, verify payload format and SHA256, examine Authenticode and existing VT reports, validate checkver/autoupdate, and test Windows lifecycle and architecture coverage before adding manifests. No private files should be submitted for scanning. Record the eventual comparison, package pages, checksums and test limitations under the bucket conventions.

Prioritize Luma and CLI, then native components, SDKs, Android files, bindings and compatible bundles. No package is declared completed by this document.

## Release asset evidence: Windows and Android

Source: [release API](https://api.github.com/repos/frida/frida/releases/tags/17.32.1). Sizes are bytes; digests are the upstream GitHub metadata.

| Asset | Bytes | Published digest |
| --- | ---: | --- |
| [frida-barebone-agent-17.32.1-win9x-x86.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-barebone-agent-17.32.1-win9x-x86.xz) | 1369500 | `sha256:0b996056e5ec125db0f287fb91c5bb812c1e7035d803379e59edc5878894f937` |
| [frida-barebone-agent-17.32.1-winnt-arm64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-barebone-agent-17.32.1-winnt-arm64.xz) | 1406804 | `sha256:62d0be76f284b4019541247fa43185c11c9a6f4eb3ea98753c31bec576c15b25` |
| [frida-barebone-agent-17.32.1-winnt-x86.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-barebone-agent-17.32.1-winnt-x86.xz) | 1377284 | `sha256:8d385acdec2f3bf0957daf0e390263970d0a34522432c4044502a83948fc645c` |
| [frida-barebone-agent-17.32.1-winnt-x86_64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-barebone-agent-17.32.1-winnt-x86_64.xz) | 1387460 | `sha256:230605f0b526c5f50f47422201c3250256b7003a19d76df6c49c435816d0439c` |
| [frida-core-devkit-17.32.1-android-arm.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-android-arm.tar.xz) | 45456904 | `sha256:982f745a4e43f124774e42c161779ae9a0f7823fdb8bd8b09eea30dfe9c532a7` |
| [frida-core-devkit-17.32.1-android-arm64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-android-arm64.tar.xz) | 62679596 | `sha256:efc75dc82aa3a70be33ffb7f5fccbd96bad9b6eee8b893817dd94da7244eaae1` |
| [frida-core-devkit-17.32.1-android-x86.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-android-x86.tar.xz) | 58924360 | `sha256:d8799401c1c6c78c6c09b0ef913d8855e2c73abb697a5665ccef1836c8ed9313` |
| [frida-core-devkit-17.32.1-android-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-android-x86_64.tar.xz) | 83603580 | `sha256:4225ffb0f0d19b3d4135f5200c52252de99e318271dba3d8d22cf9b00236f034` |
| [frida-core-devkit-17.32.1-windows-arm64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-windows-arm64.tar.xz) | 85018896 | `sha256:4f1e7a94743a15d538148807300ed7bbebb47291af7104ebf839c695bac0ec65` |
| [frida-core-devkit-17.32.1-windows-x86.exe](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-windows-x86.exe) | 64526574 | `sha256:3f183f669d2c409ea8dd9e65604dda5579f97a2ddf04cda5dc0c81addaf6a38d` |
| [frida-core-devkit-17.32.1-windows-x86.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-windows-x86.tar.xz) | 66090340 | `sha256:6edaf6192ab79c1609cfad4ff9b3de328f93f0fc5db0324b6b022272dacdb939` |
| [frida-core-devkit-17.32.1-windows-x86_64.exe](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-windows-x86_64.exe) | 77031359 | `sha256:5456f0614a55660058c5373f56b903538ec3e376767489b73243e1d6903ee8d5` |
| [frida-core-devkit-17.32.1-windows-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-core-devkit-17.32.1-windows-x86_64.tar.xz) | 78852280 | `sha256:ca40704c18bc1a1993a47dce7564e91d8630a80192773085135060d6ba2d5511` |
| [frida-gadget-17.32.1-android-arm.so.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-android-arm.so.xz) | 7964984 | `sha256:df0e1ec30e05293ceb3a45d9bd54c46db886868a724339db784bb84c434ccc6f` |
| [frida-gadget-17.32.1-android-arm64.so.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-android-arm64.so.xz) | 10157296 | `sha256:327033d01013bf362609c8a0b23b7dbf08b65517968fdf2693919dc2a9d1499f` |
| [frida-gadget-17.32.1-android-x86.so.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-android-x86.so.xz) | 11152704 | `sha256:7e35a32299306f13a26992cc2de25e18280f469c12ef97351f9b1a09fd125fef` |
| [frida-gadget-17.32.1-android-x86_64.so.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-android-x86_64.so.xz) | 10326684 | `sha256:0bea9de830290729ff96e38e715c0ced37de4d7fa0e8bf1793d505861c53fa58` |
| [frida-gadget-17.32.1-windows-arm64.dll.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-windows-arm64.dll.xz) | 7473056 | `sha256:4b343ee45443bf08a1009cadba2876f75d5b34c7c3661f1f5f7c4df4e4598318` |
| [frida-gadget-17.32.1-windows-x86.dll.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-windows-x86.dll.xz) | 7879012 | `sha256:54fc7fd26eca4dd79537dec56580254c95a32f7f97a32f93bdf73486367622d5` |
| [frida-gadget-17.32.1-windows-x86_64.dll.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gadget-17.32.1-windows-x86_64.dll.xz) | 9541672 | `sha256:00322988362be33a0531c65472f09e3e4cc72881950d3130fa6484e60c67a1f3` |
| [frida-gum-devkit-17.32.1-android-arm.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-android-arm.tar.xz) | 10126648 | `sha256:97648f392ee32955f85818d0842a2115cf70e89ebeaa4759bcb9a8adf6214ced` |
| [frida-gum-devkit-17.32.1-android-arm64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-android-arm64.tar.xz) | 12013188 | `sha256:edfaa9f8862f9ff13320ff476526631ca0f526c023e0ec25749ea742070f5827` |
| [frida-gum-devkit-17.32.1-android-x86.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-android-x86.tar.xz) | 10545968 | `sha256:f9373f5f57c266c3f43d10ede24e11606fabfb4211a174e230cc6cc277932a59` |
| [frida-gum-devkit-17.32.1-android-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-android-x86_64.tar.xz) | 11754816 | `sha256:182a04c4f02024ed619b6f0d601670a9d885f16377e4b7d57b6ec4d0cc10ec39` |
| [frida-gum-devkit-17.32.1-windows-arm64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-windows-arm64.tar.xz) | 9622636 | `sha256:dcaac8d57ecce75f7cd09f34225e285d6ac9f19c12032c4f0829d8fd341510c7` |
| [frida-gum-devkit-17.32.1-windows-x86.exe](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-windows-x86.exe) | 9012213 | `sha256:aa6761247f109fb24326db05b61839ca8306e87d625a764e6ef17683a56ce5ee` |
| [frida-gum-devkit-17.32.1-windows-x86.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-windows-x86.tar.xz) | 8965772 | `sha256:fcb959d8859fe0fe7d81fa656a4372bd785885e9ef80cc9cec6a599603c0cd1d` |
| [frida-gum-devkit-17.32.1-windows-x86_64.exe](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-windows-x86_64.exe) | 9935710 | `sha256:4b2c6f1bb12ee7326a60af59a772b023f94e6916d7bcfadcfcaf699e67e7423e` |
| [frida-gum-devkit-17.32.1-windows-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gum-devkit-17.32.1-windows-x86_64.tar.xz) | 9965600 | `sha256:afb5c115bf9fc64aba08f1beaf0046303829ca9a366acd05caa8cd421996496c` |
| [frida-gumjs-devkit-17.32.1-android-arm.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-android-arm.tar.xz) | 32347064 | `sha256:f3fdaac5a921a0a469272456145f19f61a8fffdf3a9164eb20c4bec54b08f691` |
| [frida-gumjs-devkit-17.32.1-android-arm64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-android-arm64.tar.xz) | 34155036 | `sha256:f741ca36f54abebd544470b9966105f52b11d37b9c2a7a8c06b909294e04dcf9` |
| [frida-gumjs-devkit-17.32.1-android-x86.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-android-x86.tar.xz) | 32305712 | `sha256:c8615af172deeec10ab5f7db5f942dd0ac0e78f1299fb2a5fb01dd3153c596e9` |
| [frida-gumjs-devkit-17.32.1-android-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-android-x86_64.tar.xz) | 32716152 | `sha256:868d23266b1c48467ff06b81d84575d76c68c9d13f15272702275e92e3e77b35` |
| [frida-gumjs-devkit-17.32.1-windows-arm64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-windows-arm64.tar.xz) | 39485372 | `sha256:07c7963f0874ea31f17a7d00c186f9dfa423e11cd123a3e1275b74d735a8b90b` |
| [frida-gumjs-devkit-17.32.1-windows-x86.exe](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-windows-x86.exe) | 38468455 | `sha256:c945a8d57b10a1ebbe1fa653a20470064ea4b9e3127e7d05c99bbf879017bc89` |
| [frida-gumjs-devkit-17.32.1-windows-x86.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-windows-x86.tar.xz) | 39588852 | `sha256:98bea1bb065739edd27969c09de156a9979fb0ab3e1857b5fef422f0dac2f2c1` |
| [frida-gumjs-devkit-17.32.1-windows-x86_64.exe](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-windows-x86_64.exe) | 41539264 | `sha256:f7fa0b13670b14b6b6ba77799b8034c1fe5ff2bfefaa18124a17e7831ba03bf4` |
| [frida-gumjs-devkit-17.32.1-windows-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-gumjs-devkit-17.32.1-windows-x86_64.tar.xz) | 42496752 | `sha256:ded25893efc814bdecd0f616960d576bf4adecb10f441da233b037512affad1f` |
| [frida-inject-17.32.1-android-arm.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-android-arm.xz) | 10032228 | `sha256:e2de6a745f024c357d129e706041b1bf505eef8705809722ceb16e317c01a976` |
| [frida-inject-17.32.1-android-arm64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-android-arm64.xz) | 24973732 | `sha256:7c0ce6493fcc3cd76558c405f86cc81e2456f251ac0be644155b023a1e4b5518` |
| [frida-inject-17.32.1-android-x86.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-android-x86.xz) | 23334148 | `sha256:8d89c9f1facb8b55d072beb2e01e71a93822d069d6d3bd51df4acf9de9f200be` |
| [frida-inject-17.32.1-android-x86_64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-android-x86_64.xz) | 45606540 | `sha256:b18c4a48279432fe2682bd1ddec7a588e2373fbf9402acbc5a270548839ff76a` |
| [frida-inject-17.32.1-windows-arm64.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-windows-arm64.exe.xz) | 37762360 | `sha256:f863af7cfca40f09305c72d753f63b356e0d75a887bf62369ea80118ed3401c1` |
| [frida-inject-17.32.1-windows-x86.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-windows-x86.exe.xz) | 24251060 | `sha256:a49d9b2ad8fcd040c93e83a894ece9af540b2c5f4fdddcf1b4e7a745df1a57f4` |
| [frida-inject-17.32.1-windows-x86_64.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-inject-17.32.1-windows-x86_64.exe.xz) | 28424720 | `sha256:1291a06aeb89fd073b03141af0736d50eb0d2053b58a1a12d2706cb069a67969` |
| [frida-portal-17.32.1-android-arm.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-android-arm.xz) | 2544436 | `sha256:8d183f3a08d784929b0d291d3f8384a4dc14f84b3020dc47fb18a545746c1a8c` |
| [frida-portal-17.32.1-android-arm64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-android-arm64.xz) | 3353760 | `sha256:d1ecd622578715e7475b8d7c592b436f0d7b0e2597c2e6e1f511dc7033e1082f` |
| [frida-portal-17.32.1-android-x86.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-android-x86.xz) | 2999820 | `sha256:44a780ca0ee00a8867ba26d572e0844321ef9a191dbec6692d85bb36389162be` |
| [frida-portal-17.32.1-android-x86_64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-android-x86_64.xz) | 3052252 | `sha256:6fc0bec3a5a8ac6fcb6bf0cddc9934478ef7587244d0d0504e0d3ae906064453` |
| [frida-portal-17.32.1-windows-arm64.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-windows-arm64.exe.xz) | 37731768 | `sha256:307cc10df47663ba87c2382b9f7582a25ac47e54ebe3919a82d351b240c07d70` |
| [frida-portal-17.32.1-windows-x86.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-windows-x86.exe.xz) | 24262436 | `sha256:b1bbca0a00c8e6cf0ec2152de3911b6708aa5a39675df11bfd514c16fb4a5097` |
| [frida-portal-17.32.1-windows-x86_64.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-portal-17.32.1-windows-x86_64.exe.xz) | 28432004 | `sha256:8e65531121cad26228adeac0f74c2bc9a76902a119caf348e628268755dc6a13` |
| [frida-qml-17.32.1-windows-x86_64.tar.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-qml-17.32.1-windows-x86_64.tar.xz) | 40576152 | `sha256:e6bcf631ed006e0f0b3641e1131df6f34c606b08748376ff89da74df1afae0c6` |
| [frida-server-17.32.1-android-arm.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-android-arm.xz) | 10109268 | `sha256:76694e10a8b5213e0241fcaa0f196dccbb0b519b367bab60b3d17fae99b5f596` |
| [frida-server-17.32.1-android-arm64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-android-arm64.xz) | 25046768 | `sha256:c417116ac5903bc8c0e5941abe43d5d88bf86f61837ee3c8c78b1c743c54c276` |
| [frida-server-17.32.1-android-x86.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-android-x86.xz) | 23423340 | `sha256:156041b376a3ac4c124837a2b40c7519efe277596e57cb612346abaefb7d0b15` |
| [frida-server-17.32.1-android-x86_64.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-android-x86_64.xz) | 45684704 | `sha256:8f3ae0a4218fb02122ff5a193597d65c301538010ecceaa30b6e2a342c6dd2bb` |
| [frida-server-17.32.1-windows-arm64.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-windows-arm64.exe.xz) | 37733372 | `sha256:bfef8107c98f73943e5936fbdefcb92f96293ca36b1349e54b535da9ea0a7f39` |
| [frida-server-17.32.1-windows-x86.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-windows-x86.exe.xz) | 24257968 | `sha256:6092c54faae5a4a2df0228360d32a5b610c88edafba25246cb733a4c3cffa018` |
| [frida-server-17.32.1-windows-x86_64.exe.xz](https://github.com/frida/frida/releases/download/17.32.1/frida-server-17.32.1-windows-x86_64.exe.xz) | 28427176 | `sha256:e7c87c1eba0d9db45d06bc83f88420f1c4c00042f039a3f740639683f668e905` |
| [frida-v17.32.1-napi-v8-win32-arm64.tar.gz](https://github.com/frida/frida/releases/download/17.32.1/frida-v17.32.1-napi-v8-win32-arm64.tar.gz) | 73345156 | `sha256:6486a19ff3bf36a90f94680f5646cfd6a2dc25a1f8d55069f145495117a5f670` |
| [frida-v17.32.1-napi-v8-win32-x64.tar.gz](https://github.com/frida/frida/releases/download/17.32.1/frida-v17.32.1-napi-v8-win32-x64.tar.gz) | 61530464 | `sha256:35167101d538ef70c4fa2658ef0ab93599b28154f1f5faaecf80a67779ce288d` |

## Remaining tasks

### Reverse engineering

- [ ] **Frida / Frida-Tools**: [upstream](https://github.com/frida/frida), [CLI on PyPI](https://pypi.org/project/frida-tools/). Investigate a private uv-managed environment, pinned compatible dependencies, wheel/source distribution and all CLI shims; `Frida` alias. See [research](frida.md).

- [ ] **Frida native Windows components**: `Frida-Server`, `Frida-Inject`, `Frida-Portal`, `Frida-Gadget`; official x86/x64/ARM64 XZ assets. Verify payloads, licences, hashes, signatures and VirusTotal, extraction, command conflicts and update lifecycle; no automatic server exposure or service registration. See [research](frida.md).

- [ ] **Frida SDKs and QML**: `Frida-Core-DevKit`, `Frida-Gum-DevKit`, `Frida-GumJS-DevKit` (x86/x64/ARM64), `Frida-QML` (x64); verify archive layout, toolchain/Qt compatibility and licensing. Prefer TAR.XZ over self-extracting EXE. See [research](frida.md).

- [ ] **Luma / Frida-Luma**: [official GUI](https://github.com/frida/luma), 5.1.0 MSI for x64/ARM64; investigate portable extraction or supported unattended MSI lifecycle, licence, signature and hashes. See [research](frida.md).

- [ ] **Frida Android artifacts**: Server, Gadget, Inject, Portal and Core/Gum/GumJS DevKits for ARM, ARM64, x86 and x86_64; explicit target-ABI packages, not host architecture selection. Install files on PC only. See [research](frida.md).

- [ ] **Frida bindings and ecosystem**: Python, Node.js, .NET, Go, Rust, Pharo, bridges, compiler, instruction tracing, binding generator, web client, Barebone Agent, releng and related projects. Check package-manager-native distribution and standalone usefulness; defer Linux-only releases and forks. See [research](frida.md).

- [ ] **Frida meta-packages**: `Frida-Native-All`, `Frida-DevKit-All`, `Frida-Android-All`, `Frida-All`; settle exact dependency scope, architecture compatibility (including QML), version alignment and aliases after individual packages pass testing. See [research](frida.md).
