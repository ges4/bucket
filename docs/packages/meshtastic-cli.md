# Meshtastic CLI

| | |
|---|---|
| Manifest | [`bucket/Meshtastic-CLI.json`](../../bucket/Meshtastic-CLI.json) |
| Upstream | [meshtastic/python](https://github.com/meshtastic/python) (GPL-3.0-only) |
| Install | `scoop install gesu/Meshtastic-CLI` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Meshtastic-CLI) (`unigetui://package?manager=scoop&source=gesu&id=Meshtastic-CLI`) |

Official [Meshtastic Python CLI](https://meshtastic.org/docs/software/python/cli/installation/) for configuring mesh devices, sending messages and reading telemetry via USB serial, TCP or Bluetooth LE. The `meshtastic` command is on the PATH; the Scoop Apps shortcut displays help and waits for a key.

The official universal wheel from [PyPI](https://pypi.org/project/meshtastic/) is hash checked by Scoop. The installer uses `uv` to create a private Python 3.13 and virtual environment inside the app folder, and installs the local wheel with its `cli` extra. Install and update require internet access; transitive dependencies are resolved at install time and are not locked. The optional `analysis` and `tunnel` extras are not included. No system Python is modified. Excavator reads the wheel URL and hash from PyPI's JSON API.

```powershell
meshtastic --help
meshtastic --port COM3 --info
meshtastic --host 192.168.1.100 --info
Get-PnpDevice -PresentOnly -Class Ports
```

A CP210x USB-UART device may need [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md), installed separately and globally from an elevated shell. No driver is installed automatically.

Node configuration lives on the device. Configuration exports are user-selected YAML files; no file association is registered for generic YAML files. No data migration is performed. An existing non-Scoop CLI on PATH is warned about; another Scoop app owning the shim blocks installation. `scoop update Meshtastic-CLI` and `scoop uninstall Meshtastic-CLI` manage this copy without changing the radio firmware or removing the separate driver.

Version 2.7.11: wheel (428,444 bytes) and source archive were downloaded and listed by the maintainer; both SHA-256 values matched the official JSON API. [Wheel VirusTotal report](https://www.virustotal.com/gui/file/adb020f2cd7ace53896c6bf487f2d2136498dd88052c41a2aa6fb7a4634971b5) was not accessible during research, so no clean verdict is claimed. Windows installation, dependency resolution, Scoop autoupdate, and uninstall remain to be tested. Main and Extras had no meshtastic manifest; all-bucket search was inconclusive.

[All packages](../../README.md#packages)
