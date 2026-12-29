# Game launchers and tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Launchers and tools

- [ ] [ositools](../packages/ositools.md) — verify unattended install, update and removal on Windows for Steam and GOG, including a secondary library, locked files, conflicting DLLs and multiple installations. Check the [v5 ZIP report](https://www.virustotal.com/gui/file/4fc709ff3474e28349d0696f9524fa59c203531364ff14c42b205694e365223f).

- [ ] **Epic Games Launcher**: (proprietary) MSI, machine-wide, updates itself. To check: package that runs the MSI with `uninstaller`, or only a detection/shortcut package.
- [ ] **Legendary**: open-source CLI client for the Epic Games Store ([legendary-gl/legendary](https://github.com/legendary-gl/legendary), GPL-3.0), alternative to Epic Games Launcher. To check: Windows exe in releases, config folder `%USERPROFILE%\.config\legendary` for `persist`, whether the project is still maintained (Heroic ships its own build); Extras has `legendary`?
- [ ] **Heroic-Games-Launcher**: GUI for Epic, GOG and Amazon games ([Heroic-Games-Launcher/HeroicGamesLauncher](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher), GPL-3.0); bundles Legendary, gogdl, Nile and comet. To check: portable build in releases, settings folder for `persist`, its updater; Extras has `heroic-games-launcher`?
- [ ] **Rare**: PyQt GUI for Legendary ([RareDevs/Rare](https://github.com/RareDevs/Rare), GPL-3.0). To check: Windows build (installer or portable), whether it uses `gesu/Legendary` or bundles its own.
- [ ] **Nile**: CLI client for Amazon Games / Prime Gaming ([imLinguin/nile](https://github.com/imLinguin/nile), GPL-3.0), used by Heroic. To check: Windows binary in releases.
- [ ] **gogdl**: Heroic's CLI downloader for GOG ([Heroic-Games-Launcher/heroic-gogdl](https://github.com/Heroic-Games-Launcher/heroic-gogdl), GPL-3.0). To check: standalone Windows binary, whether it is usable outside Heroic.
- [ ] **lgogdownloader**: CLI downloader for GOG ([Sude-/lgogdownloader](https://github.com/Sude-/lgogdownloader), WTFPL). To check: Windows builds exist at all (mostly Linux).
- [ ] **comet**: GOG Galaxy emulation (achievements, overlay data) for Heroic ([imLinguin/comet](https://github.com/imLinguin/comet), GPL-3.0). To check: Windows binary, whether it makes sense outside Heroic.
- [ ] **Playnite**: library manager for all stores ([JosefNemec/Playnite](https://github.com/JosefNemec/Playnite), MIT), with plugins for Epic, Steam, GOG, EA and others. To check: portable zip, `persist` for library and extensions, its updater; Extras has `playnite`.
- [ ] **DepotDownloader**: CLI for downloading Steam depots and manifests, including old game versions ([SteamRE/DepotDownloader](https://github.com/SteamRE/DepotDownloader), GPL-2.0). To check: self-contained build vs one needing .NET (`gesu/DotNet-*`); Extras has `depotdownloader`?
- [ ] **steamctl**: Python CLI for Steam (depots, Workshop, Steam Guard codes) ([ValvePython/steamctl](https://github.com/ValvePython/steamctl), MIT). To check: pip-only (no exe)? then via Python, or skip.
- [ ] **EA-App**: EA's launcher (proprietary), successor of Origin (Origin is discontinued). To check: as Epic Games Launcher.
- [ ] **Maxima**: open-source EA launcher, CLI and GUI, alternative to EA App ([ArmchairDevelopers/Maxima](https://github.com/ArmchairDevelopers/Maxima), GPL-3.0). To check: whether it is still alive and has Windows builds.
- [ ] **Lutris**, **GameHub**, **Bottles**, **Junk Store**: Linux-only alternatives (Lutris, Bottles and GameHub run Windows stores through Wine; Junk Store is a Decky plugin for Steam Deck). Most likely `NOT-PLANNED.md` (no Windows builds); confirm and move them there.
- [ ] **Rockstar Games Launcher**: (proprietary) installer from rockstargames.com, updates itself. To check: as Epic Games Launcher.
- [ ] **Ubisoft Connect**: (proprietary) launcher, updates itself. To check: as Epic Games Launcher.
- [ ] **HoYoPlay**: HoYoverse's game launcher (proprietary), 1.18.0. To check: the official installer, whether it can live in Scoop (it installs games into its own folder and updates itself).
- [ ] **Creepify Launcher**: launcher by CREEPIFY, 0.96.12. To check: what it is (game launcher?), official site and download, license; VirusTotal first.
- [ ] **Steam-ROM-Manager**: [SteamGridDB/steam-rom-manager](https://github.com/SteamGridDB/steam-rom-manager) (GPL-3.0), 2.6.3; portable build in releases.
- [ ] **EasyAntiCheat_EOS**: Epic's anti-cheat service for games on Epic Online Services (proprietary). To check: where a standalone installer comes from (games normally ship and install it themselves), whether it can be installed and updated outside a game, global install (`-g`, it is a service).
- [ ] **`EVE-Console`**: portable build of [kernoeve/EveConsole](https://github.com/kernoeve/EveConsole) for EVE Online. Wanted despite security issues found while researching it: re-check them, and state them on the package page and in `notes`.
- [ ] **Elite-Dangerous-Launcher**: Frontier's standalone launcher for Elite Dangerous (Frontier Developments, proprietary; Steam app 359320). Official installer `https://hosting.zaonce.net/elite/Client-Installer.exe` (no version in the URL: checkver from its version resource), 1.7.7038.1 as of 7 Dec 2026, 174 MB, Inno Setup 5.5.7 (innounp), signed by Frontier Developments Plc. Installs to `%ProgramFiles(x86)%\Frontier\EDLaunch`. Contents: `EDLaunch.exe` (.NET Framework 4, WPF: `depends` NetFx-4) and its DLLs, plus bundled redistributables (VC++ 2005, 2010, 2012, 2015, 2019 and DirectX June 2010, three quarters of the size): skip them and `depends` on VCRedist-8, -10, -11, -14 and DirectX-June2010. `SteamIF.dll` and `EosIF.dll` are Frontier's .NET wrappers for Steam and Epic accounts (`EosSDK.dll` is the C# binding); they load `steam_api64.dll` (with `steam_appid.txt`) and `EOSSDK-Win64-Shipping.dll`, which the installer does not ship (the Steam and Epic copies of the game bring them), so the standalone launcher logs in with a Frontier account only. To check: the launcher downloads the game into `Products` next to itself (persist, tens of GB), its self-update vs `scoop update`, settings in `%LOCALAPPDATA%\Frontier_Developments`, conflict check for a standalone install, SteamDB and PCGamingWiki. Related: [rfvgyhn/min-ed-launcher](https://github.com/rfvgyhn/min-ed-launcher) (faster, headless launcher that sits next to `EDLaunch.exe`).
- [ ] **MyGames-GameCenter**: MY.GAMES Game Center (formerly My.com GameCenter), the launcher and store for MY.GAMES titles (Armored Warfare, Allods, Warface and others; proprietary, MY.GAMES B.V.). Research on 7 Dec 2026: official web loader `https://static.gc.my.games/MyGamesLoader.exe` (a stub that downloads the launcher itself, so no fixed version; not reachable from here yet); WinGet has `MyGames.GameCenter` 4.1763.67752, whose manifest should hold a direct installer URL and hash (to read). Installs per user to `%LOCALAPPDATA%\GameCenter` (uninstall string `GameCenter.exe` there). A 2021 copy (4.0.1646, the one Armored Warfare's Steam version, app 443110, ran through) shows the layout: `GameCenter.exe`, `MyComGames.exe`, `hg64.exe` signed by LLC Mail.Ru; an embedded CEF browser (`Chrome\<version>`), FFmpeg (`AV\<version>`), game downloads over BitTorrent into `Distrib`, settings in `GameCenter.ini` and `config*.xml`, logs and a browser cache next to the exe. To check: a full installer with a version (WinGet manifest), its type (Inno Setup?), whether it can run portable from Scoop's folder or insists on `%LOCALAPPDATA%\GameCenter`; persist for `GameCenter.ini`, `config*.xml`, `Distrib` and the games folder; its self-update vs `scoop update` (likely `autoupdate` only from the WinGet-listed URL); conflict check for an existing install; Steam games that launch through it (Armored Warfare: SteamDB and PCGamingWiki).


### Steam library cleanup

Research status (2026-12-24): release metadata checked through GitHub API for the three selected Windows packages. Binary downloads were unavailable (DNS resolution failure for github.com); archive layout, independent SHA256 verification and Windows lifecycle remain open.

| Candidate | Source | Release / distribution | Status |
| --- | --- | --- | --- |
| SteamCleaner (Codeusa) | [GitHub](https://github.com/Codeusa/SteamCleaner) | [2.4 portable EXE](https://github.com/Codeusa/SteamCleaner/releases/download/2.4/SteamCleaner.exe), 3,529,728 bytes | Historical GPL-3.0 candidate; archived upstream reported; verify licence and lifecycle; no API asset digest |
| Steam Library Manager | [GitHub](https://github.com/mertcreates/Steam-Library-Manager) | [1.7.2.0 ZIP](https://github.com/mertcreates/Steam-Library-Manager/releases/download/v1.7.2.0/Steam.Library.Manager.zip), 5,642,790 bytes | MIT candidate; release notes mention a missing deletion confirmation fix; no API asset digest |
| SteamCleaner (Solganis) | [GitHub](https://github.com/Solganis/SteamCleaner) | [2.0.0 Windows portable ZIP](https://github.com/Solganis/SteamCleaner/releases/download/v2.0.0/SteamCleaner-windows.zip), 31,034,264 bytes | MIT candidate; release instructs running steamcleaner.exe; API digest below |
| Steam Sweeper | itch.io | Windows utility | Discovery lead; exact publisher, licence and distribution require verification |
| Ghost Hunter Pro | MarchTheDev | GUI cleanup candidate | Discovery lead; verify repository identity, licence and releases |
| SteamClean | CLI | Manifest-based cleanup candidate | Discovery lead; verify repository identity, licence and Windows support |
| SteamCleanup | Linux / Steam Deck | Cleanup candidate | Discovery lead; verify platform and licence |
| Games Cleaner | GUI | Cleanup candidate | Discovery lead; verify repository identity, licence and releases |

Solganis 2.0.0 Windows ZIP API SHA256: `f51ae5102f04ba7264ef8466257bb2b1dce0cea346851e740c9da7a62c2e4f6e`. Upstream release reports [VirusTotal 0/66](https://www.virustotal.com/gui/file/f51ae5102f04ba7264ef8466257bb2b1dce0cea346851e740c9da7a62c2e4f6e/detection); not independently verified. Sigstore bundle and SBOM are published alongside the ZIP.

#### Packaging and safety gates

- [ ] Add Codeusa SteamCleaner 2.4 (proposed name `SteamCleaner-Codeusa`); confirm PE, hash, runtime and existing bucket coverage. Do not track archived releases automatically if archival is confirmed.
- [ ] Add Steam Library Manager 1.7.2.0 (proposed name `Steam-Library-Manager`); inspect archive, hash, runtime and settings, verify release tracking.
- [ ] Add Solganis SteamCleaner 2.0.0 (proposed name `SteamCleaner-Solganis`); inspect ZIP, verify digest, architecture, settings and release tracking.
- [ ] Verify remaining candidate identities, licences, maintenance and Windows distributions; compare existing Scoop manifests.
- [ ] Test scanning multiple Steam libraries using disposable fixtures: installed ACF-backed directories, orphan directories, empty directories, shared redistributables, incomplete downloads, junctions and local saves. No deletion during installation or updates; require explicit selection and confirmation in the application. Check recovery and recycle-bin behaviour separately.
- [ ] Complete package pages, README entries, SHA256SUMS, comparison rows where applicable, VirusTotal and unattended Windows install/update/uninstall validation.
