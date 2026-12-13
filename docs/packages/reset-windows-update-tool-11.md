# Reset-Windows-Update-Tool-11

| | |
|---|---|
| Manifest | [`bucket/Reset-Windows-Update-Tool-11.json`](../../bucket/Reset-Windows-Update-Tool-11.json) |
| Upstream | [ManuelGil/Reset-Windows-Update-Tool](https://github.com/ManuelGil/Reset-Windows-Update-Tool) ([MS-PL](https://github.com/ManuelGil/Reset-Windows-Update-Tool/blob/v11.1.0/LICENSE)), [wureset.com](https://wureset.com/) |
| Install | `scoop install gesu/Reset-Windows-Update-Tool-11` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Reset-Windows-Update-Tool-11` |

**Reset Windows Update Tool** (wureset) by Manuel Gil, the compiled edition (C++, Dev-C++): a console menu that stops the Windows Update services, renames `SoftwareDistribution` and `catroot2`, re-registers the update DLLs and resets Winsock and the proxy, and also runs SFC, DISM (scan, check, restore, component cleanup) and CHKDSK, and opens the related settings pages. The plain name [`Reset-Windows-Update-Tool`](reset-windows-update-tool.md) is an alias of this package; the batch-file edition is [`Reset-Windows-Update-Tool-10`](reset-windows-update-tool-10.md). Other aliases: [`wureset`](wureset.md) (via the plain name) and [`wureset-exe`](wureset-exe.md).

Downloads `Portable.zip` from the v11.1.0 release (5 April 2023): `wureset.exe`, `settings.ini` and the language files (English, French, German, Indonesian, Italian, Polish, Portuguese, Spanish). The exe is a 64-bit build only; ARM64 gets the same zip and runs it under emulation. The official site's [downloads page](https://wureset.com/downloads) links this same zip. Upstream publishes no hash file. **End of life:** GitHub confirms the repository is archived, and the [upstream README](https://github.com/ManuelGil/Reset-Windows-Update-Tool#readme) explicitly states that this legacy implementation is no longer maintained and has no supported migration path. The last release is 11.1.0. The package stays installable in the monthly EOL tier; `checkver` and `autoupdate` remain available in case upstream resumes releases. The batch edition is not a maintained successor. The release tag's license is MS-PL, not MIT.

## Using it

Run **Reset Windows Update Tool 11** from *Scoop Apps* as administrator (right-click, *Run as administrator*): the tool stops services and rewrites system folders. On first start it asks for the language and for accepting its terms, and saves both. Several menu items (the full reset, component cleanup) cannot be undone; read the menu before choosing.

## Settings and data

`settings.ini` (language, font colour, accepted terms) is in `persist`, so the answers survive updates. `scoop update` stops while the tool is running from this package.

## Conflicts

None: portable, registers nothing. It can be installed next to `Reset-Windows-Update-Tool-10`. No package for it was found in Scoop's Main or Extras when it was added.

[All packages](../../README.md#packages)
