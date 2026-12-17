# nvdriver-windows

Status (2026-12-17): preliminary upstream documentation review; packaging deferred.

## Upstream evidence

- [Repository](https://github.com/nvdriver/nvdriver-windows) and [v0.2.0 alpha release](https://github.com/nvdriver/nvdriver-windows/releases/tag/v0.2.0).
- Upstream describes a Rust no_std WDDM 3.3 kernel miniport for Windows 10/11 x64, using existing proprietary NVIDIA user-mode components from the local DriverStore.
- [MSI](https://github.com/nvdriver/nvdriver-windows/releases/download/v0.2.0/nvdriver-windows-v0.2.0-win64.msi) and [ZIP](https://github.com/nvdriver/nvdriver-windows/releases/download/v0.2.0/nvdriver-windows-v0.2.0-win64.zip) are advertised; source builds require Rust MSVC, LLVM/LLD and WDK 10.0.26100.0.
- Upstream reports RTX 5090 tests in a Windows 11 KVM/VFIO guest: CUDA, cuDNN, DirectML, Vulkan/OpenGL enumeration, NVDEC, NVENC and NVML. Other GPU families from Maxwell through Rubin are targets, not independently established compatibility. Physical HDMI/DP scanout remains incomplete.
- Upstream's current benchmark table reports Cyberpunk 2077 medians of 20.73 versus 70.50 FPS and Togges 61.67 versus 791.11 FPS on the stock driver. These are development-build results, not independently reproduced release benchmarks.
- The documented alpha installation requires test signing and disabled Secure Boot. The MSI trusts a test certificate, stages an INF and configures local NVIDIA user-mode paths. The ZIP installer offers an uninstall mode. Rollback claims are unverified.

## Packaging decision

Defer driver installation packages until signing, compatibility and rollback gates pass. Candidate names are provisional: nvdriver-windows-alpha (MSI), nvdriver-windows-alpha-zip (archive/installer), and nvdriver-windows-git (source-only, if useful). ZIP distribution does not make a kernel driver portable. A stable unsuffixed package must not select alpha builds. Driver installation must be global-only and noninteractive on a supported system; do not automatically weaken Secure Boot, code integrity, HVCI or certificate trust. Fail safely when prerequisites are unmet.

## Remaining tasks

- [ ] Verify release assets, exact SHA-256, license and redistribution terms; compare tagged source with binaries and audit build provenance.
- [ ] Inspect MSI tables/custom actions, PowerShell installer, INF, SYS, CAT and certificate; verify Authenticode and kernel signing, query VirusTotal for archive and individual binaries.
- [ ] Audit kernel interfaces, privileged operations, firmware dependencies, network behavior and user-mode component compatibility.
- [ ] Validate supported Windows builds, hardware IDs, GPU families, Secure Boot/HVCI compatibility and signed release availability.
- [ ] Test silent installation, update, uninstall, reboot handling and stock-driver restoration on disposable GPU-passthrough test systems; preserve existing driver packages and verify recovery from failed installation.
- [ ] Check existing Scoop packages, release tracking, update policy and mutually exclusive variants; implement only after security and lifecycle acceptance criteria are met.

No binary downloads, signature checks, VirusTotal lookups or hardware tests have been performed. No manifest was created.
