# SpacemanDMM

| | |
|---|---|
| Manifest | [`bucket/SpacemanDMM.json`](../../bucket/SpacemanDMM.json) |
| Upstream | [SpaceManiac/SpacemanDMM](https://github.com/SpaceManiac/SpacemanDMM) (GPL-3.0-or-later) |
| Install | `scoop install gesu/SpacemanDMM` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=SpacemanDMM` |

A suite of tools for DreamMaker, BYOND's language, made for [/tg/station13](https://github.com/tgstation/tgstation) and used by most Space Station 13 codebases:

- `dreamchecker`: static analysis with type-safety and other checks DreamMaker does not make, plus return-type annotations; codebases run it in CI.
- `dmdoc`: a Doxygen-like documentation generator for `/**` and `///` comments ([tgstation's docs](https://codedocs.tgstation13.org/)).
- `dmm-tools`: renders `.dmm` maps into full-size PNGs (`dmm-tools minimap _maps\MyMap.dmm`).
- `dm-langserver`: a language server (completion, go to definition) for editors. The VS Code extension [DreamMaker Language Client](https://marketplace.visualstudio.com/items?itemName=platymuus.dm-langclient) downloads its own copy by default; to use this one, set its `dreammaker.langserverPath` to `%USERPROFILE%\scoop\apps\SpacemanDMM\current\dm-langserver.exe` and turn `dreammaker.autoUpdate` off.

Run them from the codebase's folder (the one with the `.dme`); settings go into `SpacemanDMM.toml` there ([CONFIGURING.md](https://github.com/SpaceManiac/SpacemanDMM/blob/HEAD/CONFIGURING.md)). The tools read the codebase's DM source and do not need BYOND itself, which the manifest only suggests ([`BYOND`](byond.md)).

The four 64-bit executables come straight from upstream's GitHub release, checked against its `suite-<version>.sha256` (also used by `autoupdate`). They need only the Universal CRT, which Windows 10 and 11 have. Upstream posts binaries only now and then (1.12 on the release page in December 2026); its README recommends building from source for the newest map renderer.

## Commands and shortcuts

The four commands go on the `PATH`. *Scoop Apps* gets **SpacemanDMM**, a micro-launcher that says what each tool does and waits for a key. A fresh install stops while another Scoop app owns one of these commands, and warns about copies on the `PATH` installed without Scoop ([`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1)).

No file associations: the tools are command-line programs that work on a whole codebase, not on single files.

## Settings and data

Nothing is written next to the executables; settings live in each codebase's `SpacemanDMM.toml`, so there is no `persist`.

## Other buckets

None of Scoop's official buckets has SpacemanDMM. [Absolucy/scoop-lucy](https://github.com/Absolucy/scoop-lucy)'s `spacemandmm` (1.10 in December 2026, two releases behind) is the same files without a shortcut; `lucy/spacemandmm` and this package are one app to Scoop (`scoop uninstall spacemandmm` first).

[All packages](../../README.md#packages)
