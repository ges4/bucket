# MATLAB-Experimental

| | |
|---|---|
| Manifest | [`bucket/MATLAB-Experimental.json`](../../bucket/MATLAB-Experimental.json) |
| Upstream | [MathWorks](https://www.mathworks.com/products/matlab.html) (proprietary, paid) |
| Install | `scoop install -g gesu/MATLAB-Experimental` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MATLAB-Experimental) (`unigetui://package?manager=scoop&source=gesu&id=MATLAB-Experimental`) |

**Experimental Scoop wrapper, not a MathWorks prerelease.** Previously named `MATLAB`; the plain package name is reserved for a future validated wrapper. See [migration instructions](../../CHANGELOG.md#2026-12-15-separate-the-experimental-matlab-wrapper). The vendor installation and removal have been tested manually, not through this Scoop wrapper. Do not use it on a nearly full disk. A valid MATLAB licence is required for computations.

## Install

In an elevated 64-bit PowerShell, on a test system with sufficient free space:

```powershell
scoop install -g gesu/MATLAB-Package-Manager
scoop install -g gesu/MATLAB-Experimental
```

The package runs the signed [MPM](https://www.mathworks.com/help/install/ug/mpminstall.html) executable from the global Scoop dependency. It installs the latest available update of R2026b, not an immutable build, into `%ProgramFiles%\gesu\MATLAB\R2026b`. The bucket LICENSE is a pinned placeholder, not a licence for MATLAB. Product payloads are fetched by MPM and their individual hashes are not independently pinned by this wrapper. No mirror or automatic version tracking is configured; Scoop update is blocked until in-place update validation. The default destination cannot yet be changed. Reserve 20 GiB on a shared destination/TEMP volume, or 15 and 10 GiB respectively on separate volumes; these are conservative package thresholds, not vendor requirements.

## Evidence

Windows test, 15 Dec 2026 UTC: MPM 2026.10 installed Update 3 (26.2.0.3476561), 128,274 files, 4.47 GiB. First invocation returned `0xC000013A` after both OS and support package registration completed. Later `mpm list` returned 0 and listed MATLAB only. MATLAB reached licensing error -1.2; computations were not tested. Signed MathWorksProductUninstaller 26.2.0.0 with `--mode silent` returned 0 and removed both registry keys, the machine PATH entry and the primary executable, but left 5,232 files (719.65 MiB) and a startup accelerator task. The maintainer removed the task using an exact-action and uninstall-state guard; a subsequent `Get-ScheduledTask` lookup returned no result. Residual files were not automatically deleted.

## Design and settings

Global elevated installation, dedicated Program Files path, signed global MPM dependency, conservative disk thresholds. Fresh installation requires no existing release keys, target or standard directory, accelerator task or command conflict. After a successful exit, check release XML, registry ownership, executable and exact MPM inventory; only then write the local ownership record. No automatic recovery or adoption after failure. The installer performs its own OS registrations; the wrapper does not duplicate file associations. The `matlab` launcher is a CMD shim, with a Scoop Apps shortcut. The vendor adds its own system PATH entry. User settings and licence files under `%APPDATA%\MathWorks\MATLAB`, installation-local licences and `%ProgramData%\MATLAB\SupportPackages\R2026b` are not managed by Scoop persist. Back up licences and user data before removal; vendor preservation has not been verified.

## Removal

`scoop uninstall -g MATLAB-Experimental` requires the successful-install record, registry ownership, MATLAB-only inventory, no running MATLAB or accelerator, no installation-local licence files, and valid vendor signature. It checks postconditions before removing only a matching orphan task. Residual files stay in place, and the next install will refuse a nonempty or existing destination. Review residual files manually; never recursively delete unknown data. If a failed install or removal leaves an inconsistent state, use MathWorks tools and manual review; the wrapper deliberately fails closed. Support package detection and unexpected inventory formats are conservative (refuse removal). Java, multi-release coexistence and alternate installation volumes require additional design and testing.

## Validation still required

PowerShell parsing/linting, Scoop schema and hook semantics, global dependency resolution, actual install/launch/activation, update, conflict checks, signed binary and TLS checks, task cleanup through Scoop and post-uninstall residual review. Test in a Windows VM with sufficient free space. No icon yet. No MATLAB binary is included in this repository.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/MATLAB-Experimental.json` (version `R2026b`):

> Experimental package: Windows Scoop lifecycle has not been validated.
>
> Previously named MATLAB. The plain name is reserved for a future validated package; see CHANGELOG.md.
>
> Scoop updates are intentionally blocked pending in-place update validation.
>

From `deprecated/MATLAB.json` (version `R2026b`):

> Experimental package: Windows Scoop lifecycle has not been validated.
>
> Scoop updates are intentionally blocked pending in-place update validation.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
