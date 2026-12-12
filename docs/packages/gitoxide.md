# gitoxide

| | |
|---|---|
| Manifest | [`bucket/gitoxide.json`](../../bucket/gitoxide.json) |
| Upstream | [GitoxideLabs/gitoxide](https://github.com/GitoxideLabs/gitoxide) (MIT or Apache-2.0) |
| Install | `scoop install gesu/gitoxide` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=gitoxide` |

[gitoxide](https://github.com/GitoxideLabs/gitoxide) is an implementation of Git in pure Rust: `gix` for plumbing, `ein` for porcelain and tools (`ein tool find`, `ein tool estimate-hours`). It is not a drop-in replacement for `git` yet; see upstream's [progress](https://github.com/GitoxideLabs/gitoxide/blob/main/crate-status.md).

This package is upstream's default build, `max`: the fastest, with every feature; HTTP through curl (with Schannel on Windows), all transports, the full `ein` tools and a full-screen progress view. Upstream ships four builds for Windows, each a package here: [`gitoxide`](gitoxide.md) (`max`), [`gitoxide-max-pure`](gitoxide-max-pure.md), [`gitoxide-lean`](gitoxide-lean.md) and [`gitoxide-small`](gitoxide-small.md). All of them install the commands `gix` and `ein`, so one at a time: a fresh install stops while [`gitoxide-max-pure`](gitoxide-max-pure.md), [`gitoxide-lean`](gitoxide-lean.md), [`gitoxide-small`](gitoxide-small.md) (or any other Scoop app with these commands) is installed, and warns about copies on the `PATH` installed without Scoop ([`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1)). The MSVC builds are used for x64, x86 and ARM64; the `x86_64-pc-windows-gnu` builds are left out.

The zips come from upstream's GitHub release and are checked against its `hashes.sha256`, which `autoupdate` reads too. The executables need the Visual C++ v14 runtime (`vcruntime140.dll`): [`VCRedist-14`](vcredist-14.md), suggested by the manifest (`scoop install -g gesu/VCRedist-14`).

## Commands and shortcuts

`gix` and `ein` go on the `PATH`. *Scoop Apps* gets **gitoxide (max)**, a micro-launcher that shows the version and a few examples and waits for a key.

No file associations: Git repositories are folders, and gitoxide registers nothing upstream either.

## Settings and data

gitoxide reads Git's own configuration (`%USERPROFILE%\.gitconfig` and the repository's `.git\config`) and writes nothing next to its executables, so there is no `persist`.

## Other buckets

[`main/gitoxide`](https://github.com/ScoopInstaller/Main/blob/master/bucket/gitoxide.json) is the same `max` zip; the differences are in [Compared with other buckets](../compared.md). Scoop ignores the bucket in app names, so `main/gitoxide` and this package are one app to Scoop: `scoop uninstall gitoxide` first. [Absolucy/scoop-lucy](https://github.com/Absolucy/scoop-lucy)'s `gitoxide` is the same build without ARM64, stuck on 0.44.0 since its `checkver` still reads the old `Byron/gitoxide` repository.

[All packages](../../README.md#packages)
