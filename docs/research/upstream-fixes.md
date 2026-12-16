# Upstream fixes

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Upstream fixes

- [ ] **BCU icons for Scoop apps**: Bulk Crap Uninstaller takes a Scoop app's icon only from shortcut targets that are `.ico` or `.exe` (`source/UninstallTools/Factory/ScoopFactory.cs`), so the 66 packages here whose shortcut opens a `.cmd` micro-launcher get the console icon, and the fourth shortcut field (icon) is ignored. Suggest a small PR to [Klocman/Bulk-Crap-Uninstaller](https://github.com/Klocman/Bulk-Crap-Uninstaller): also try `x[3]` of each shortcut before its target. Show the diff and text before opening it.
