# Arduino-IDE-1

| | |
|---|---|
| Manifest | `bucket/Arduino-IDE-1.json` ([manifest](../../bucket/Arduino-IDE-1.json)) |
| Upstream | [arduino/Arduino](https://github.com/arduino/Arduino) (GPL-2.0-or-later for the IDE; bundled components have their own licences) |
| Install | `scoop install gesu/Arduino-IDE-1` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Arduino-IDE-1) (`unigetui://package?manager=scoop&source=gesu&id=Arduino-IDE-1`) |

Classic Java-based Arduino IDE, final 1.x release (1.8.19, December 2021). The official Windows ZIP includes Java, AVR tools and libraries. It installs alongside [`Arduino-IDE-2`](arduino-ide-2.md) with a separate shortcut. No command shims or drivers are installed. Use current drivers appropriate to the board rather than the old bundled driver installers. This is a legacy release, not a currently maintained IDE; prefer IDE 2 for new work.

**Portable data.** The package creates the `portable` directory before Scoop persists it. The intended location for settings, downloaded cores and the default sketchbook is `%USERPROFILE%\scoop\persist\Arduino-IDE-1\portable`. Existing standalone settings are not copied. The package is user-only (no `-g`) because the portable data must be writable. Sketches saved outside the portable folder are not managed by Scoop. Validate portable behavior with Scoop's junction on Windows. IDE 2 uses Arduino's normal per-user directories.

**Updates.** No checkver/autoupdate: upstream identifies 1.8.19 as the final IDE 1 release. Do not follow IDE 2 releases automatically. See [supported versions](https://support.arduino.cc/hc/en-us/articles/22301294333084-Supported-versions-of-Arduino-IDE).

**File association.** Optional `.ino` Open with entry with a unique ProgID, without replacing the existing default. In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\Arduino-IDE-1\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Arduino-IDE-1\current\install-associations.reg"
```

Uninstall removes only this package's Open with entry and ProgID. Windows association behavior needs testing.


Close IDE 1 before updating or uninstalling. A registered standalone IDE 1 triggers a warning; the portable data is separate. No migration from a standalone copy is performed.

**Verification.** Maintainer downloaded the official ZIP (210,670,368 bytes) from downloads.arduino.cc, measured SHA-256 `c704a821089eab2588f1deae775916219b1517febd1dd574ff29958dca873945`, and ran `7z t` successfully (3,864 files and 844 directories). `arduino-1.8.19` is the archive's top-level folder and contains `arduino.exe`, `arduino_debug.exe` and `java/bin/java.exe`. The hash was obtained from the maintainer's log, not independently downloaded by the assistant. [VirusTotal](https://www.virustotal.com/gui/file/c704a821089eab2588f1deae775916219b1517febd1dd574ff29958dca873945) report not verified. Windows tests, Scoop wrappers, TLS, wider bucket search and mirror verification remain pending.

[All packages](../../README.md#packages)
