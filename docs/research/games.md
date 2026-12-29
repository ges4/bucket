# Other games

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Other games

- [ ] [Urban-Terror](../packages/urban-terror.md) 4.3.4 — check VirusTotal and test unattended install, shortcut launch, update, uninstall and reinstall on Windows. Verify profile retention and the games/urbanterror conflict.
- [ ] [UrTUpdater](../packages/urtupdater.md) 4.0.3 — check VirusTotal and test unattended install, shortcut launch, update, uninstall and reinstall on Windows. Verify detection of the existing q3ut4 folder, updater restoration after game updates and preservation of the game after updater removal.
- [ ] **The-Powder-Toy** and **OpenTTD**: both are open source with standalone builds ([powdertoy.co.uk](https://powdertoy.co.uk/), GPL-3.0; [openttd.org](https://www.openttd.org/), GPL-2.0): standalone packages, or Steam-launcher packages like [`PlanetSide-2`](../packages/planetside-2.md)?
- [ ] **RPG Maker**: Proprietary and paid (Gotcha Gotcha Games / Kadokawa). To check: whether the official free trial of RPG Maker MZ (rpgmakerweb.com) can be packaged, the old free RTP packages (RPG Maker 2000/2003/XP/VX/VX Ace RTP, needed to play games made with them: likely the best fit), and the Steam versions as launcher packages.
- [ ] **INCorporated TechDemo (2005-10-04)**: Galahan Games' free tech demo. To check: an official or archived download, licence, whether it still runs.
- [ ] **Chaser**: *Chaser World Studio 2000* is the level editor that comes with Chaser on Steam (in its `steamapps\common\Chaser` folder). To check: Chaser's Steam app id; then a Steam-launcher package for the game, with the editor's shortcut.
- [ ] **Sinking-Simulator**: 2D soft-body physics sandbox about sinking and breaking ships (Wicpar, publisher Pac0master; Steam app 1164850, on Steam since 23 Oct 2019, free there until July 2022, now $0.99, plus Support Pack 1 DLC; Windows, macOS, Linux; English only; Steam Workshop; last Steam build July 2024; needs OpenGL 3.2, 64-bit Windows 7+). Outside Steam it was on Game Jolt and IndieDB/ModDB, where the developers posted free Windows builds they say match Steam (*Sinking Simulator 4.2*, Graphics & GUI update; *Alpha 4.1*; moddb.com/games/sinking-simulator/downloads). Checked 7 Dec 2026: no PCGamingWiki page; ModDB refused the request from here. To check: whether 4.2 is still the newest free build or Steam moved on, the license for downloading it (the paid Steam version next to a free official build), a direct URL (ModDB serves files through a mirror page; Game Jolt needs its API), where saves and ships are kept, Workshop ships outside Steam, the older first game (Greenlight era).

- [ ] **Vintage Story** (Anego Studios, proprietary; the game is sold, 20 EUR, but the files are public). Facts checked on 8 Dec 2026: `https://api.vintagestory.at/stable.json` (and `stable-unstable.json` with pre-releases) lists every build with file name, size, **MD5** and two URLs, `cdn.vintagestory.at/gamefiles/stable/<file>` and `account.vintagestory.at/files/stable/<file>`; both answer without signing in (checked with ranged requests). Stable is 1.22.7. Linux builds, and the Linux ARM64 server files, are in [NOT-PLANNED.md](../../NOT-PLANNED.md).
  - [ ] **`Vintage-Story-Server`**: the dedicated server, `vs_server_win-x64_<ver>.zip` (61 MB). `checkver` and `autoupdate` from `stable.json` (the `windowsserver` entry), the CDN and account URLs as two sources for aria2 (`mirrors.psd1`), our own SHA-256 (or the MD5 from the API: Scoop accepts `md5:`). To check: what the zip needs (.NET 10 runtime bundled or `depends` on `gesu/DotNet-Desktop-10`?), the world and config folder (`--dataPath` into `persist` instead of `%APPDATA%\VintagestoryData`), a micro-launcher with the usual arguments, whether running a server needs a bought account (the site does not say), firewall port 42420.
  - [ ] **`Vintage-Story-Classic`**: [VS Classic](https://info.vintagestory.at/classic) 1.0.2, one of the first releases (mostly a creative sandbox with a rudimentary survival mode, single-player, Windows only), **freeware since October 2019**, so it needs no account. `https://cdn.vintagestory.at/gamefiles/classic/vs_classic_installer_v1.0.2.exe` (35.3 MB, Inno Setup 5.5.7, SHA-256 `3c2f6b9c09d26c4cc9ede7b5a0ecfab5c0552410698aab7bb4c346d4cad1a7f4`, downloaded on 8 Dec 2026). Frozen: no `checkver`. To check: unpacking with innounp (`"innosetup": true`), the runtime it needs (old .NET Framework 4.x and OpenAL? `depends` on `gesu/NetFx-4`/`gesu/OpenAL`), where it keeps saves and settings (next to the exe for `persist`, or `%APPDATA%`), and whether it can sit next to `Vintage-Story` (different data folder?).
  - [ ] **`Vintage-Story`**: the client, `vs_install_win-x64_<ver>.exe` (570 MB, Inno Setup?), whose launcher signs in to the bought account. To check: unpacking with innounp, where it keeps data (`%APPDATA%\VintagestoryData`) and mods, its own updater (`vs_update_win-x64_<ver>.exe`), and a note that the package installs freely but playing needs a bought account.
  - [ ] **Release channels** (checked on 8 Dec 2026): Anego has three, `stable` (`stable.json`, `gamefiles/stable/`), `unstable` with release candidates (`unstable.json`, `gamefiles/unstable/`, e.g. `1.22.0-rc.10`) and `pre` with pre-releases (`gamefiles/pre/`, e.g. `1.23.0-pre.3` of 4 Dec 2026, Windows client installer and server zip included). By the bucket's rule: `Vintage-Story-rc` and `Vintage-Story-Server-rc` (checkver from `unstable.json`), `Vintage-Story-pre` and `Vintage-Story-Server-pre`. The pre-releases are **not in the API** (`pre.json` is empty, `stable-unstable.json` lacks them): their only list is the page of each major line, [info.vintagestory.at/v1dot23](https://info.vintagestory.at/v1dot23), whose address changes with every line, so a `-pre` `checkver` is fragile (scrape the newest `v1dot<NN>` page? ask Anego to list pre-releases in the API?). Each channel conflicts with the others of the same kind (one client, one server), and they share `%APPDATA%\VintagestoryData`, which a pre-release may make unreadable for older versions (Anego warns not to use it with valuable saves): a separate data path per channel?

- [ ] **BYOND update resilience and formats**: [mirror evidence and remaining validation](#byond-mirror-and-format-research).

- [ ] **`BYOND-517`**: when BYOND 517 becomes the stable line (`version.txt` then starts with `517.`), add it like [`BYOND-516`](../packages/byond-516.md) (track the stable line of `version.txt`), disable `checkver` and `autoupdate` on `BYOND-516`, move the alias [`BYOND`](../../bucket/BYOND.json) to it with a [CHANGELOG](../../CHANGELOG.md) entry, and check whether its runtimes changed. While 517 is in beta, `BYOND-Beta` already follows it.

- [ ] **`SS14-Launcher`**: the [Space Station 14 launcher](https://github.com/space-wizards/SS14.Launcher), which players need to join an [`OpenDream-Server`](../packages/opendream-server.md) (it downloads the client from the server). To check: release assets for Windows (zip or installer), its self-updater, where it keeps accounts and downloaded engines, `ss14://` links.
- [ ] **`OpenDream-Server-Tools`**: upstream's `OpenDreamServer_TOOLS_win-x64.tar.gz` (Robust's developer tools build), as a variant of `OpenDream-Server` that does not install next to it. Decide whether anyone needs it outside OpenDream's own development.

## BYOND mirror and format research

Research completed 2026-12-23 UTC (2026-12-24 in the local test environment). Seven builds, five formats and four hosts were checked (140 HTTPS requests, 88 successful downloads, 52 HTTP 404 responses). SHA-256 was independently recomputed from one copy of each of the 35 distinct files; all ZIP members passed CRC checks. All successful mirror downloads in the local report matched the official SHA-256 for the same filename. No executable was run.

| Host | 512–514 | 515.1647 / 516.1688 | 516.1689 / 516.1694 |
| --- | --- | --- | --- |
| [Official](https://www.byond.com/download/build/) | All five | All five | All five |
| [Secure](https://secure.byond.com/download/build/) | All five | All five | All five |
| [DM-Lang](https://byond-builds.dm-lang.org/) | 404 | Portable, installer, Linux | Portable, installer, Linux |
| [Tau Ceti Station](https://cdn.taucetistation.org/byond/) | 404 | Setup ZIP, BYONDexe, Linux | 404 |

- `_byond.zip`: full portable Windows package; preserve the existing Scoop distribution.
- `_byond.exe`: Windows installer. NSIS and unsigned according to the Windows inspection of 515.1647, 516.1688 and 516.1694.
- `_byond_setup.zip`: exactly one `byond_setup.exe`, with SHA-256 matching the separate installer in all seven tested builds. It is not a direct mirror of the portable ZIP.
- `_byondexe.zip`: separate game packaging tool with its own executable, templates and bundled runtime. Its README requires a game-specific key issued by BYOND staff; NSIS is optional for building an installer. Not a substitute for the regular BYOND package.
- `_byond_linux.zip`: Linux distribution, outside the Windows package scope.

The official, secure and DM-Lang version files all reported 516.1694 on the test date. An unofficial host is not authoritative for a new build: use only the known manifest hash to validate third-party copies. Matching hashes show byte identity, not software safety or host independence. Tau Ceti is not a portable mirror for any tested build.

### Major-version archive inventory and update policy

The saved [official build index](https://www.byond.com/download/build/) from 2026-12-23 UTC (2026-12-24 in the local test environment) lists 119 numbered major-version directories: **354, 355 and every integer from 400 through 516 inclusive**. It also lists `LATEST/`, which is not an additional major version.

| Major versions | Count | Bucket status |
| --- | ---: | --- |
| 354, 355 | 2 | Historical archive candidates; no manifest |
| 400–511 (inclusive) | 112 | Historical archive candidates; no manifest |
| 512–515 | 4 | Existing fixed-version packages: 512.1488, 513.1542, 514.1589, 515.1647 |
| 516 | 1 | Current stable major, with separate stable and beta tracking |

The separately saved [515 index](https://www.byond.com/download/build/515/), [516 index](https://www.byond.com/download/build/516/) and [LATEST index](https://www.byond.com/download/build/LATEST/) contain the following portable Windows ZIP filenames:

| Directory | Distinct listed builds | First–last listed ZIP |
| --- | ---: | --- |
| 515 | 56 | 515.1590–515.1647 |
| 516 | 47 | 516.1648–516.1694 |
| LATEST | 47 | 516.1648–516.1694 |

Directory entries are discovery evidence, not proof that each advertised file can be downloaded or installed. No build inventory or hash validation was performed for 354, 355 or 400–511; no new manifests are planned solely on the basis of these listings. The archive is freeware under the [BYOND terms](https://www.byond.com/TOS); verify the corresponding historical terms, portable package structure, runtime requirements, hashes and Windows compatibility before packaging any older line.

[Excavator run 51451771549](https://github.com/ges4/bucket/actions/runs/51451771549) encountered HTTP 403 from both official hosts' 512–515 directory listings. Saved browser pages also show Cloudflare restrictions, while local file downloads succeeded. Keep `checkver` and `autoupdate` only for `BYOND-516` (newest stable major) and `BYOND-Beta` (newest beta, or stable when no beta exists). Keep 512–515 installable at their pinned versions and hashes, with no automatic version checks or updates. Retire the previous stable major's automatic checks when the next stable major is added; do not remove its package.

### Verified SHA-256 inventory

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| 512.1488_byond.zip | 10872736 | `06271a9f6ee81f7957138fac0b0e7fa29901318e641143c0b628ac15ec75ff36` |
| 512.1488_byond_setup.zip | 8984556 | `a4cc21857e2958b15ce8c1656a040776ce7bc3f960068b0b1fb6a22458c4b6e7` |
| 512.1488_byondexe.zip | 8657911 | `c461b3c18d6ab71ba43acd26cb522be7d9a642979a1d21b74f978fc0b9beba48` |
| 512.1488_byond_linux.zip | 3824864 | `2412b4f08f9cd6fe2e4936a42b9fe3ac81b7ae0060168231ea5478a7d04b8dc7` |
| 512.1488_byond.exe | 9015337 | `3ecfdfea5c360aec6eb9ea15f68b97b37f6f0e59924cea916b8eb0be0171426f` |
| 513.1542_byond.zip | 11165291 | `7f620ba792203862ccaaff9299c0996158b69301030da88fc06216e215896b15` |
| 513.1542_byond_setup.zip | 9199320 | `e6850e314e11678d9876f536f02f3f0318160acc8d0866f75583570b63d1438c` |
| 513.1542_byondexe.zip | 8811680 | `bb615f8e17282e97618761216043a13175d30bbbd8da9465915c6335c1a2ab9e` |
| 513.1542_byond_linux.zip | 3948325 | `e1c7d62c41462b5158e85ca2cb0daf12aff26de0446bd885398938c02e3636f7` |
| 513.1542_byond.exe | 9230072 | `cd6ffafbd8c74909ddf901aaeb75e8d30b0f0cf13d8c7eaec8960c03d0ae0058` |
| 514.1589_byond.zip | 11291319 | `3a6764c63e3ea0d4c5386ed0873fe999aa99a3fbbbec29dd18835391337a9864` |
| 514.1589_byond_setup.zip | 9296136 | `26dc5aaa707ebf91b6a8d896cdda4c644de8f7e5b5c841f7a89217ba2ca0c9c0` |
| 514.1589_byondexe.zip | 8979569 | `df97a98a57136f22499ac2b5d30044148fdac6c4fb2ca0661bdbb06a30b9d6f3` |
| 514.1589_byond_linux.zip | 4116684 | `dc76917558547458dd68117b4b9fa8aad2c10acbfab3467180516c13009bb90c` |
| 514.1589_byond.exe | 9326869 | `0c05d274ed4db7f1b110f0a7ac2cb79e813298b4542ccbef60747aae133ea1d0` |
| 515.1647_byond.zip | 9013320 | `e1406abe7f4f8a790999f58837f6505d154f8acb5f954c32086625d24b90ffcc` |
| 515.1647_byond_setup.zip | 7578725 | `f21f6483a41031f46b9e661cb078d2020e50cb7c938b7825f1d1803e6d698f39` |
| 515.1647_byondexe.zip | 6637770 | `4126266f1ebf352a96c743232fd354515d729e80c787ecfd64f0e0dc36574a8f` |
| 515.1647_byond_linux.zip | 4692212 | `547c696959c488b8d29196a48b864a9d02616e58fce422892b12a473a1aa6d8d` |
| 515.1647_byond.exe | 7609720 | `0c259e6bcf5a398a3b0b2f4a733aee0f71478fe15d13efd6c1e3e9b3b48b0b05` |
| 516.1688_byond.zip | 8602470 | `9079f29b0747719233715dfeff223641e6fb69bd16b8ba9676d5cd42cfcd0148` |
| 516.1688_byond_setup.zip | 7233944 | `c24bbc15f3860c3c24fe9cfef3d24e7efed30706e8a85deb94b8f7478f853b23` |
| 516.1688_byondexe.zip | 7405160 | `e17d20e1678e15bf8a5c6862537e21df90b0bbf83f5b887970a589216501022e` |
| 516.1688_byond_linux.zip | 4887281 | `16278f318cdeb4b77c57868dd7135032fde717ea6226269d22b2a1a50968e7f9` |
| 516.1688_byond.exe | 7264990 | `d1c8d916d684d5163f88b6ceb6312d1cba2128ea64d0b94c1d4e6db35ea46e21` |
| 516.1689_byond.zip | 8621952 | `71f2c5126acca0740832e72d739282696583095969953bfb840fcc476149ccce` |
| 516.1689_byond_setup.zip | 7252640 | `fcee3a04aa4b6abfd059b0ad46a01beb5c03772e716a91d7dc35778b151b7d28` |
| 516.1689_byondexe.zip | 7424265 | `3bf73add70dfbb8b63f010e881faafb8aca5eed6b05757da6ccc3c60fcfd6291` |
| 516.1689_byond_linux.zip | 4888053 | `9f81b251d075ca904f6e83c1ab47f012c3379667dd2e57368a4a52c6ec807e50` |
| 516.1689_byond.exe | 7283686 | `c7e1393e4e3faa661c95678b1c7ec28a76a1c1a10e282ff8b83ba56e21a9319f` |
| 516.1694_byond.zip | 8622997 | `05e7a52ff5c6d7591b654e3e650b7fac6557d868c3faac374f5fbbbcc8ca6a69` |
| 516.1694_byond_setup.zip | 7254676 | `d0e5fe900614a8878f2e31df46476d4904ec9eaadab4276c9da175502c6c0bbe` |
| 516.1694_byondexe.zip | 7424469 | `03a424ad76e0a26bd01c86fc577e453897a5862b8798038571f2cc29e81064ed` |
| 516.1694_byond_linux.zip | 4888084 | `e2bf06aaa040decfa74fa777611cda94557c5b357ecbe37fb90a00c1ff19bf67` |
| 516.1694_byond.exe | 7285709 | `b58c6fd032db5004834fb9a2d86b681abea41fd7ad856703a716c913c91b3dc5` |

The Scoop schema requires a literal URI host in `autoupdate.url`. The BYOND checkver therefore selects an allowlisted official host and sets the concrete template on the in-memory manifest before Scoop hashes the download; committed templates remain schema-valid. The default template uses `www.byond.com`.

[Forced Excavator run 51457024592](https://github.com/ges4/bucket/actions/runs/51457024592) confirmed that legacy checkver failures no longer occur, but both official payload hosts returned HTTP 403 for the current 516.1694 build. The current-version forced-rehash fallback downloads the full portable ZIP from DM-Lang, verifies it against the pinned manifest SHA-256, and writes the verified bytes to Scoop's cache entry for the official URL. Scoop hashes that same cached file; neither the canonical URL nor the expected hash is replaced by mirror metadata. An unknown version, unavailable official metadata, an advertised newer official build, or a hash mismatch cannot trigger this fallback. The mirror is used only after both official payload probes fail.

### Remaining validation

- [ ] Confirm the shared stable and beta BYOND checkver, official-host fallback, and hash-verified current-version mirror cache in the next applicable forced Excavator run; validate a new build without accepting a stale index or an unverified third-party release. Legacy checkver was skipped successfully in run 51457024592.
- [ ] Verify ordinary Scoop install, update and uninstall on Windows; no lifecycle test has been performed for these files.
- [ ] Decide whether a separate BYONDexe package is useful given the game-specific key requirement. Do not treat Setup ZIP as a portable mirror.
