# BYOND-516

| | |
|---|---|
| Manifest | [`bucket/BYOND-516.json`](../../bucket/BYOND-516.json) |
| Upstream | [byond.com](https://www.byond.com/download/) (BYOND Software, freeware, [terms](https://www.byond.com/TOS)) |
| Install | `scoop install gesu/BYOND-516` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=BYOND-516` |

BYOND 516, the current stable line (516.1694): the platform behind Space Station 13 and other BYOND games. One zip has the pager (`byond.exe`), the client Dream Seeker, the server Dream Daemon and the editor and compiler Dream Maker. [`BYOND`](byond.md) is an alias of this package, so `scoop install gesu/BYOND` gives the same.

Upstream: *Runs on Windows 10/11*. `checkver` reads the stable first line of `version.txt` while 516 remains stable, falling back to the official Secure host; after the stable channel advances, it reads the fixed 516 build directory. BYOND publishes no hash, so Excavator hashes the selected official download. When BYOND 517 becomes the stable line, it gets its own `BYOND-517` package, automatic version checks and updates are disabled on `BYOND-516`, and the alias moves to the new stable package (a breaking change, in the CHANGELOG).

## One BYOND at a time

BYOND keeps one user folder per Windows account (login keys, pager and Dream Seeker settings, savefiles of games played offline, the resource cache), named by the value `userpath` under `HKCU\Software\Dantom\BYOND`, or `Documents\BYOND` when it is not set. Every BYOND version reads the same value and answers the same `byond://` links, so the BYOND packages ([`BYOND-512`](byond-512.md) to [`BYOND-516`](byond-516.md), [`BYOND-Beta`](byond-beta.md)) install one at a time: a fresh install stops while another of them is installed. Switching is `scoop uninstall <old>` and `scoop install <new>`; the user folder comes along (below).

[`scripts/byond/Byond.ps1`](../../scripts/byond/Byond.ps1) holds the steps all of them share.

## User folder

Per-user installs keep the user folder in `persist`:

```cmd
%USERPROFILE%\scoop\persist\BYOND-516\data
```

`post_install` points `userpath` there and remembers a previous value in `previous-userpath.txt` next to `data`; `scoop uninstall` puts that value back (or removes `userpath`, so BYOND falls back to `Documents\BYOND`), but only while `userpath` still points to this package. The data stays in `persist` until `scoop uninstall -p BYOND-516`.

On a fresh install with an empty `data`, the existing user folder is copied in: the folder `userpath` names, else the newest `data` of another BYOND package, else `Documents\BYOND`. The `cache` subfolder is left out (downloaded game resources, often gigabytes; BYOND downloads them again), and nothing is moved or deleted: remove the old folder yourself once the new one works. Preferences > Advanced > *User directory* in BYOND changes `userpath` too; the package does not fight that, but `scoop uninstall` then leaves it alone.

Global installs (`-g`) do not touch `userpath`: it is per user, so each account keeps its own folder (`Documents\BYOND` by default) and the `persist` folder stays empty.

## Runtimes

- the **Visual C++ v14 runtime, x86** (`mfc140u.dll`, `vcruntime140.dll`): [`VCRedist-14`](vcredist-14.md). Upstream's installer downloads `vc_redist.x86.exe` when it is missing.
- the **DirectX 9 extras** (`d3dx9_43.dll`, x86), for the map view: [`DirectX-June2010`](directx-june2010.md). The zip carries a cut-down DirectX setup in `directx\` (only the D3DX 9 and D3DCompiler 43 cabs) that upstream's installer runs; this package does not run it.
- a **WebView2 runtime**, which BYOND 516 draws its windows and browser controls with: Microsoft's Evergreen runtime (part of Windows 11) or [`WebView2-Runtime`](webview2-runtime.md). BYOND is a 32-bit program; that package's notes say a 32-bit app on 64-bit Windows needs no x86 runtime, which BYOND is a good test of. The download page asks for *WebView2 (32-bit)*.

`pre_install` warns about each one it cannot find (by the runtime's registry key or the DLL in `SysWOW64`), and the manifest lists them under `suggest`; they are global packages, so install them from an elevated shell:

```powershell
scoop install -g gesu/VCRedist-14 gesu/DirectX-June2010 gesu/WebView2-Runtime
```

## Commands and shortcuts

*Scoop Apps* gets **BYOND** (the pager: log in, find games, hub), **Dream Seeker** (the client, opens `.dmb` files), **Dream Daemon** (the server) and **Dream Maker** (the editor and compiler), like upstream's Start menu folder plus Dream Seeker.

On the `PATH`: `dm` (the command-line compiler: `dm mygame.dme`), `byond-dd` (`dd.exe`, Dream Daemon without a window: `byond-dd mygame.dmb 5000 -trusted`; renamed because `dd` is the disk copy tool of coreutils and busybox), and `byond`, `dreamseeker`, `dreamdaemon`, `dreammaker` for scripts. Build tools that look BYOND up through the `installpath` value of upstream's installer will not find it; give them the folder `%USERPROFILE%\scoop\apps\BYOND-516\current` (its `bin\dm.exe`). In VS Code's DreamMaker Language Client (see [`SpacemanDMM`](spacemandmm.md)) that is the `dreammaker.byondPath` setting.

The package also sets the user environment variable `BYOND_SYSTEM` to `%USERPROFILE%\scoop\apps\BYOND-516\current` (with `-g`: a machine variable under `%ProgramData%\scoop`), the variable BYOND itself uses on Linux and which [`auxtools`](auxtools.md) reads before the registry, so it finds this BYOND without `--byond`. `scoop uninstall` removes it.

## File associations and byond:// links

Upstream's installer makes `.dm`, `.dme`, `.dmf`, `.dmi`, `.dmm` and `.dms` open in Dream Maker, `.dmb` in Dream Seeker (with *Host* for Dream Daemon), `.byond` in the pager, and registers `byond://` links, which the website's *Play* buttons and the pager use. Here the same entries are a template, with ProgIDs of its own (`BYOND.Scoop.<ext>`), so a copy from upstream's installer keeps its `BYOND.<ext>_file` entries. Import it after install (see [File associations](../conventions.md#file-associations)):

```cmd
reg import "%USERPROFILE%\scoop\apps\BYOND-516\current\install-associations.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\BYOND-516\current\install-associations.reg"
```

Paths point to `current`, so they survive updates. `scoop uninstall` removes them again (when they were imported), including the `byond://` handler. A global install writes the templates for `HKEY_LOCAL_MACHINE` (import them from an elevated shell). Not copied from upstream's installer: the `.dmi` thumbnail handler (`{3F30C968-...}`, which no file in the zip registers), `PerceivedType` and `Content Type` values, the Netscape plugin entries (`MozillaPlugins`, `npbyond.dll`, `byondstub.dll`) and the `byond_5.0` user-agent token for Internet Explorer.

## Updates

If a forced rehash of the current build cannot download from either official host, checkver can use the DM-Lang portable ZIP only if official metadata confirms the current version and its full SHA-256 matches the existing manifest hash. The verified bytes are passed to Scoop through its download cache; the manifest's official URL is retained. New builds still require an official download.

The [BYOND mirror and format research](../research/games.md#byond-mirror-and-format-research) records verified alternate downloads. Use [`Use-Mirror.ps1`](../mirrors.md) to populate Scoop's cache with a hash-verified matching ZIP if the manifest download fails.

Update with `scoop update BYOND-516`. The pager's own *Pending Updates* runs `dreamdeploy.exe`, which writes into BYOND's program folder; with Scoop that is the version folder, which the next `scoop update` replaces. `scoop update` and `scoop uninstall` stop while BYOND runs (the pager often sits in the tray), see [Programs that are running](../conventions.md#programs-that-are-running-or-have-files-open).

## Copies installed without Scoop

A fresh install stops if BYOND from upstream's installer is installed (an uninstall entry named `BYOND`): both copies would answer `byond://` links. Uninstall it in Settings > Apps; its user folder stays and is copied in on the next install. With `$env:GESU_ALLOW_EXISTING = '1'` both copies stay side by side (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)); both then use the user folder this package sets, and Scoop does not take the other copy over.

## Other buckets

None of Scoop's official buckets has BYOND. [Absolucy/scoop-lucy](https://github.com/Absolucy/scoop-lucy) has `byond` and `byond-beta`, which this package started from (zip, `userpath` into persist): there `byond` is stuck on 515.1647 and `byond-beta` on 516.1656, since its `checkver` expects two lines in `version.txt` and BYOND now publishes one while there is no beta. It does not copy an existing user folder in, leaves `userpath` behind on uninstall, puts all of `bin` on the `PATH` (with `dd`), has no associations, and suggests `extras/vcredist`; [pull request #2](https://github.com/Absolucy/scoop-lucy/pull/2) adds a WebView2 suggestion. Scoop ignores the bucket in app names, so `lucy/byond` and the alias [`gesu/BYOND`](byond.md) are one app to Scoop: `scoop uninstall byond` first; its `persist\byond\data` can be copied into `persist\BYOND-516\data` by hand (or let `userpath`, which still points there, be picked up on install).

[All packages](../../README.md#packages)
