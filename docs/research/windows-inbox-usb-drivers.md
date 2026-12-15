# Windows inbox USB driver check packages

Research date: 15 December 2026. These are check packages, not redistribution or installation of Microsoft binaries. Microsoft ships USB class drivers with Windows and PnP selects a matching driver for a compatible interface. See [USB classes](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/supported-usb-classes), [CDC](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/usb-driver-installation-based-on-compatible-ids), and [WinUSB matching](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/automatic-installation-of-winusb).

| Driver | INF | Function |
|---|---|---|
| `usbser.sys` | `usbser.inf` | CDC/ACM serial |
| `usbstor.sys` | `usbstor.inf` | USB Mass Storage, including compatible UF2 bootloaders |
| `uaspstor.sys` | `uaspstor.inf` | UAS storage, not required for UF2 |
| `winusb.sys` | `winusb.inf` | Compatible WinUSB interfaces; no forced binding |

The [Mesh Node T1 documentation](https://meshtastic.org/docs/hardware/devices/heltec-automation/mesh-node/) identifies nRF52840 and UF2 firmware. The T1 package depends only on CDC and MSC validation. The existing ESP32-focused Heltec bundle is not changed. No evidence of actual device binding is inferred from the presence of files.

## Implementation and limits

Each checker requires an elevated native PowerShell session, uses [Get-WindowsDriver -Online -All](https://learn.microsoft.com/en-us/powershell/module/dism/get-windowsdriver) to find the inbox INF, checks the deployed binary or a signed candidate under the matching Driver Store package directories, and verifies [Authenticode](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.security/get-authenticodesignature). `-All` is important: `pnputil /enum-drivers` lists third-party packages, not all inbox packages. Staging and device installation are separate operations (see [Driver Store](https://learn.microsoft.com/windows-hardware/drivers/install/driver-store)). An absent System32 driver file is not by itself proof of corruption. A staged candidate may not be the active driver; multiple package versions can coexist. A signature status other than Valid is an inconclusive/failed validation, not a malware verdict. A package version of 1.0 identifies the checker, not a Windows driver version. Windows Update owns the driver lifecycle. There is no automatic repair, device rescan, registry change, driver staging, removal, or firmware flashing. The optional [PnPUtil rescan](https://learn.microsoft.com/en-us/windows-hardware/drivers/devtest/pnputil-command-syntax) is a separate manual troubleshooting operation and is not run by these manifests.

The technical payload is the existing pinned bucket LICENSE, whose bytes were retrieved through the GitHub connector and SHA-256 verified against the existing manifest hash. No independent Microsoft driver files were downloaded or submitted to VirusTotal. No fresh VT verdict for the placeholder is claimed. No matching package was identified by a limited indexed search; comprehensive all-bucket coverage was not verified. No Windows host, physical T1, PowerShell lint, Scoop schema tests or actual Scoop lifecycle were available in the authoring environment. On 15 Dec 2026 the maintainer ran the exact four checker hooks in a standalone read-only smoke test (PowerShell 7.7.1, native AMD64, Windows build 10.0.26100.0): all four returned PASS and Authenticode Valid. Reported SYS versions: usbser.sys 10.0.26100.10248; usbstor.sys 10.0.26100.1; uaspstor.sys 10.0.26100.10068; winusb.sys 10.0.26100.10248. All inbox INF inventory checks passed. No staged-binary fallback message appeared, so that path remains untested. This is not a Scoop lifecycle or a physical T1 test; x86 and ARM64 remain untested.

## Windows validation plan

1. On a clean Windows 10/11 VM or maintainer PC, check `Get-WindowsDriver -Online -All` and `Get-AuthenticodeSignature` for each component. A device need not be connected to check the inbox inventory. Verify behavior on x64, then available x86 and ARM64 installations.
2. Install each checker globally and force-update it, then uninstall it. Compare DISM inventory and device binding before/after; only the Scoop markers should change. No missing or corrupt system driver should be repaired by these hooks.
3. Install the T1 bundle. Check its COM device in normal firmware and its removable UF2 drive in bootloader mode, without flashing. Confirm the selected device drivers and hardware IDs in Device Manager. A valid system-file signature is not proof of binding.
4. Verify the pinned LICENSE download, bucket schema/style and PowerShell code with repository wrappers; confirm the intentional missing update configuration and compare coverage metrics. Never upload local Windows driver files to VirusTotal as part of this test.

[Heltec USB compatibility](heltec-usb-drivers.md) · [Research index](README.md)
