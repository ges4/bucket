# Ndiff

| | |
|---|---|
| Manifest | [`bucket/Ndiff.json`](../../bucket/Ndiff.json) |
| Upstream | [nmap.org](https://nmap.org) ([NPSL](https://nmap.org/npsl/)) |
| Install | `scoop install gesu/Ndiff` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Ndiff) (`unigetui://package?manager=scoop&source=gesu&id=Ndiff`) |

Compare Nmap XML reports using Python 3.

Dependencies include [`Python-3`](python-3.md).

Scoop extracts the official NSIS installer with 7-Zip and keeps the selected component with its supporting files. The bundled Npcap installer is discarded. No settings are imported from standalone installations. See [the full suite](nmap.md).

The batch launcher uses the Python 3 shim instead of a private Zenmap runtime. Input reports remain at their original paths.

## Migration

Remove the old bundle first with `scoop uninstall Nmap`, then run `scoop install gesu/Nmap` for the full suite or install individual packages. Keep Npcap. The Zenmap profile and history in `%USERPROFILE%\.zenmap` stay in place.

[All packages](../../README.md#packages)
