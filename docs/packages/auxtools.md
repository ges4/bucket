# auxtools

| | |
|---|---|
| Manifest | [`bucket/auxtools.json`](../../bucket/auxtools.json) |
| Upstream | [auxtools/auxtools](https://github.com/auxtools/auxtools) (GPL-3.0-only for the CLI and debug library; the Rust library is MIT) |
| Install | `scoop install gesu/auxtools` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=auxtools` |

auxtools is a debugger, instruction profiler, experimental hot reloader, static bug checker and command-line launcher for BYOND worlds. The package is its command-line part for Windows: `auxtools.exe` and `debug_server.dll` from the GitHub release, side by side as upstream's README asks (the launcher loads the DLL into BYOND). Both are 32-bit, like BYOND, and need nothing beyond Windows 10. Upstream publishes no checksums for them; Excavator hashes the downloads.

```cmd
auxtools launch WORLD.dmb
```

runs the world in console Dream Daemon (`dd.exe`, so BYOND 515 or newer) with `-trusted` and the debugger loaded; `--server dreamseeker` uses Dream Seeker. Compile with `#define DEBUG` for line breakpoints. *Scoop Apps* gets **auxtools**, a micro-launcher with these examples that waits for a key.

## Finding BYOND

auxtools looks for BYOND in `--byond PATH`, then the environment variable `BYOND_SYSTEM`, then `installpath` in the registry (`Software\Dantom\BYOND`, written by upstream's installer) and `Program Files\BYOND`. This bucket's BYOND packages ([`BYOND-516`](byond-516.md) and the others) set `BYOND_SYSTEM` to their `current` folder, so `auxtools launch` finds them with nothing else to do. Open a new console after installing BYOND for the variable to show up.

## VS Code

The *auxtools Debugger* extension (`sohpea.auxtools`) bundles its own `auxtools.exe` and `debug_server.dll` and puts them on the `PATH` of VS Code terminals; this package is for the command line and other editors. Its `byondPath` setting is the debug adapter's `--byond`.

## Settings and data

None next to the executables; no `persist`, and no file associations (it works on a compiled world given on the command line).

## Other buckets

None of Scoop's official buckets has it. Several third-party buckets have an unrelated *AuxTools* (versions 5.x); Scoop treats it as the same app name, so `scoop uninstall auxtools` first if one of those is installed.

[All packages](../../README.md#packages)
