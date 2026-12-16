# Browsers

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Browsers

- [ ] **Supermium**: Chromium fork that still runs on Windows XP, Vista, 7 and 8.x ([win32ss/supermium](https://github.com/win32ss/supermium); licence and Manifest V2 support to check, from memory); on Windows 7 it can also run Ruffle's browser extension, since the desktop `Ruffle` needs Windows 10. Scoop itself needs Windows 7 SP1 with PowerShell 5.1, so on XP and Vista the package is a recipe only (as `Paint.NET-3`). To check: release assets (portable zip vs installer, x64/x86/arm64), the profile folder for `persist` (`--user-data-dir`, as `Cromite`), its updater, which builds still run on which Windows, and whether WebGL works there (open [get.webgl.org](https://get.webgl.org/): a spinning cube means yes; old GPUs on Windows 7 and Vista may need a software renderer such as Mesa3D or SwiftShader).
