# MobaXterm

| | |
|---|---|
| Manifest | [`bucket/MobaXterm.json`](../../bucket/MobaXterm.json) |
| Upstream | [mobaxterm.mobatek.net](https://mobaxterm.mobatek.net) (Mobatek, [Home Edition license](../../licenses/MobaXterm.txt)) |
| Install | `scoop install gesu/MobaXterm` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=MobaXterm` |

Tabbed SSH, Telnet, RDP, VNC, serial and SFTP client with a built-in X server (MobaX, based on Xorg) and Unix tools (Cygwin, from the bundled `CygUtils64.plugin`). The official portable zip of the free Home Edition; the exe, which upstream names after the version (`MobaXterm_Personal_26.7.exe`), is renamed to `MobaXterm.exe`, so the command `MobaXterm` and the shortcut stay the same across updates.

## Settings and sessions

MobaXterm keeps its settings, saved sessions and their passwords in `MobaXterm.ini` next to the exe (sessions can also be exported as `*.mxt3`). It saves the file by writing a new one, which would break the hard link Scoop uses to persist a single file, so the manifest copies `MobaXterm.ini`, `*.mxt3`, `*.mxtpro` and `MobaXterm backup.zip` from `%USERPROFILE%\scoop\persist\MobaXterm` into the app folder in `pre_install` and back in `pre_uninstall`, the same way as `extras/mobaxterm`. The folders `home` (the Unix home: `.ssh`, `.bashrc`, …) and `slash` (`/etc`, `/bin`, installed plugins) are persisted directly; a new `MobaXterm.ini` points MobaXterm at them instead of `%APPDATA%`.

On the first install, when the persist folder is still empty and the install is not global, the `MobaXterm.ini` of a copy installed with upstream's installer (`%APPDATA%\MobaXterm\MobaXterm.ini`) is copied in; the original stays. Its Unix home is not copied: copy `%APPDATA%\MobaXterm\home` to `%USERPROFILE%\scoop\persist\MobaXterm\home` yourself if you need it:

```cmd
ROBOCOPY "%APPDATA%\MobaXterm\home" "%USERPROFILE%\scoop\persist\MobaXterm\home" /E
```

```powershell
Copy-Item "$env:APPDATA\MobaXterm\home\*" "$env:USERPROFILE\scoop\persist\MobaXterm\home" -Recurse
```

The installed copy and this one can live side by side, each with its own settings; there is no conflict check for it. `scoop uninstall -p MobaXterm` deletes the persisted settings, sessions and passwords.

## Running copies

Install, update and uninstall stop while MobaXterm (any copy, wherever it runs from) or its X server `XWin_MobaX` is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)): MobaXterm writes `MobaXterm.ini` on exit, after the update has already copied it out, and would lose changes. `extras/mobaxterm` kills the X server instead. A stopped install leaves the download and the unpacked files behind; `scoop uninstall MobaXterm` or installing again cleans them up.

## License

The Home Edition is freeware under Mobatek's EULA ([copy](../../licenses/MobaXterm.txt)): it may only be downloaded from MobaXterm's website, and in a company the person who uses it must download and install it himself; deploying it or sharing one install between several users needs the Professional Edition. So the manifest downloads only from `download.mobatek.net` and has no mirrors, and it should not be installed globally (`-g`) for several users. Updates come through `scoop update MobaXterm`; ignore MobaXterm's own update prompt.

## Updates

`checkver` reads the Home Edition download page; the URL contains a build ID next to the version (`2672026112783353/MobaXterm_Portable_v26.7.zip`), which autoupdate takes from the same match. Upstream publishes no hashes, so Excavator computes them. [VirusTotal](https://www.virustotal.com/gui/file/cbce2c663fc30fe3df9b5de3a40cd731f7c8c22c05a918f74f2a6347812faffe) for 26.7: 0 of 67 engines; two crowdsourced Sigma rules (a new executable seen by Sysmon, and the Internet Settings ZoneMap written) match ordinary behaviour of a portable network tool. Same package as Scoop Extras (`extras/mobaxterm`), see [Compared with other buckets](../compared.md).

[All packages](../../README.md#packages)
