# OpenDream-Compiler

| | |
|---|---|
| Manifest | [`bucket/OpenDream-Compiler.json`](../../bucket/OpenDream-Compiler.json) |
| Upstream | [OpenDreamProject/OpenDream](https://github.com/OpenDreamProject/OpenDream) (MIT) |
| Install | `scoop install gesu/OpenDream-Compiler` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=OpenDream-Compiler` |

[OpenDream](https://github.com/OpenDreamProject/OpenDream) is an open-source reimplementation of BYOND on the Robust engine (the one of Space Station 14): its compiler turns DM code into a JSON file that its server runs, and players connect with the [Space Station 14 launcher](https://spacestation14.com/about/nightlies/), which downloads the client from the server. Upstream calls it early-stage. **OpenDream and BYOND do not talk to each other**: BYOND's client cannot join an OpenDream server and the other way round.

This package is the compiler, `DMCompiler_win-x64.tar.gz`: `DMCompiler mygame.dme` writes `mygame.json` next to the `.dme`, for [`OpenDream-Server`](opendream-server.md) ([options](https://github.com/OpenDreamProject/OpenDream/wiki/Compiler-Options)). It brings its own copy of OpenDream's DM standard library (`DMStandard`). `DMCompiler` is on the `PATH`; a fresh install stops while another Scoop app owns that command. *Scoop Apps* gets **OpenDream DMCompiler**, a micro-launcher that shows how to use it and waits for a key. [`OpenDream`](opendream.md) installs it together with the server.

Both parts are framework-dependent .NET 10 builds (`Microsoft.NETCore.App` 10.0). The runtime installs for the whole machine, so it is suggested, not a dependency; installing warns when no .NET 10 or newer runtime is found in `%ProgramFiles%\dotnet`:

```powershell
scoop install -g gesu/DotNet-Desktop-10
```

## Versions

OpenDream has no version numbers: every push to its main branch rebuilds the assets of one prerelease, tagged `latest`. The version here is the time that asset was uploaded (`YYYYMMDD.HHMM`, UTC), which `checkver` reads from GitHub's API; the download URL stays the same, so between an upstream build and the next Excavator run (every 4 hours) the file can briefly differ from the manifest's hash, and `scoop install` then reports a hash mismatch: try again after the update.

## Settings and data

None: the compiler writes its output next to the code it compiles. No file associations: `.dme` files are BYOND's, and opening one should not run a compiler.

[All packages](../../README.md#packages)
