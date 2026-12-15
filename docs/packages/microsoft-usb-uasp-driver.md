# Microsoft-USB-UASP-Driver

| | |
|---|---|
| Manifest | [`bucket/Microsoft-USB-UASP-Driver.json`](../../bucket/Microsoft-USB-UASP-Driver.json) |
| Upstream | [Microsoft Learn](https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/supported-usb-classes) |
| Install | `scoop install -g gesu/Microsoft-USB-UASP-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Microsoft-USB-UASP-Driver) (`unigetui://package?manager=scoop&source=gesu&id=Microsoft-USB-UASP-Driver`) |

Read-only validation package for **USB Attached SCSI storage** on Windows 10/11. Checks an inbox `uaspstor.inf` entry reported by DISM, then checks the deployed `uaspstor.sys` or a signed candidate in the matching Driver Store package directories. Authenticode must report `Valid`; displays the checked file version. A staged candidate is not necessarily the active driver. A missing component, failed inventory or unconfirmed signature prevents the check package from installing. This is intentionally conservative; it does not prove that the correct interface is bound or operational.

The only download is the pinned bucket LICENSE (Unlicense). Windows driver binaries and their licence remain part of Windows, not the Scoop payload. Windows Update and Windows servicing own their versions. There is no `checkver`, `autoupdate`, shortcut, shim, persist, standalone data, migration or uninstall hook. Uninstalling this marker leaves Windows unchanged.

Use native-architecture elevated PowerShell; DISM inventory must be accessible. x86/x64/ARM64 support is a design target, not a tested claim. Re-run with `scoop update -g -f Microsoft-USB-UASP-Driver`. Do not substitute this check for device-specific INF selection. If Windows reports a problem, inspect it with Device Manager or Microsoft servicing tools. Do not force a driver bind.

Maintainer smoke test, 15 Dec 2026: native AMD64 Windows build 10.0.26100.0, PowerShell 7.7.1, the exact checker hook returned PASS; uaspstor.sys 10.0.26100.10068, Authenticode Valid, and the inbox INF inventory check passed. The Driver Store fallback, physical device binding and actual Scoop install, forced update and uninstall remain untested.

[Windows inbox USB driver research](../research/windows-inbox-usb-drivers.md) · [All packages](../../README.md#packages)
