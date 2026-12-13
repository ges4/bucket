# Inkscape

| | |
|---|---|
| Manifest | [`bucket/Inkscape.json`](../../bucket/Inkscape.json) |
| Upstream | [inkscape.org](https://inkscape.org/) ([source](https://gitlab.com/inkscape/inkscape), GPL-3.0-or-later) |
| Install | `scoop install gesu/Inkscape` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Inkscape) (`unigetui://package?manager=scoop&source=gesu&id=Inkscape`) |

Free and open-source vector graphics editor with native SVG support. Uses the official compressed 7z archives, without running an installer.

## Architectures and updates

The 1.4.4 ARM64 archive has `x64` in its filename. Both archives passed 7-Zip's integrity test on Windows; the PE headers of `inkscape.exe` and `inkview.exe` identify the intended architectures (0x8664 and 0xAA64). The installer normalizes the archive root and checks the PE machine of all four launch targets. The x64 SHA-256 agrees with Extras; the ARM64 SHA-256 was calculated from the downloaded archive. No independent upstream checksum or byte-identical mirror was verified.

The version checker follows the stable release redirect and reads the two architecture-specific pages separately. It stops on missing, ambiguous or identical filenames. The download pages were unavailable during this research, so live checkver/autoupdate still needs testing.

## Settings and associations

The Scoop Apps shortcut and `inkscape` / `inkview` commands set `INKSCAPE_PROFILE_DIR` only for the launched process. Settings, extensions and palettes live in the persisted `profile` directory, under `%USERPROFILE%\scoop\persist\Inkscape`. No settings from `%APPDATA%\inkscape` are copied or removed. Launching the original executables directly bypasses portable mode. The GUI launcher uses Windows Script Host.

Optional SVG and SVGZ associations add this copy to Open with without changing the existing default. In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\Inkscape\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Inkscape\current\install-associations.reg"
```

Scoop uninstall removes only these ProgIDs and Open with entries. A standalone installation can coexist with a separate profile. Scoop treats `extras/inkscape` and `gesu/Inkscape` as the same app name; uninstall the other package before switching. Back up or manually copy existing profile data if needed.

## VirusTotal

Reports supplied on 2026-12-13:

- [x64](https://www.virustotal.com/gui/file/c4dbd64a92628abe7d7316c43f9325396e4d48417866027ee3d993d4f5b54c6a): 3/48, MaxSecure `Trojan.Malware.324995110.susgen`, TrendMicro and TrendMicro-HouseCall `HEUR_NAMETRICK.D`.
- [ARM64](https://www.virustotal.com/gui/file/75caaaca116c59aa933b562aa895a29dd5ac2961f6b5223bb88fccc87a63c532): 1/52, TrendMicro-HouseCall `HEUR_NAMETRICK.D` (older analysis).

These detections are unresolved, not confirmed false positives. The internal triggering file has not been identified. No VirusTotal exception is requested. Archive integrity and PE checks are not proof of safety.

## Testing status

Windows archive and PE checks were supplied by the maintainer. The Scoop install, launchers, profile persistence, associations, schema, live autoupdate and TLS checks still need verification on Windows.

[All packages](../../README.md#packages)
