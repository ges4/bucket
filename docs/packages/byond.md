# BYOND

| | |
|---|---|
| Manifest | [`bucket/BYOND.json`](../../bucket/BYOND.json) |
| Upstream | [byond.com](https://www.byond.com/download/) (BYOND Software, freeware, [terms](https://www.byond.com/TOS)) |
| Install | `scoop install gesu/BYOND` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=BYOND` |

An alias of [`BYOND-516`](byond-516.md): a package with nothing of its own that `depends` on it, so that `BYOND`, the name people search for, gives the current stable line. The legacy lines are [`BYOND-512`](byond-512.md), [`BYOND-513`](byond-513.md), [`BYOND-514`](byond-514.md) and [`BYOND-515`](byond-515.md), the beta channel [`BYOND-Beta`](byond-beta.md); one BYOND package at a time (see [BYOND-516](byond-516.md#one-byond-at-a-time)).

Like the other [aliases](../conventions.md#aliases), it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall BYOND` removes only the alias: `BYOND-516` and its user folder stay.

**When BYOND 517 becomes the stable line**, the alias moves to a new `BYOND-517` package: a breaking change, announced in the [CHANGELOG](../../CHANGELOG.md).

**Same name as scoop-lucy's.** Scoop ignores the bucket in app names, so this alias and [`lucy/byond`](https://github.com/Absolucy/scoop-lucy/blob/main/bucket/byond.json) are one app to Scoop: `scoop uninstall byond` first. See [Other buckets](byond-516.md#other-buckets) for its user folder.

[All packages](../../README.md#packages)
