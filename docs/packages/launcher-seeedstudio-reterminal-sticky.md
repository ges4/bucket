# Launcher-seeedstudio-reterminal-sticky

| | |
|---|---|
| Manifest | [`bucket/Launcher-seeedstudio-reterminal-sticky.json`](../../bucket/Launcher-seeedstudio-reterminal-sticky.json) |
| Upstream | [bmorcelli/Launcher](https://github.com/bmorcelli/Launcher) |
| Install | `scoop install gesu/Launcher-seeedstudio-reterminal-sticky` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Launcher-seeedstudio-reterminal-sticky) |

Official board-specific firmware image for upstream target `seeedstudio-reterminal-sticky`. This is data for the target device, not a Windows program or a universal image. The Scoop Apps shortcut opens the installed image folder; neither installing, updating, uninstalling nor opening the shortcut writes to hardware. No host architecture selector is needed for firmware data. The optional [esptool](esptool.md) is a separate host utility with its own supported architecture.

Use the [upstream supported devices guide](https://github.com/bmorcelli/Launcher/wiki/Supported-devices) and [installation instructions](https://github.com/bmorcelli/Launcher#how-to-install) to confirm the physical device, flash layout and recovery method before flashing. Do not assume the offset from a different target is valid. Back up the device and its settings first. No serial port or USB driver is accessed by Scoop.

## Files and verification

| Asset | Bytes | SHA-256 |
|---|---:|---|
| [Launcher-seeedstudio-reterminal-sticky.bin](https://github.com/bmorcelli/Launcher/releases/download/3.1.0/Launcher-seeedstudio-reterminal-sticky.bin) | 1300336 | [`7063b47c6442480e35b1185906a658c6160176010d1e55f4fc5ddcc199e3d1e5`](https://www.virustotal.com/gui/file/7063b47c6442480e35b1185906a658c6160176010d1e55f4fc5ddcc199e3d1e5) |

The [stable 3.1.0 release](https://github.com/bmorcelli/Launcher/releases/tag/3.1.0) download matched the published digest and size independently. ESP image magic was found at file offsets `0x0` and `0x10000`; these observations are not flash instructions or a full image layout validation. The project is MIT licensed. No alternative verified mirror was identified. Checkver selects the exact asset in the latest stable release; autoupdate uses the same asset name and published digest. Windows lifecycle, full Scoop wrapper tests, hardware execution, direct TLS certificate inspection and VirusTotal verdict remain unverified.

No persist, file association, command shim or external installation conflict is required for independent, read-only firmware data. Keep backups outside the app directory. See [Launcher research](../research/mesh-radio/development.md#launcher-and-multi-boot).

[All packages](../../README.md#packages)
