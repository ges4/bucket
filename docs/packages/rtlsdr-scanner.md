# RTLSDR Scanner

| | |
|---|---|
| Manifest | [`bucket/RTLSDR-Scanner.json`](../../bucket/RTLSDR-Scanner.json) |
| Upstream | [EarToEarOak/RTLSDR-Scanner](https://github.com/EarToEarOak/RTLSDR-Scanner) (GPL-3.0-or-later) |
| Install | `scoop install gesu/RTLSDR-Scanner` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=rtlsdr-scanner) (`unigetui://package?manager=scoop&source=gesu&id=rtlsdr-scanner`) |

A spectrum analyser for scanning ranges of frequencies with an RTL-SDR receiver. This package deliberately tracks the [standalone x64 release 1.3.0](https://github.com/EarToEarOak/RTLSDR-Scanner/releases/tag/v1.3.0) (2017-08-07), not the 1.3.2 NSIS network installer (2018-05-05), which installs Python 2.7, fetches dependencies over HTTP and invokes unpinned pip installations. No separate system Python is required. The bundled Python 2.7 and old libraries are unsupported; this is a legacy package, not a security-maintained build.

**Dependencies.** The standalone executable contains a PyInstaller archive but no RTL-SDR or libusb DLLs. The manifest copies `rtlsdr.dll` from the 64-bit [`RTL-SDR-Blog`](rtl-sdr-blog.md) dependency after verifying its PE machine type. The upstream [Windows build script](https://github.com/rtlsdrblog/rtl-sdr-blog/blob/V1.4.1/contrib/build-windows.sh) statically links libusb, libgcc and winpthread, so a separate libusb DLL is not required by that build. No global PATH change is made. Refresh the local copy after a dependency update with `scoop update -f RTLSDR-Scanner`. [`Zadig`](zadig.md) is suggested for WinUSB; no driver is installed or replaced automatically. Compatibility with the current RTL-SDR library, Windows and actual receiver hardware needs a launch and scan test.

**Settings and files.** The upstream source uses `wx.Config('rtlsdr-scanner')` (current-user registry on Windows). Settings remain after uninstall, including `scoop uninstall -p`; scan files are saved in user-selected locations. A fresh install stops if the upstream installer is registered; no migration is performed, and any remaining shared settings may be read by the application.

**File associations.** Optional Open with registration for `.rfs` uses the package's own ProgID and stable `current` path, without changing the default application. To enable it with a default per-user Scoop install:

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\RTLSDR-Scanner\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\RTLSDR-Scanner\current\install-associations.reg"
```

For a global install, use `%ProgramData%` (cmd) or `$env:ProgramData` (PowerShell) instead of the user profile and run from an elevated shell. Uninstall removes the package's Open with registration, not other programs' associations.

**Updates and verification.** The version check searches release asset URLs for the exact standalone executable name, not the latest release tag alone. The GitHub API returned 1.3.0 for that pattern; future releases containing that same asset name can be picked up. The package is in the EOL monthly tier. No independent mirror was confirmed. No matching package was found in Scoop Main or Extras; the all-bucket search was inconclusive.

The maintainer downloaded the original 43,122,460-byte PE32+ AMD64 executable. The uploaded file independently matched SHA-256 `98ed754c049becdb1c2abf676fc9fb99b0e3adc96cb19991e8413be000f93a00`. Authenticode was `NotSigned`. Static inspection found a Python 2.7 PyInstaller archive with 1,821 entries and no `rtlsdr.dll` or `libusb-1.0.dll`. [VirusTotal report](https://www.virustotal.com/gui/file/98ed754c049becdb1c2abf676fc9fb99b0e3adc96cb19991e8413be000f93a00): not retrieved; no verdict is claimed. Windows installation, association registration, update, uninstall and receiver operation remain untested. The image ad-block check is pending.

[All packages](../../README.md#packages)
