# TeamViewer Host

| | |
|---|---|
| Manifest | [`bucket/TeamViewer-Host.json`](../../bucket/TeamViewer-Host.json) |
| Upstream | [TeamViewer](https://www.teamviewer.com/en-us/download/windows/) (proprietary, [EULA](https://www.teamviewer.com/en/eula/)) |
| Install | `scoop install -g gesu/TeamViewer-Host` (elevated native PowerShell) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=TeamViewer-Host) (`unigetui://package?manager=scoop&source=gesu&id=TeamViewer-Host`) |

Host receives unattended remote connections. Unlike the [Full Client](teamviewer.md), it is not intended for controlling other computers. **Not portable:** the official MSI runs in Program Files, registers and starts the machine-wide TeamViewer LocalSystem service and creates firewall rules. Install only on computers you administer. Review the [vendor's MSI deployment documentation](https://www.teamviewer.com/en/global/support/knowledge-base/teamviewer-remote/deployment/mass-deployment-user-guide/download-the-msi-installer-7-10/) and licensing; the installer defaults `TEAMVIEWER_TERMSOFUSE_ACCEPTED` to 1. This package does not grant MSI deployment or commercial licence rights.

## Verified artifacts

Each supplied ZIP contains exactly one `update.msi`; CRC and SHA-256 checks passed. Read-only inspection of the MSI database confirms ProductName TeamViewer Host, ProductVersion 15.84.8.0, Intel/x64/Arm64 summary templates, embedded CAB and file-table versions 15.84.8.0 for TeamViewer.exe and TeamViewer_Service.exe. Launch conditions reject conflicting products but do not require a previous installation.

| Build | ZIP SHA-256 | Inner MSI SHA-256 | ProductCode |
|---|---|---|---|
| 32bit | `8a33e0e6604024517f27975dcb830e1e928d8fd9c512b5ea37c4a83185aef481` | `157fa91e41d1c3a70fe032ea631706b04fa9e63ecae76fd2e140200e59bab6f2` | `{592E4513-D736-4554-A733-DF5FC269DDF2}` |
| 64bit | `a0f8c389330201944482e4009f5075ddd0deadeafafca5635a8c5e187ca0bdd8` | `5b2ce804002886cecbe9b2678fbea98b67719353213ae630be27a2bfea00ed41` | `{59C66528-0398-416C-A944-DDE8EAF64815}` |
| arm64 | `75d4c306f55e0c75a253091a2d3e76c31693351b83d64f14a22e900095a1df2b` | `e9025b4372a5543627126b15f19673995a44edebbbb039d16272d5d8a99691e8` | `{8A391847-069B-4C63-99CF-90FF42382114}` |

The x86 and x64 archives match the [WinGet 15.84.8 manifest](https://github.com/microsoft/winget-pkgs/blob/master/manifests/t/TeamViewer/TeamViewer/Host/15.84.8/TeamViewer.TeamViewer.Host.installer.yaml). ARM64 was not listed there, but the supplied official URL's archive was independently hashed and its MSI confirmed to be ARM64; its UpgradeCode is `{6A8C772E-CD34-4E55-A0CF-6477EAA2B7CC}`. CMS RSA/SHA-256 signatures over the signed attributes verify with embedded TeamViewer Germany GmbH certificates. Full structured-storage Authenticode digest, timestamp trust, certificate chain and revocation were not independently verified. Windows must report a valid signature and expected signer before installation. No MSI or binary executed. No confirmed VT results.

## Installation and ownership

The [Host management helper](../../scripts/teamviewer-host/Manage-TeamViewer-Host.ps1) is adapted from the Full Client helper, with a separate ownership key HKLM\\SOFTWARE\\gesu\\Scoop\\TeamViewer-Host, exact Host ProductName and architecture-specific UpgradeCode checks, and service path/account verification. Full Client, Host and Portable cannot coexist as Scoop packages; an existing external service, install or machine-wide settings are not taken over. No GESU_ALLOW_EXISTING bypass. A failed fresh install may leave downloaded files in Scoop; resolve the conflict and retry or remove the failed package.

The vendor MSI registers its service with automatic startup and four firewall exceptions for the GUI and service (TCP/UDP 5938); Scoop adds no other rules or protocol handlers. `INSTALLDRIVERS=0` and `DESKTOPSHORTCUTS=0` request minimal installation. The x86/x64 MSI additionally accepts optional driver properties for virtual monitor, printer, VPN, security-key redirection and audio; these are not supplied to ARM64 because its database lacks those properties. `STARTWITHWINDOWS=0` requests no GUI autostart; the service still starts. These switches require runtime verification. `ASSIGNMENTID=0` is the documented MSI table default; no APITOKEN, custom module ID, settings file or account assignment is supplied. The package does not configure Easy Access or a password. Set access in the official Host UI yourself, use MFA, and restrict trusted accounts and devices.

The Scoop Apps shortcut opens the vendor GUI via a launcher; it does not point a privileged service at user-writable Scoop files. Keep normal Program Files ACLs. The package checks for conflicting registrations and reparse points, but ACLs have not been independently tested on Windows. Do not install on a computer that depends on an active TeamViewer session for maintenance.

## Data and updates

Settings and logs in the registry, Program Files and AppData are outside Scoop persist. The MSI receives `REMOVE_TVSETTINGS=0`; back up settings yourself. The package does not import data or delete retained settings. A fresh reinstall may be blocked by retained machine-wide registry settings; review and resolve them explicitly. Close all TeamViewer windows and tray processes before `scoop update -g TeamViewer-Host` or `scoop uninstall -g TeamViewer-Host`. The helper stops only the verified owned service, refuses mismatched ProductCode and uses the vendor MSI to upgrade in place or uninstall. External vendor updates may change ProductCode; do not delete the ownership record while the service or registration exists. Configure supported vendor updater settings as appropriate; never leave an outdated exposed client.

Regional restrictions and vendor infrastructure dependency apply ([privacy policy](https://www.teamviewer.com/en-us/legal/privacy-and-cookies/), [regional announcement](https://community.teamviewer.com/English/discussion/122828/teamviewer-stands-with-ukraine-and-is-withdrawing-from-russia-belarus)). No live regional test. Main and Extras do not have a dedicated Host package; all-bucket search and alternative mirrors were not confirmed. The generic Windows portal version check follows Full Client; the version-specific Host URLs must remain available for all architectures. Live checkver, download and TLS checks were not possible in the analysis environment.

## Validation pending

Test in disposable Windows VMs: clean installation, signature validation, ProductCode/UpgradeCode, service account/path, actual driver and firewall behavior, access enrollment, no automatic assignment, shortcut, update and removal, retained settings, conflict with an externally installed Full Client and changed ProductCode. Test all architectures. PowerShell syntax/lint, Scoop schema and hash workflows have not been run. No icon added.
