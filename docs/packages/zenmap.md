# Zenmap

| | |
|---|---|
| Manifest | [`bucket/Zenmap.json`](../../bucket/Zenmap.json) |
| Upstream | [nmap.org](https://nmap.org) ([NPSL](https://nmap.org/npsl/)) |
| Install | `scoop install gesu/Zenmap` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Zenmap) (`unigetui://package?manager=scoop&source=gesu&id=Zenmap`) |

Graphical interface for Nmap with report comparison.

Dependencies include [`Nmap-CLI`](nmap-cli.md), [`Ndiff`](ndiff.md).

Scoop extracts the official NSIS installer with 7-Zip and keeps the selected component with its supporting files. The bundled Npcap installer is discarded. No settings are imported from standalone installations. See [the full suite](nmap.md).

The Start menu shortcut runs the bundled Python GUI. Zenmap resolves nmap and ndiff through Scoop shims. Check custom executable paths in existing profiles.

## Migration

Remove the old bundle first with `scoop uninstall Nmap`, then run `scoop install gesu/Nmap` for the full suite or install individual packages. Keep Npcap. The Zenmap profile and history in `%USERPROFILE%\.zenmap` stay in place.

[All packages](../../README.md#packages)
