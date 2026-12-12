# TortoiseSVN

| | |
|---|---|
| Manifest | [`bucket/TortoiseSVN.json`](../../bucket/TortoiseSVN.json) |
| Upstream | [tortoisesvn.net](https://tortoisesvn.net) (Stefan Küng and others, GPL-2.0-only), files on [SourceForge](https://sourceforge.net/projects/tortoisesvn/) |
| Install | `scoop install gesu/TortoiseSVN` (overlays need `scoop install -g gesu/TortoiseSVN`) |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=TortoiseSVN` |

[TortoiseSVN](https://tortoisesvn.net): an Apache Subversion (SVN) client built into Windows Explorer (context menu, status overlays, property page), with TortoiseMerge, TortoiseIDiff, TortoiseBlame, the repository browser, the project monitor and the Subversion command line.

Downloads the official MSI for x64, x86 or ARM64 (`TortoiseSVN-<version>-<arch>-svn-<svn version>.msi`) from SourceForge, where upstream's download page links, and unpacks it instead of running it. Upstream publishes SHA-1 on its download page; SourceForge lists SHA-256 for every file, and autoupdate takes the hash from there. `checkver` reads SourceForge's `best_release.json`, the file upstream marks as the current download (the x64 MSI).

## Commands and shortcuts

- `svn`, `svnadmin`, `svnbench`, `svndumpfilter`, `svnlook`, `svnmucc`, `svnrdump`, `svnserve`, `svnsync`, `svnversion` and `SubWCRev`.

*Scoop Apps* gets a **TortoiseSVN** folder with **TortoiseSVN Repository Browser**, **TortoiseSVN Project Monitor**, **TortoiseSVN Settings**, **TortoiseMerge**, **TortoiseIDiff** and **Subversion command line** (a micro-launcher that prints the version and `svn help`). Everything else starts from Explorer's menu once it is registered.

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops if another Scoop app owns the `svn` commands (a Subversion package from another bucket) and warns about another `svn` on the `PATH` (SlikSVN, VisualSVN, CollabNet): the one first on the `PATH` answers.

## Settings and data

TortoiseSVN keeps its settings in `HKCU\Software\TortoiseSVN` and `%APPDATA%\TortoiseSVN`, and Subversion its own (`config`, `servers`, saved logins) in `%APPDATA%\Subversion`. Nothing is written next to the program, so there is no `persist`, and a copy installed with the MSI leaves the same settings behind for this one: nothing has to be moved.

## Explorer integration

The MSI registers the Explorer extension itself; Scoop does not run it, so `post_install` writes `.reg` files into the app folder instead, made from the MSI's own registry table by [`scripts/tortoisesvn/make-reg-templates.py`](../../scripts/tortoisesvn/make-reg-templates.py) and pointing at the `current` folder (so they survive updates). As with [`Git`](git.md), nothing is imported by itself; import what you want once:

```cmd
reg import "%USERPROFILE%\scoop\apps\TortoiseSVN\current\install-context.reg"
reg import "%USERPROFILE%\scoop\apps\TortoiseSVN\current\install-associations.reg"
```

In PowerShell, `%USERPROFILE%` is not expanded; use:

```powershell
reg import "$env:USERPROFILE\scoop\apps\TortoiseSVN\current\install-context.reg"
reg import "$env:USERPROFILE\scoop\apps\TortoiseSVN\current\install-associations.reg"
```

- `install-context.reg`: the context menu, property page, drag-and-drop menu and copy hook; the SubWCRev COM object; `svn:`, `svn+ssh:`, `tsvn:` and `tsvncmd:` links; the paths TortoiseSVN looks up (`Software\TortoiseSVN\Directory`, `ProcPath` and so on, added next to your settings).
- `install-associations.reg`: `.diff` and `.patch` files open in TortoiseUDiff.
- **Overlays** (the status icons on files and folders) need a global install, since Explorer reads them only from `HKLM`. `scoop install -g` writes two more files; import them from an elevated shell:

  ```cmd
  reg import "%ProgramData%\scoop\apps\TortoiseSVN\current\install-overlays.reg"
  reg import "%ProgramData%\scoop\apps\TortoiseSVN\current\install-overlays-dll.reg"
  ```

  `install-overlays-dll.reg` registers the shared TortoiseOverlays handler, which TortoiseGit uses too. If another copy is already registered (TortoiseGit's), the file is not written and TortoiseSVN's overlays go through that copy. Windows shows at most 15 overlay handlers, OneDrive and Dropbox included; TortoiseOverlays takes 9 slots and puts leading spaces in their names so they come first.

A global install writes everything under `HKLM` instead of `HKCU`. Restart Explorer (or sign out) after importing. `scoop uninstall TortoiseSVN` imports the matching `uninstall-*.reg` files; the TortoiseOverlays handler is removed only if it still points at this copy. Explorer keeps the extension loaded until it restarts, so if Scoop cannot delete the app folder, restart Explorer and run `scoop uninstall TortoiseSVN` again.

**Windows 11 menu.** Upstream's MSI also registers the new Windows 11 context menu (a sparse MSIX package, `bin\package.msix`) for each user at logon. Here it is left out; run once if you want it:

```cmd
"%USERPROFILE%\scoop\apps\TortoiseSVN\current\bin\TortoiseProc.exe" /command:registerwin11contextmenu
```

`scoop uninstall` removes the package if it was registered from this copy. The classic menu (*Show more options*) works without it.

**Not registered:** the 32-bit copy of the extension (the menu in file dialogs of 32-bit programs: the x64 MSI's 32-bit TortoiseOverlays.dll unpacks onto the same path as the 64-bit one), and the Explorer folder types for libraries of working copies. Diff scripts for Office and OpenOffice files are in `Diff-Scripts`; add them in *Settings > Diff Viewer > Advanced* if you need them.

## Visual C++ runtime

The MSI installs the Visual C++ runtime into the system folders. The unpacked copy puts the DLLs the MSI carries (`System64` on x64, `System` on x86) into `bin`, which covers the programs. The Explorer extension runs inside Explorer, though, and takes the runtime from Windows; the ARM64 MSI carries none at all. So the package suggests [`VCRedist-14`](vcredist-14.md) and warns on install if the runtime for its architecture is missing; it installs only globally, so it cannot be a `depends`:

```powershell
scoop install -g gesu/VCRedist-14   # elevated shell
```

## Updates

`TSVNCache.exe`, the status cache behind the overlays, keeps running from the app folder; `pre_uninstall` stops it before an update or uninstall (it starts again on demand). If Scoop still says TortoiseSVN is running, end it with `taskkill /im TSVNCache.exe`.

## Programs installed outside Scoop

A fresh install stops if TortoiseSVN is installed with upstream's MSI (found by its entry in *Installed apps*): both copies would register the same extension and run their own cache. There is no `GESU_ALLOW_EXISTING` override, since Scoop cannot take an MSI install over. Uninstall it in *Settings > Apps > Installed apps*; your settings stay and this copy uses them.

## Switching from Extras' package

Scoop treats `extras/tortoisesvn` and `gesu/TortoiseSVN` as the same app. If you imported Extras' `.reg` files, import its `tortoisesvn-uninstall.reg` first (they point at the old folder), then:

```powershell
scoop uninstall tortoisesvn
scoop install gesu/TortoiseSVN
```

Extras' package is otherwise similar: the same MSIs, unpacked the same way, with `.reg` templates of its own (they mix `HKCR` and `HKLM` keys, so most of the file only works from an elevated shell).

[All packages](../../README.md#packages)
