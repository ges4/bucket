# gitoxide-small

| | |
|---|---|
| Manifest | [`bucket/gitoxide-small.json`](../../bucket/gitoxide-small.json) |
| Upstream | [GitoxideLabs/gitoxide](https://github.com/GitoxideLabs/gitoxide) (MIT or Apache-2.0) |
| Install | `scoop install gesu/gitoxide-small` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=gitoxide-small` |

[gitoxide](https://github.com/GitoxideLabs/gitoxide) is an implementation of Git in pure Rust: `gix` for plumbing, `ein` for porcelain and tools (`ein tool find`, `ein tool estimate-hours`). It is not a drop-in replacement for `git` yet; see upstream's [progress](https://github.com/GitoxideLabs/gitoxide/blob/main/crate-status.md).

This package is the `small` build: optimised for size, without parallelism (much slower), without network transports (no `gix clone` or `fetch`) and without the `ein` tools. Upstream ships four builds for Windows, each a package here: [`gitoxide`](gitoxide.md) (`max`), [`gitoxide-max-pure`](gitoxide-max-pure.md), [`gitoxide-lean`](gitoxide-lean.md) and [`gitoxide-small`](gitoxide-small.md). All of them install the commands `gix` and `ein`, so one at a time: a fresh install stops while [`gitoxide`](gitoxide.md), [`gitoxide-max-pure`](gitoxide-max-pure.md), [`gitoxide-lean`](gitoxide-lean.md) (or any other Scoop app with these commands) is installed, and warns about copies on the `PATH` installed without Scoop ([`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1)). The MSVC builds are used for x64, x86 and ARM64; the `x86_64-pc-windows-gnu` builds are left out.

The zips come from upstream's GitHub release and are checked against its `hashes.sha256`, which `autoupdate` reads too. The executables need the Visual C++ v14 runtime (`vcruntime140.dll`): [`VCRedist-14`](vcredist-14.md), suggested by the manifest (`scoop install -g gesu/VCRedist-14`).

## Commands and shortcuts

`gix` and `ein` go on the `PATH`. *Scoop Apps* gets **gitoxide (small)**, a micro-launcher that shows the version and a few examples and waits for a key.

No file associations: Git repositories are folders, and gitoxide registers nothing upstream either.

## Settings and data

gitoxide reads Git's own configuration (`%USERPROFILE%\.gitconfig` and the repository's `.git\config`) and writes nothing next to its executables, so there is no `persist`.

## Other buckets

None of Scoop's official buckets has this build; `main/gitoxide` is the `max` build ([`gitoxide`](gitoxide.md) here).

[All packages](../../README.md#packages)
