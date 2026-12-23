# Launcher-m5stack-atoms3r

| | |
|---|---|
| Manifest | [`bucket/Launcher-m5stack-atoms3r.json`](../../bucket/Launcher-m5stack-atoms3r.json) |
| Upstream | [bmorcelli/Launcher](https://github.com/bmorcelli/Launcher) |
| Install | `scoop install gesu/Launcher-m5stack-atoms3r` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Launcher-m5stack-atoms3r) |

Official board-specific firmware image for upstream target `m5stack-atoms3r`. This is data for the target device, not a Windows program or a universal image. The Scoop Apps shortcut opens the installed image folder; neither installing, updating, uninstalling nor opening the shortcut writes to hardware. No host architecture selector is needed for firmware data. The optional [esptool](esptool.md) is a separate host utility with its own supported architecture.

Use the [upstream supported devices guide](https://github.com/bmorcelli/Launcher/wiki/Supported-devices) and [installation instructions](https://github.com/bmorcelli/Launcher#how-to-install) to confirm the physical device, flash layout and recovery method before flashing. Do not assume the offset from a different target is valid. Back up the device and its settings first. No serial port or USB driver is accessed by Scoop.

## Files and verification

| Asset | Bytes | SHA-256 |
|---|---:|---|
| [Launcher-m5stack-atoms3r.bin](https://github.com/bmorcelli/Launcher/releases/download/3.1.0/Launcher-m5stack-atoms3r.bin) | 1548112 | [`748bfb6fbc5ddb60b95cff4ce4d645f019c2049d5d2741d7bf04b5c2b4a0fe17`](https://www.virustotal.com/gui/file/748bfb6fbc5ddb60b95cff4ce4d645f019c2049d5d2741d7bf04b5c2b4a0fe17) |

The [stable 3.1.0 release](https://github.com/bmorcelli/Launcher/releases/tag/3.1.0) download matched the published digest and size independently. ESP image magic was found at file offsets `0x0` and `0x10000`; these observations are not flash instructions or a full image layout validation. The project is MIT licensed. No alternative verified mirror was identified. Checkver selects the exact asset in the latest stable release; autoupdate uses the same asset name and published digest. Windows lifecycle, full Scoop wrapper tests, hardware execution, direct TLS certificate inspection and VirusTotal verdict remain unverified.

No persist, file association, command shim or external installation conflict is required for independent, read-only firmware data. Keep backups outside the app directory. See [Launcher research](../research/mesh-radio/development.md#launcher-and-multi-boot).

[All packages](../../README.md#packages)
