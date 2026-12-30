# ASIO4ALL

| | |
|---|---|
| Manifest | [`bucket/ASIO4ALL.json`](../../bucket/ASIO4ALL.json) |
| Upstream | [Michael Tippach](https://asio4all.org/) · [Freeware terms from the 2.22 installer](../../licenses/ASIO4ALL.txt) |
| Install | `scoop install -g gesu/ASIO4ALL` from an elevated shell |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ASIO4ALL) (`unigetui://package?manager=scoop&source=gesu&id=ASIO4ALL`) |

ASIO4ALL exposes WDM audio devices to ASIO applications. [Version 2.22](https://asio4all.org/version-2-22/) officially supports Windows 10 and 11, including ARM64. Review the freeware terms before installing.

## Installation and use

The official NSIS installer runs with `/S` and places the driver under the global Scoop version directory. It registers ASIO4ALL for the entire machine and can create its own Start menu and desktop shortcuts. Scoop leaves vendor shortcuts to the installer. Select **ASIO4ALL v2** in the [audio application's settings](https://asio4all.org/getting-started/) or open **ASIO4ALL v2 Settings** in Scoop Apps for offline configuration. There are no file associations.

Remove any standalone copy or `nonportable/asio4all-np` through its original installer or package manager first. Check for remaining ASIO registrations and ASIO4ALL v2 directories in Program Files. There is no takeover option. [Per-user settings](https://asio4all.org/about/developer-resources/user-registry-settings/) reside in HKCU. Scoop neither imports nor persists them. Native ARM64 applications share one configuration.

Close the panel and audio hosts before running `scoop update -g ASIO4ALL` or `scoop uninstall -g ASIO4ALL` from an elevated shell. Both run the old version's silent uninstaller after checking its registration and file locks. An interrupted update can leave audio hosts without ASIO4ALL until reinstallation.

## Verification

The [download page](https://asio4all.org/about/download-asio4all/) supplies the version and a single multilingual installer. No upstream checksum or independent mirror with verified identical bytes was found. The 557,232-byte installer matched the SHA-256 in [Nonportable](https://github.com/ScoopInstaller/Nonportable/blob/HEAD/bucket/asio4all-np.json). Archive inspection confirmed the settings panel, x86, x64 and ARM64 payloads and NSIS uninstall registration.

Windows validation remains open for unattended setup, device selection, shortcut launch, conflict handling, update, settings retention and removal. A [VirusTotal result](https://www.virustotal.com/gui/file/0d4f0c63bf5df077e4c74f18372f72b8e875a9abea499fea78aaa9f56022ac7e) was unavailable.
