# SEGGER-J-Link

| | |
|---|---|
| Manifest | [`bucket/SEGGER-J-Link.json`](../../bucket/SEGGER-J-Link.json) |
| Upstream | [J-Link Software and Documentation Pack](https://www.segger.com/downloads/jlink/) (SEGGER, proprietary) |
| Install | `scoop install gesu/SEGGER-J-Link` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SEGGER-J-Link) (`unigetui://package?manager=scoop&source=gesu&id=SEGGER-J-Link`) |

J-Link V10.12 (9 Dec 2026) includes Commander, J-Flash, GDB Server, RTT, SWO, remote servers, configuration and licensing tools, probe firmware, documentation and examples. Use only with genuine SEGGER and authorized OEM products under the applicable license. Some features need separate probe licenses.

## Local installer

Obtain the installer for the native Windows architecture yourself from [SEGGER](https://www.segger.com/downloads/jlink/) after accepting the applicable terms. Leave it in the Downloads folder or Scoop cache. Browser duplicate suffixes such as (1) are accepted. Scoop downloads only a pinned bucket LICENSE placeholder, not the software, and does not automate acceptance or redistribute the vendor installers.

| Architecture | File | SHA-256 |
|---|---|---|
| x64 | `JLink_Windows_V1012_x86_64.exe` | `2d409cbb2c7ff994f81164c9df13e67e9319ea8579fbca1d282ba9d6bc22cd41` |
| ARM64 | `JLink_Windows_V1012_arm64.exe` | `3c26923a09318acb0c8781ff2adfd7e34c2874ff64c3d9d932d7adb52b2d254f` |

The [helper](../../scripts/segger-j-link/Install-JLink.ps1) checks the hash and valid SEGGER Authenticode signature, copies the installer to the package folder and rechecks it, extracts the NSIS payload using 7-Zip, validates the expected files and checks the PE architecture of Commander and the native DLL. The outer launcher is x86 for both releases. It discards NSIS-only plugins and the vendor uninstaller, retaining the application payload and included license. No installer is executed. No USB driver, service, external IDE DLL replacement, or hardware operation is performed by Scoop. An upstream installation can stay but may share settings and PATH names; conflicts with other Scoop shims stop installation.

## Tools and data

The Start menu exposes Commander, J-Flash/Lite/SPI, Configurator, GDB Server, RTT/SWO Viewer, Remote Server, License Manager, J-Mem and J-Scope. Command-line shims include JLink, JFlash, JFlashSPI_CL, JLinkGDBServerCL, JLinkRTTClient, JLinkRTTLogger, JLinkRemoteServerCL, JLinkSWOViewerCL and JRun. No server starts automatically. Do not start a server on an untrusted interface; configure access according to SEGGER documentation. Applications may prompt for firmware updates when a probe is connected. Scoop never performs them.

Modern probes can use WinUSB; [ARM64 requires WinUSB mode](https://kb.segger.com/J-Link_on_Windows_ARM). The x64 archive includes optional legacy driver files, but no driver setup is run. ARM64 has no USBDriver folder. Separate driver-only support needs its own review. IDEs that search the registry for the J-Link DLL may need their DLL path configured manually; Scoop does not register or replace it.

Keep custom projects, settings files and logs outside the package folder. The documented `%APPDATA%\SEGGER\JLinkDevices` and `%APPDATA%\SEGGER\FlashDevices` directories are retained by Windows, not Scoop persist. See [Device Support Kit](https://kb.segger.com/J-Link_Device_Support_Kit) and [SPI custom devices](https://kb.segger.com/J-Flash_SPI_-_Custom_Device_Support). Exact per-tool registry and other generated files remain unverified; don't edit bundled samples or firmware in place. No automatic update because each licensed local installer must be reviewed and hash-pinned.

The optional association for J-Flash projects (.jflash) adds an Open with entry without changing the existing default. The [J-Flash manual](https://kb.segger.com/UM08003_JFlash) documents -openprj. Import the generated file only if desired (default per-user Scoop path):

In cmd:
```cmd
reg import "%USERPROFILE%\scoop\apps\SEGGER-J-Link\current\install-associations.reg"
```

In PowerShell:
```powershell
reg import "$env:USERPROFILE\scoop\apps\SEGGER-J-Link\current\install-associations.reg"
```

For a global installation use its global current directory in an elevated shell. Uninstall removes only the package's own Open with entry and ProgID. Other firmware formats are deliberately not registered. Association runtime not yet verified.

## Validation

Maintainer-supplied 90,121,520-byte x64 and 80,541,544-byte ARM64 installers match the offline SHA-256 evidence. Both report valid Windows Authenticode signatures (SEGGER Microcontroller GmbH). 7-Zip identified NSIS-3 Unicode LZMA; x64 extraction succeeded (474 files, 192,591,783 bytes); ARM64 listing contained 386 files. Extracted x64 Commander started with DLL and program version 10.12, then reported no connected probe as expected. This proves startup on the tested host, not clean-machine independence or actual programming. ARM64 extraction/runtime, PE architecture enforcement in the helper, all other tools, hardware, Scoop lifecycle, exact licensing terms, associations and VirusTotal verdicts remain unverified. Main/Extras have no matching manifest; all-bucket search is incomplete.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/SEGGER-J-Link.json` (version `10.12`):

> Windows x64/ARM64. x64 Commander startup verified; ARM64 runtime, hardware binding, full GUI suite and clean-machine behavior not yet tested.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
