# MeshCore CLI

| | |
|---|---|
| Manifest | [`bucket/MeshCore-CLI.json`](../../bucket/MeshCore-CLI.json) |
| Upstream | [meshcore-dev/meshcore-cli](https://github.com/meshcore-dev/meshcore-cli) (MIT) |
| Install | `scoop install gesu/MeshCore-CLI` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MeshCore-CLI) (`unigetui://package?manager=scoop&source=gesu&id=MeshCore-CLI`) |

Command-line interface for MeshCore companion radios via USB serial, TCP or Bluetooth LE, plus the raw serial repeater console. Both upstream commands, `meshcore-cli` and `meshcli`, are on PATH; the Scoop Apps shortcut displays help and waits for a key.

The universal official [PyPI wheel](https://pypi.org/project/meshcore-cli/) is hash checked by Scoop. A private uv-managed Python 3.13 and virtual environment inside the app directory install the local wheel and dependencies. Install and update require internet access; transitive dependencies are not locked. The system Python is unchanged. Excavator reads wheel URL and SHA-256 from the PyPI JSON API. No firmware or driver is installed.

```powershell
meshcore-cli -h
meshcli -v
meshcore-cli -l
meshcore-cli -s COM3 infos
meshcore-cli -t 192.168.1.100 infos
meshcore-cli -S
meshcore-cli -r -s COM3
```

The connection must match the firmware transport. A BLE-only companion may not support USB serial companion commands. The raw serial repeater console (`-r`) targets repeater firmware, not the companion binary protocol. Pair BLE devices through the OS as needed. For a CP210x USB-UART device, the optional separate [SiLabs CP210x driver](silabs-cp210x-driver.md) may be required.

The upstream CLI stores optional settings in `%USERPROFILE%\.config\meshcore` if that directory exists. Creating it enables remembered BLE device addresses and CLI history; it can also contain initialization scripts, message logs and repeater credentials. The directory is outside the Scoop app, shared with standalone copies and not removed or migrated on install, update or uninstall. Back it up and protect its contents. An existing standalone CLI on PATH triggers a warning; another Scoop package owning either shim blocks installation. No file associations are registered.

## Verification

Version 1.6.18: the official wheel (67,119 bytes) downloaded successfully, ZIP integrity passed and SHA-256 matched PyPI. Wheel metadata confirmed both console entry points and MIT licence. Linux Python 3.12 installation via uv and both help/version commands passed; Windows x64 dependency resolution for Python 3.13 passed. The Scoop search index returned only MeshApp and MeshApp-Unstable for MeshCore, not a CLI package. No counterpart was found in Main or Extras. The [VirusTotal report](https://www.virustotal.com/gui/file/22dd8ec46cabafa5b6eeb5b966394cd8078cdefaaa34d54dcee1952694f867ba) was inaccessible (HTTP 403); no verdict is claimed. Native Windows lifecycle, hardware connections and actual Scoop autoupdate remain to be tested. No UniGetUI icon requested.

[All packages](../../README.md#packages)
