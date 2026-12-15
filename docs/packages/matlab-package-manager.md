# MATLAB Package Manager

| | |
|---|---|
| Manifest | [`bucket/MATLAB-Package-Manager.json`](../../bucket/MATLAB-Package-Manager.json) |
| Upstream | [MathWorks](https://www.mathworks.com/products/mpm.html) (proprietary) |
| Install | `scoop install gesu/MATLAB-Package-Manager` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MATLAB-Package-Manager) (`unigetui://package?manager=scoop&source=gesu&id=MATLAB-Package-Manager`) |

MPM is the standalone MathWorks installer CLI, not MATLAB itself. It installs and downloads MATLAB, Simulink, toolboxes and support packages. The package exposes `mpm` and `matlab-package-manager`, with a usage shortcut in *Scoop Apps*.

## Installation and updates

Scoop downloads the official Windows x64 executable. Installing the CLI itself does not require elevation. MathWorks documents running PowerShell as administrator for product installation. Installed products have separate licence requirements. No product, account credentials or activation data are bundled.

The version check follows the official latest-download redirect. Autoupdate builds the versioned URL on `ssd.mathworks.com`; no independently published checksum or official mirror has been established. The initial versioned URL and digest agree with [Main](https://github.com/ScoopInstaller/Main/blob/HEAD/bucket/matlab-package-manager.json). Independent verification of the redirect target and versioned URL remains pending.

The maintainer downloaded the executable from the official latest-download URL and tested it in PowerShell 7.7.1 on Windows (15 Dec 2026 UTC): 86,665,056 bytes, SHA-256 `eaa2d392a70c7a53e710edbdab3cdbd252e0e98cc957573357c839589857118f`, Authenticode `Valid` (certificate thumbprint `7FF2F9957C80D54F4557F79327BB6235424480F3`), `--version` returned `MATLAB Package Manager 2026.10 (win64)` and `Up to date`; `--help` succeeded. The [VirusTotal report](https://www.virustotal.com/gui/file/eaa2d392a70c7a53e710edbdab3cdbd252e0e98cc957573357c839589857118f) could not be retrieved; no verdict is claimed.

## Usage

From an elevated PowerShell, with a product licence for use:

```powershell
mpm --version
mpm --help
mpm install --release=R2026b --destination="C:\Program Files\MATLAB\R2026b" --products=MATLAB
mpm list --matlabroot="C:\Program Files\MATLAB\R2026b"
```

The product install example has not been executed. Review [MPM install options](https://www.mathworks.com/help/install/ug/mpminstall.html) and MathWorks licensing before use. `mpm download` can download files for an offline installation. MPM 2026.10 also offers `install-doc` and `create-input-file`.

## Settings, products and conflicts

No `persist` is configured; MPM's own persistent cache and temporary log locations have not been independently established. Keep product installations and downloaded media outside the Scoop app folder. Scoop manages only MPM and never invokes the MathWorks product uninstaller. Products, downloads and licence files outside the app folder are not removed by `scoop uninstall MATLAB-Package-Manager`. No file associations are registered for this CLI.

A fresh installation checks both command names with the bucket's shared conflict helper. A conflicting Scoop shim stops installation; another executable on PATH only gets a warning. A manually downloaded `mpm.exe` not on PATH is not a conflict.

## Compared with main/matlab-package-manager

Both packages use the same official versioned executable and hash at 2026.10. This package also exposes the upstream command `mpm`, adds a usage shortcut and checks both commands for conflicts. Main's single descriptive shim avoids occupying the generic `mpm` command. Scoop treats both manifest names as one app, so uninstall one before installing the other. Product installations are separate.

Windows Scoop install, shortcut, update and uninstall tests, redirect and TLS checks, VirusTotal and the UniGetUI icon remain pending.

[All packages](../../README.md#packages)
