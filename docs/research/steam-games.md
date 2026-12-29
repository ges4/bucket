# Steam game packaging

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Games

### Steam games

- [ ] [AQtion-Steam](../packages/aqtion-steam.md) — Test the launcher with a fresh and existing Steam library on Windows. Confirm data locations and removal behavior.
- [ ] **Midnight Guns** — recheck [Steam app 1877600](https://store.steampowered.com/app/1877600/) and [TastySpleen Studios](https://www.patreon.com/u42455770/about) for public Windows access. On 29 Dec 2026 Steam listed the game as coming soon. The 0.5.7 news post does not establish a public download. No public Windows archive or redistribution licence was verified. Confirm release terms, Steam launch URI, data paths and updates before packaging. For a standalone build, verify the publisher URL, architecture, digest and VirusTotal report.
- [ ] **Redesign Steam/standalone game packaging** (subtask of [external distribution and package managers](external-package-managers.md#remaining-tasks)): review all game manifests that select between Steam and standalone distributions, starting with [`King-Arthurs-Gold`](../packages/king-arthurs-gold.md), and compare the already separate [`PlanetSide-2`](../packages/planetside-2.md) and [`PlanetSide-2-LaunchPad`](../packages/planetside-2-launchpad.md) packages. Follow the [full unattended installation and package variant rules](../conventions.md#full-unattended-installation). Propose explicit `-Steam` and `-Standalone` variants (and a plain-name policy) rather than `GESU_KAG_SOURCE`, interactive prompts, auto-selection of a distribution, or persisted source switches. Investigate supported Steam client and SteamCMD mechanisms, dependency resolution, library selection, account/entitlement requirements, installation completion and failure detection, update ownership, safe uninstall and shared saves/settings. A Steam URI that merely opens an install dialog or queues a download is not proof of a completed unattended installation. Keep pre-existing installations and user data safe; do not bypass authentication, licence requirements or necessary consent. Where Steam cannot support a fully unattended lifecycle, document the limitation and consider an explicitly named launcher-only package rather than claiming that the game is installed. Propose migration of existing package names, source.txt and persist data, compatibility and conflict handling, then obtain approval before modifying manifests or retiring legacy selectors. Verify install/update/uninstall on supported Windows without custom user variables or interactive input wherever legitimately possible; update package docs, README, CHANGELOG and environment variable reference together with the approved migration.

- [ ] **Counter-Strike-Source validation**: verify Steam install, launch and uninstall on Windows with a licensed account; obtain original icon, check VirusTotal and submit UniGetUI icon PR.

Steam-launcher packages like [`PlanetSide-2`](../packages/planetside-2.md) and [`Spacewar`](../packages/spacewar.md): Steam installs and updates the game, the package gives a Scoop Apps shortcut. For each: SteamDB and PCGamingWiki (launch options, where settings and saves live), whether it is free, and whether a package is worth it. Where a game is also sold elsewhere, the entry says so (checked on 6 Dec 2026 in GOG's catalog and on itch.io): a GOG copy could become a package built from the installer the user downloads from their GOG account (GOG offline installers need a sign-in), like `STM32CubeIDE`; a free itch.io build could be downloaded directly.

- [ ] **Alien Swarm**: [Steam app 630](https://steamdb.info/app/630/).
- [ ] **Alien Swarm: Reactive Drop**: [Steam app 563560](https://steamdb.info/app/563560/).
- [ ] **Braid, Anniversary Edition**: [Steam app 499180](https://steamdb.info/app/499180/).
- [ ] **DARK SOULS: REMASTERED**: [Steam app 570940](https://steamdb.info/app/570940/).
- [ ] **Darwinia**: [Steam app 1500](https://steamdb.info/app/1500/); also GOG: *Darwinia - 10000th Anniversary Edition*.
- [ ] **Deep Rock Galactic**: [Steam app 548430](https://steamdb.info/app/548430/).
- [ ] **DOOM 3**: [Steam app 9050](https://steamdb.info/app/9050/); also GOG: *DOOM 3*; open-source engine [dhewm3](https://github.com/dhewm/dhewm3) (needs the game's data).
- [ ] **F.E.A.R.**: [Steam app 21090](https://steamdb.info/app/21090/).
- [ ] **F.E.A.R. 2: Project Origin**: [Steam app 16450](https://steamdb.info/app/16450/).
- [ ] **Grand Theft Auto: Vice City**: [Steam app 12110](https://steamdb.info/app/12110/).
- [ ] **Hidden & Dangerous 2: Courage Under Fire**: [Steam app 703320](https://steamdb.info/app/703320/); also GOG.
- [ ] **Higurashi When They Cry Hou - Ch.1 Onikakushi**: [Steam app 310360](https://steamdb.info/app/310360/); also GOG; DRM-free from the publisher MangaGamer (not checked).
- [ ] **INFRA**: [Steam app 251110](https://steamdb.info/app/251110/).
- [ ] **Painkiller: Black Edition**: [Steam app 39530](https://steamdb.info/app/39530/); also GOG: *Painkiller Black Edition*.
- [ ] **Penumbra: Overture**: [Steam app 22180](https://steamdb.info/app/22180/); also GOG: *The Penumbra Collection*; Frictional published the HPL1 engine's source (needs the game's data).
- [ ] **Super Meat Boy**: [Steam app 40800](https://steamdb.info/app/40800/).
- [ ] **Team Fortress 2**: [Steam app 440](https://steamdb.info/app/440/).
- [ ] **Terraria**: [Steam app 105600](https://steamdb.info/app/105600/); also GOG.
- [ ] **Thief: The Dark Project Remastered**: [Steam app 4200960](https://steamdb.info/app/4200960/); also GOG.
- [ ] **tModLoader**: [Steam app 1281930](https://steamdb.info/app/1281930/); also standalone builds on GitHub ([tModLoader/tModLoader](https://github.com/tModLoader/tModLoader)); needs Terraria.
- [ ] **Touhou Koumakyou: New Classic - The Embodiment of Scarlet Devil**: [Steam app 4659620](https://steamdb.info/app/4659620/).
- [ ] **ULTRAKILL**: [Steam app 1229490](https://steamdb.info/app/1229490/); also GOG; the free *ULTRAKILL Prelude* on itch.io (hakita).
- [ ] **World of Goo**: [Steam app 22000](https://steamdb.info/app/22000/).
- [ ] **Touhou Kanjuden ~ Legacy of Lunatic Kingdom**: [Steam app 937580](https://steamdb.info/app/937580/).
