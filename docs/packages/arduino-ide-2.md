# Arduino-IDE-2

| | |
|---|---|
| Manifest | `bucket/Arduino-IDE-2.json` ([manifest](../../bucket/Arduino-IDE-2.json)) |
| Upstream | [arduino/arduino-ide](https://github.com/arduino/arduino-ide) (AGPL-3.0-or-later) |
| Install | `scoop install gesu/Arduino-IDE-2` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Arduino-IDE-2) (`unigetui://package?manager=scoop&source=gesu&id=Arduino-IDE-2`) |

Arduino IDE 2 is the Electron/Theia-based development environment for Arduino-compatible boards, with a debugger, serial monitor and board and library managers. The official Windows x64 ZIP extracts directly into the app folder. Arduino CLI and the language server are bundled; no separate CLI or drivers are installed. The alias [`Arduino-IDE`](arduino-ide.md) selects this line.

**Updates.** Use `scoop update Arduino-IDE-2`; do not install IDE updates through the IDE. In Preferences search for `arduino.checkForUpdates` and disable automatic checks if desired. This also affects automatic board/library and index updates; use the corresponding manual Arduino commands when needed. The package does not edit existing settings or patch upstream JavaScript. The [tagged updater](https://github.com/arduino/arduino-ide/blob/2.3.11/arduino-ide-extension/src/electron-main/ide-updater/ide-updater-impl.ts) sets its feed programmatically, so removing `app-update.yml` is not a reliable solution. Manual IDE updates remain possible; this is not an enforced updater block.

**Your data.** `%USERPROFILE%\.arduinoIDE`, `%LOCALAPPDATA%\Arduino15`, `%APPDATA%\arduino-ide` and the default sketchbook `Documents\Arduino` are outside Scoop. They survive update and uninstall; no migration or copying is needed. See [Arduino's file locations](https://support.arduino.cc/hc/en-us/articles/4415103213714-Find-sketches-libraries-board-cores-and-other-files-on-your-computer). Existing copies may share these folders. Install stops on another registered IDE 2 or Scoop `arduino`; `GESU_ALLOW_EXISTING=1` allows coexistence, not takeover. Close Arduino IDE before installation, update or uninstall.

**File association.** Optional `.ino` Open with entry with a unique ProgID, without replacing the existing default. In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\Arduino-IDE-2\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Arduino-IDE-2\current\install-associations.reg"
```

For a global installation substitute `%ProgramData%` or `$env:ProgramData`, respectively, in an elevated shell.
Uninstall removes only this package's Open with entry and ProgID. Windows association behavior needs testing.


**Verification.** Maintainer downloaded the official 2.3.11 ZIP (208,049,500 bytes), verified SHA-256 `c52f6bb6ae8ca511875d28b76d552c835a2f8c4dc0ef823614e0a107021a0544` against Extras, and ran `7z t` successfully (6,379 files; 1,271 directories). The executable is at the archive root. [VirusTotal](https://www.virustotal.com/gui/file/c52f6bb6ae8ca511875d28b76d552c835a2f8c4dc0ef823614e0a107021a0544) direct report unavailable. [SourceForge mirror](https://sourceforge.net/projects/arduino-ide.mirror/files/2.3.11/) lists the ZIP; byte equivalence and stable mirror URL not yet verified. All-bucket search, Windows tests, Scoop wrappers, TLS and icon remain pending. No claim of a clean scan or complete validation.

[All packages](../../README.md#packages)
