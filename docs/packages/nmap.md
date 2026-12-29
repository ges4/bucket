# Nmap

| | |
|---|---|
| Manifest | [`bucket/Nmap.json`](../../bucket/Nmap.json) |
| Upstream | [nmap.org](https://nmap.org) ([NPSL](https://nmap.org/npsl/)) |
| Install | `scoop install gesu/Nmap` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Nmap) (`unigetui://package?manager=scoop&source=gesu&id=Nmap`) |

Full suite with Nmap-CLI, Zenmap, Ncat, Nping and Ndiff.

Dependencies include [`Nmap-CLI`](nmap-cli.md), [`Ncat`](ncat.md), [`Nping`](nping.md), [`Ndiff`](ndiff.md), [`Zenmap`](zenmap.md).

This metapackage downloads only the pinned bucket LICENSE. Each component downloads the same Windows installer separately and keeps its own files. Removing the metapackage leaves all components installed. Update the individual packages or run `scoop update *`.

The suite conflicts with main/nmap. Standalone installations can also take precedence on PATH. See [migration](../migrating.md). Antivirus software may flag the tools as potentially unwanted.

For raw packet access install [Npcap](npcap.md) separately from an elevated shell with `scoop install -g gesu/Npcap`.

## Migration

Remove the old bundle first with `scoop uninstall Nmap`, then run `scoop install gesu/Nmap` for the full suite or install individual packages. Keep Npcap. The Zenmap profile and history in `%USERPROFILE%\.zenmap` stay in place.

[All packages](../../README.md#packages)
