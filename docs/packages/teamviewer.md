# TeamViewer

| | |
|---|---|
| Manifest | [`bucket/TeamViewer.json`](../../bucket/TeamViewer.json) |
| Upstream | [TeamViewer](https://www.teamviewer.com/en-us/download/windows/) (proprietary, [EULA](https://www.teamviewer.com/en/eula/)) |
| Install | `scoop install -g gesu/TeamViewer` (elevated native PowerShell) |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=TeamViewer) (`unigetui://package?manager=scoop&source=gesu&id=TeamViewer`) |

**Not portable.** The official MSI is installed in Windows Program Files. It registers and starts the TeamViewer service (LocalSystem), registers firewall exceptions and the upstream file associations and URL protocols. The MSI has a terms-of-use property defaulting to accepted; review the EULA and [MSI deployment documentation](https://www.teamviewer.com/en/global/support/knowledge-base/teamviewer-classic/deployment/download-the-msi-package/) before choosing to install. MSI deployment is offered for qualifying licensed customers; the package does not grant those rights. Do not install on a computer you do not administer. Use [QuickSupport](teamviewer-quicksupport.md) for attended remote support without installing the full client.

## Verified artifacts

All three original supplied ZIPs contain one `update.msi` and independently match the [WinGet 15.84.8 manifest](https://github.com/microsoft/winget-pkgs/blob/master/manifests/t/TeamViewer/TeamViewer/15.84.8/TeamViewer.TeamViewer.installer.yaml). Read-only MSI database inspection confirms ProductVersion 15.84.8.0, architecture templates Intel/x64/Arm64, and complete embedded CAB payloads, with TeamViewer.exe and TeamViewer_Service.exe both at 15.84.8.0. The launch conditions reject incompatible existing products but do not require a previously installed TeamViewer. This is static evidence of a complete installer, not a successful fresh-install test.

| Build | ZIP SHA-256 | Inner MSI SHA-256 | MSI ProductCode |
|---|---|---|---|
| 32bit | `e5309884f753a1bd39bed6060692f2cb560bf4afd91cc26760f287077dfba7d8` | `016c9005ca557a6fa8e942fdda5a06180b83cda923d83c23180c5ab840efb544` | `{D1087382-92DD-4363-8A33-8850C39614FC}` |
| 64bit | `4380f6c67125d249be7d8a93edba3a0e1874f8463680c99cb101875edc65c63e` | `9d2c727f5efb46061912968f5a3608777272e2bf10c472c0d9172e096eacb398` | `{CD05BA55-5B78-4E18-BC07-1772DD7B3CD5}` |
| arm64 | `7308fee2e9933c30c517414cdbd0c19538243c5286c0dd9ac3f345980f2279a0` | `4e93256da43263f2a7cd8ff0fad82093a4f75518c0c895f838727b1d40072590` | `{B57FB64D-A891-4FDB-A123-5317BD417A59}` |

The embedded CMS RSA/SHA-256 signatures over the signed attributes verified using the TeamViewer Germany GmbH certificates. Full MSI structured-storage Authenticode digests, timestamp trust, certificate chain and revocation were not independently verified. Windows must report a valid signature and the expected signer when the hook opens the MSI. No MSI or binary was executed in the analysis environment. VirusTotal results are not confirmed.

The earlier NSIS x86/x64 downloads were 15.84.8.0, but ARM64 was 15.84.7.0. These MSI archives resolve that version discrepancy. Version-specific download URLs avoid the mutable latest EXEs. The version check follows the Windows portal, which still needs live testing; if any architecture is delayed, the package must not mix release versions. No verified alternative mirror.

## Installation behavior

The [management helper](../../scripts/teamviewer/Manage-TeamViewer.ps1) checks the MSI product and version read-only, rejects existing installations and services, then invokes Windows Installer. It uses Program Files (x86) for x86 on a 64-bit system, otherwise Program Files. It does not relocate a SYSTEM service into the Scoop directory or modify Program Files ACLs. Keep normal administrator-only write permissions on that directory. Custom or reparse-point install directories are not supported.

The MSI service and its start component belong to the main product feature. `STARTWITHWINDOWS=0` requests no GUI autostart, but does not disable that service. Four firewall entries concern the GUI and service TCP/UDP 5938. The package does not open additional ports or configure unattended access passwords, assignment or accounts. The properties `INSTALLDRIVERS=0`, `BLOCKVIRTUALMONITORINSTALL=1`, `INSTALLPRINTER=0`, `INSTALLVPN=0`, `INSTALLSECURITYKEYREDIRECTION=0`, `INSTALLVIRTUALAUDIO=0`, `DESKTOPSHORTCUTS=0` and `ENABLEOUTLOOKPLUGIN=false` request a minimal install. Actual driver and plugin registration behavior still needs Windows testing. The MSI itself registers supported file extensions and protocols, so Scoop does not add duplicate associations.

The Scoop Apps shortcut uses a small launcher to the installed client rather than a junction into Program Files. Other shortcuts, service and registrations are managed by Windows Installer.

## Updates, data and conflicts

An ownership record under HKLM\\SOFTWARE\\gesu\\Scoop\\TeamViewer records the ProductCode and installed directory only after successful installation. Updates validate that the recorded MSI registration and service executable path match; only then may the service be stopped. Close the client and any support sessions first. Never perform an update while depending on that TeamViewer connection. An update installs the new MSI over the old copy; a real uninstall calls msiexec /x for the owned ProductCode. The package does not forcibly kill unrelated processes or take over a standalone copy. The `GESU_ALLOW_EXISTING` override is not offered.

Settings and logs in Program Files, AppData and the registry are outside Scoop persist. The MSI is asked to keep settings (`REMOVE_TVSETTINGS=0`); back up important settings before installing, updating or removing. A clean install refuses even existing machine-wide TeamViewer settings or leftover program directories rather than importing them silently. If an external update changes ProductCode, the package stops; inspect and remove or reconcile the standalone installation manually before retrying. Do not delete the ownership record while the service or registered product still exists. If an install fails after Windows Installer changes the system, inspect Settings > Apps and Windows Installer logs before retrying. Restart if Windows Installer returns 3010.

Update with `scoop update -g TeamViewer`. The package does not patch the vendor's updater; configure its supported automatic-update setting or policy as appropriate. Do not leave an outdated exposed client. [Privacy policy](https://www.teamviewer.com/en-us/legal/privacy-and-cookies/) and [regional withdrawal announcement](https://community.teamviewer.com/English/discussion/122828/teamviewer-stands-with-ukraine-and-is-withdrawing-from-russia-belarus) describe vendor data handling and regional limitations; regional connectivity was not tested.

Extras' [teamviewer](https://github.com/ScoopInstaller/Extras/blob/master/bucket/teamviewer.json) is the separately licensed Portable edition, not the Full Client.

## Validation pending

Test in a disposable Windows VM: clean install and exit code, actual driver and Outlook registration, service image path, account, startup, ACL and firewall entries, GUI shortcut, retained settings, forced update, uninstall, conflict with an external copy and mismatch of the recorded ProductCode. Confirm Windows Authenticode validation, no unintended assignments or credentials and no residual service. Test x86/x64/ARM64 separately. The bucket's PowerShell syntax/lint, schema, live checkver, TLS, download and hash workflows have not been run here. No icon added.
