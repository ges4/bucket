# innoextract-crazy-max

| | |
|---|---|
| Manifest | [`bucket/innoextract-crazy-max.json`](../../bucket/innoextract-crazy-max.json) |
| Upstream | [crazy-max/innoextract](https://github.com/crazy-max/innoextract) (Zlib) |
| Install | `scoop install gesu/innoextract-crazy-max` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=innoextract-crazy-max) (`unigetui://package?manager=scoop&source=gesu&id=innoextract-crazy-max`) |

Extracts Inno Setup installers without executing the installer. This is the crazy-max fork, version 1.13.0 (18 Aug 2026), with upstream-documented support for Inno Setup 1.2.10 through 7.1.0. Only an x64 Windows executable is published. Compatibility with 7.1.1 is not confirmed.

## Commands and shortcuts

```powershell
innoextract-crazy-max --version
innoextract-crazy-max --list setup.exe
innoextract-crazy-max --test setup.exe
innoextract-crazy-max --extract --output-dir extracted setup.exe
```

Scoop Apps gets a help shortcut. No registry associations are installed: generic EXE files are not specific to Inno Setup. No settings next to the executable require persist; extracted files are written to the caller's selected directory. No standalone settings are copied. The common command-conflict helper checks shim ownership and warns about other copies on PATH. The original [innoextract](innoextract.md) and the fork have separate shim names and can coexist.

## Verification

The maintainer downloaded the official release asset (5,427,464 bytes); the supplied file's SHA-256 matches GitHub's release asset digest. The executable is unsigned. No executable was run. [VirusTotal](https://www.virustotal.com/gui/file/5700fb1e82e6812bb341b964470537161e07a127d29eecfe176f5198cf215a59) results, Windows install/update/uninstall and reproducible-build verification are outstanding. The original upstream signature is not available for this fork.

[All packages](../../README.md#packages)
