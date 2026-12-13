# OpenDream

| | |
|---|---|
| Manifest | [`bucket/OpenDream.json`](../../bucket/OpenDream.json) |
| Upstream | [OpenDreamProject/OpenDream](https://github.com/OpenDreamProject/OpenDream) (MIT) |
| Install | `scoop install gesu/OpenDream` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=OpenDream` |

[OpenDream](https://github.com/OpenDreamProject/OpenDream) is an open-source reimplementation of BYOND on the Robust engine (the one of Space Station 14): its compiler turns DM code into a JSON file that its server runs, and players connect with the [Space Station 14 launcher](https://spacestation14.com/about/nightlies/), which downloads the client from the server. Upstream calls it early-stage. **OpenDream and BYOND do not talk to each other**: BYOND's client cannot join an OpenDream server and the other way round.

A metapackage: it installs [`OpenDream-Compiler`](opendream-compiler.md) and [`OpenDream-Server`](opendream-server.md) and has nothing of its own; its only download is the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall OpenDream` leaves both parts installed.

The client is not a package here yet: players use the Space Station 14 launcher (see [TODO](../../TODO.md)). For editing, the *OpenDream* VS Code extension (`ss13.opendream`) downloads its own OpenDream and launcher; this bucket's packages are for running a server and building from the command line.

## Other buckets

None of Scoop's buckets has OpenDream (checked on scoop.sh, 13 Dec 2026).

[All packages](../../README.md#packages)
