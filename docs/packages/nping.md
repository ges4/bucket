# Nping

| | |
|---|---|
| Manifest | [`bucket/Nping.json`](../../bucket/Nping.json) |
| Upstream | [nmap.org](https://nmap.org) ([NPSL](https://nmap.org/npsl/)) |
| Install | `scoop install gesu/Nping` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Nping) (`unigetui://package?manager=scoop&source=gesu&id=Nping`) |

Command-line packet generator and response analyzer.

Scoop extracts the official NSIS installer with 7-Zip and keeps the selected component with its supporting files. The bundled Npcap installer is discarded. No settings are imported from standalone installations. See [the full suite](nmap.md).

The Start menu shortcut shows help. There is no managed user profile.

For raw packet access install [Npcap](npcap.md) separately from an elevated shell with `scoop install -g gesu/Npcap`.

## Migration

Remove the old bundle first with `scoop uninstall Nmap`, then run `scoop install gesu/Nmap` for the full suite or install individual packages. Keep Npcap. The Zenmap profile and history in `%USERPROFILE%\.zenmap` stay in place.

[All packages](../../README.md#packages)
