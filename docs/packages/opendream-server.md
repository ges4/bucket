# OpenDream-Server

| | |
|---|---|
| Manifest | [`bucket/OpenDream-Server.json`](../../bucket/OpenDream-Server.json) |
| Upstream | [OpenDreamProject/OpenDream](https://github.com/OpenDreamProject/OpenDream) (MIT) |
| Install | `scoop install gesu/OpenDream-Server` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=OpenDream-Server` |

[OpenDream](https://github.com/OpenDreamProject/OpenDream) is an open-source reimplementation of BYOND on the Robust engine (the one of Space Station 14): its compiler turns DM code into a JSON file that its server runs, and players connect with the [Space Station 14 launcher](https://spacestation14.com/about/nightlies/), which downloads the client from the server. Upstream calls it early-stage. **OpenDream and BYOND do not talk to each other**: BYOND's client cannot join an OpenDream server and the other way round.

This package is the server, `OpenDreamServer_win-x64.tar.gz` (Robust.Server with OpenDream's runtime and the client build it hands to players, `Content.Client.zip`). Upstream's `OpenDreamServer_TOOLS_win-x64.tar.gz`, built with Robust's developer tools, is not packaged.

```cmd
opendream-server C:\code\mygame\mygame.json
```

The shim `opendream-server` runs `Robust.Server.exe` with `--config-file` and `--data-dir` pointing into the app folder, so both stay in `persist` whatever folder the server is started from. The server listens on port 1212 (UDP for the game, TCP for the status server the launcher talks to). Players connect with the Space Station 14 launcher's *Direct Connect* to the server's address. *Scoop Apps* gets **OpenDream Server**, a micro-launcher that explains this and waits for a key (the server needs a game to run, so it does not start one). `scoop update` and `scoop uninstall` stop while the server runs.

Both parts are framework-dependent .NET 10 builds (`Microsoft.NETCore.App` 10.0). The runtime installs for the whole machine, so it is suggested, not a dependency; installing warns when no .NET 10 or newer runtime is found in `%ProgramFiles%\dotnet`:

```powershell
scoop install -g gesu/DotNet-Desktop-10
```

## Versions

OpenDream has no version numbers: every push to its main branch rebuilds the assets of one prerelease, tagged `latest`. The version here is the time that asset was uploaded (`YYYYMMDD.HHMM`, UTC), which `checkver` reads from GitHub's API; the download URL stays the same, so between an upstream build and the next Excavator run (every 4 hours) the file can briefly differ from the manifest's hash, and `scoop install` then reports a hash mismatch: try again after the update.

## Settings and data

```cmd
%USERPROFILE%\scoop\persist\OpenDream-Server
```

holds `server_config.toml` (upstream's example: port 1212, logging off, hub advertising off, local connections are admins) and `data`. Edit the TOML there; updates keep it.

No file associations: the server takes the compiled `.json` on the command line.

[All packages](../../README.md#packages)
