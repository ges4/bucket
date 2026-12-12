# PascalABCNET

| | |
|---|---|
| Manifest | [`bucket/PascalABCNET.json`](../../bucket/PascalABCNET.json) |
| Upstream | [pascalabc.net](https://pascalabc.net) (PascalABC.NET Team, [pascalabcnet/pascalabcnet](https://github.com/pascalabcnet/pascalabcnet), LGPL-3.0 with [additional terms](https://github.com/pascalabcnet/pascalabcnet/blob/master/ReleaseGenerators/License_en.txt)) |
| Install | `scoop install gesu/PascalABCNET` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=PascalABCNET` |

PascalABC.NET, a Pascal dialect for .NET (classic Pascal and most of Delphi, plus its own extensions: lambdas, sequences, tuples, slices, `foreach`), widely used for teaching in Russian schools and universities. The package is the classic edition built on .NET Framework 4.x, which ships with Windows: the IDE `PascalABCNET.exe` (form designer, debugger, checked tasks, the Programming Taskbook PT4, Robot and Drawman), the command-line compilers `pabcnetc` and `pabcnetcclear` (on the PATH), the standard modules with their sources (`LibSource`), the help file and the samples. The SPython language that upstream ships in the same IDE is included too.

**Portable.** The download is upstream's NSIS setup; Scoop unpacks it, so the setup never runs and needs no admin rights. What the setup does and this package does not:

- `.pas`, `.pys` and `.pabcproj` files are not associated with PascalABC.NET by default. To open them with it (and get *Compile* in the menu of `.pas` and `.pys`, as the setup adds), import the `.reg` file that the install writes from [`scripts/pascalabcnet`](../../scripts/pascalabcnet), pointed at `current` so it survives updates:

  ```cmd
  reg import "%USERPROFILE%\scoop\apps\PascalABCNET\current\install-associations.reg"
  ```

  ```powershell
  reg import "$env:USERPROFILE\scoop\apps\PascalABCNET\current\install-associations.reg"
  ```

  It uses its own ProgIDs (`PascalABCNET.Scoop.*`) under `HKCU` (`HKLM` for `-g`), so a copy from upstream's installer keeps its own; whichever was set last opens the files. `scoop uninstall` imports `uninstall-associations.reg` and removes them. `.pl0` is left out: this build has no PL/0 parser.
- `PABCRtl.dll` and the other libraries in `Lib` (HelixToolkit, NUnit, InteractiveDataDisplay) are not put into the GAC. The compiler finds them in `Lib`; a compiled program that references them gets a copy next to its exe. This is the point to check on Windows (see below).
- Nothing is precompiled with ngen, so the IDE and the compiler start more slowly the first time.
- The Russian IntelliSense files for the .NET Framework that the setup writes into `%WINDIR%\Microsoft.NET` are dropped, as is the setup's copy of `gacutil`.
- No *Settings > Apps* entry.

**Your data.** Everything the IDE writes lives in its working folder, which upstream puts at the root of the system drive (`C:\PABCWork.NET`). This package points it, through the `pabcworknet.ini` that the IDE reads next to its exe, into persist: `%USERPROFILE%\scoop\persist\PascalABCNET\PABCWork.NET` (PowerShell: `$env:USERPROFILE\scoop\persist\PascalABCNET\PABCWork.NET`). It holds your programs, `Output` (compiled exes), `Samples`, the PT4 results and the IDE settings `PascalABCNET.ini`, so they survive updates; only `scoop uninstall -p` deletes them. The samples are copied in again on every install and update, overwriting upstream's files but not your own: save edited samples under another name. The form designer (from SharpDevelop) may keep a few settings in `%APPDATA%`, which persist does not cover.

**From a standalone install.** A copy from upstream's installer can stay: the install only warns about it. The two do not share the working folder; to bring your programs and settings over, close both IDEs and copy `C:\PABCWork.NET` into the persisted folder:

```cmd
ROBOCOPY C:\PABCWork.NET "%USERPROFILE%\scoop\persist\PascalABCNET\PABCWork.NET" /E
```

**Updates.** Upstream publishes every build at the same unversioned URL (`downloads/PascalABCNETSetup.exe`) and rebuilds it in place; [previous versions](https://pascalabc.net/previous-versions/) keep only one setup per major line (`4_0`). No page and no file in the repository states the published build number (`Release/pabcversion.txt` lags behind it), so `checkver` downloads the setup (about 30 MB) and reads the version of `PascalABCNET.exe` inside it. Excavator then re-hashes the file. In the hours between a new build and that run, `scoop install` stops with a hash mismatch.

`scoop update` and `scoop uninstall` stop while the IDE or a compiler is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)).

**Not packaged (yet).** Upstream also publishes a setup with a second target on .NET 10 (`PascalABCNETSetupNet10.exe`), console-only builds (`PABCNETC.zip` for .NET Framework, `PascalABCNET-Console-net10.zip`) and a [VS Code extension](https://pascalabc.net/vscode).

No other bucket has PascalABC.NET (Main and Extras have only [`freepascal`](https://github.com/ScoopInstaller/Main/blob/master/bucket/freepascal.json), a different compiler).

[All packages](../../README.md#packages)
