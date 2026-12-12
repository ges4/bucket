# Americas Launcher: release and security review

Review date: 2026-12-12 UTC. Scope: upstream release [v3.0.6](https://github.com/isaac-btw/AmericasLauncher/releases/tag/v3.0.6), not the current default branch, game files or third-party runners.

## Release integrity

The maintainer downloaded the official x64 zip and supplied it for inspection. Local SHA-256 and size matched GitHub's [release metadata](https://api.github.com/repos/isaac-btw/AmericasLauncher/releases/tags/v3.0.6). ZIP CRC validation succeeded for both entries; the executable has an x86-64 PE32+ header and an empty embedded Authenticode certificate table. This establishes archive identity and integrity, not trustworthiness or reproducibility.

| File | Bytes | SHA-256 |
|---|---:|---|
| AmericasLauncher-v3.0.6-win-x64.zip | 70,167,877 | `6fb206f50e57019c39ad275262ee57f24df2b3da556440b561137d4587b73701` |
| AmericasLauncher.exe | 172,863,657 | `5b759be7702ac1a4b7fd74d3b81d0594bc85aeab8cc3ee43062b9cd4ff6fde15` |
| Data/runners.json | 7,993 | `f1c2984f1a88867452cddba0ead28d0508f201d1dfaa9f5f8b74c589fd81cc9e` |

The [release workflow](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/.github/workflows/release.yml) publishes a self-contained .NET 8 single-file executable with the Data folder and zips the publish directory. No independent reproduction of this build was attempted.

## VirusTotal snapshot

Maintainer-supplied Detection, Details, Relations and Behavior HTML snapshots were saved on 2026-12-13 at 01:54–01:55 Moscow time (2026-12-12 22:54–22:55 UTC). Historical results, not a guarantee of safety.

| Object | Detections | Report |
|---|---:|---|
| ZIP | 0/63 | [Detection](https://www.virustotal.com/gui/file/6fb206f50e57019c39ad275262ee57f24df2b3da556440b561137d4587b73701/detection) |
| EXE | 0/64 | [Detection](https://www.virustotal.com/gui/file/5b759be7702ac1a4b7fd74d3b81d0594bc85aeab8cc3ee43062b9cd4ff6fde15/detection) |
| JSON | 0/59 | [Detection](https://www.virustotal.com/gui/file/f1c2984f1a88867452cddba0ead28d0508f201d1dfaa9f5f8b74c589fd81cc9e/detection) |

[Relations](https://www.virustotal.com/gui/file/6fb206f50e57019c39ad275262ee57f24df2b3da556440b561137d4587b73701/relations) lists api.github.com, github.com and assets.msn.com (each 0/92), seven contacted IPs (each 0/92), and an HTTP GET of the latest-release API (0/93). The update URL matches the launcher source. Infrastructure reputation is not proof of benign traffic; some events can originate from sandbox or operating-system activity.

[Behavior](https://www.virustotal.com/gui/file/6fb206f50e57019c39ad275262ee57f24df2b3da556440b561137d4587b73701/behavior) includes native DLL extraction under the .NET temporary directory (D3DCompiler_47_cor3.dll, PenImc_cor3.dll, PresentationNative_cor3.dll, vcruntime140_cor3.dll, wpfgfx_cor3.dll), consistent with [single-file deployment](https://learn.microsoft.com/en-us/dotnet/core/deploying/single-file/overview), and a Git availability check via where.exe. The launcher was not executed independently for this review.

### Sigma rules

- **Sysmon File Executable Creation Detected (Medium):** expected native DLL extraction is a plausible explanation; the exact matched creation event was not independently isolated.
- **New Root or CA or AuthRoot Certificate to Store (Medium):** the maintainer opened View matches. Both recorded Sysmon Event ID 13 entries (SetValue, Details: Binary Data) target `HKLM\SOFTWARE\Microsoft\SystemCertificates\AuthRoot\Certificates\D1CBCA5DB2D52A7F693B67...`. The reported images are `C:\Windows\system32\svchost.exe` and `C:\Windows\sysmon.exe`. No event shown attributes the write directly to AmericasLauncher.exe. This is compatible with ordinary Windows root certificate caching or sandbox activity, but the full thumbprint, service identity and certificate subject were not visible. The exact certificate and causal chain remain unconfirmed. Do not treat this as proof of a false positive.

No critical or high Sigma matches were shown. Behavior labels such as detect-debug-environment, calls-wmi, obfuscated and long-sleeps are observations, not malware verdicts. The precise origin of each label was not established.

## Packaging and residual risk

- [Configuration service](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/src/AmericasLauncher/Services/ConfigService.cs) stores settings in LocalAppData, including backups; Data/runners.json is version-specific and can be restored from an embedded copy.
- [Update service](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/src/AmericasLauncher/Services/LauncherUpdateService.cs) and [UI callers](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/src/AmericasLauncher/MainWindow.xaml.cs) check the source-tree marker before applying an in-place launcher update; the Scoop package uses an empty marker rather than patching the executable.
- [Runner definitions](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/src/AmericasLauncher/Data/runners.json) and [dependency setup](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/src/AmericasLauncher/Services/DependencyService.cs) show that runner installation can fetch and run third-party code and install tools via winget. These components are not part of this archive and have not been independently reviewed.
- [LICENSE](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/LICENSE) and [README](https://github.com/isaac-btw/AmericasLauncher/blob/v3.0.6/README.md) indicate GPLv3 / GPL-3.0-only, but several source headers, including ConfigService.cs and LauncherUpdateService.cs, say GPL-2.0-only. License inconsistency is unresolved.
- No known malicious behavior was established by this limited review. It does not certify the executable, project, future releases, runner installations or dependencies.

[Package page](../../packages/americas-launcher.md)
