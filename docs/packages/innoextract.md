# innoextract

| | |
|---|---|
| Manifest | [`bucket/innoextract.json`](../../bucket/innoextract.json) |
| Upstream | [dscharrer/innoextract](https://github.com/dscharrer/innoextract) ([official site](https://constexpr.org/innoextract/), Zlib) |
| Install | `scoop install gesu/innoextract` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=innoextract) (`unigetui://package?manager=scoop&source=gesu&id=innoextract`) |

Extracts Inno Setup installers without executing them. The original 1.9 release (9 Aug 2020) adds preliminary Inno Setup 6.1.0 support. The portable ZIP contains a 32-bit Windows executable, also usable on x64 Windows with WOW64. The original repository is not archived; the monthly EOL tier reflects the age of the stable release, not a declaration of abandonment.

## Commands and shortcuts

```powershell
innoextract --version
innoextract --list setup.exe
innoextract --test setup.exe
innoextract --extract --output-dir extracted setup.exe
```

Scoop Apps gets a help shortcut. No registry associations are installed: generic EXE files are not specific to Inno Setup. No settings next to the executable require persist; extracted files are written to the caller's selected directory. No standalone settings are copied. The common command-conflict helper checks shim ownership and warns about other copies on PATH. Main and gesu use the same app name: uninstall main/innoextract before switching.

## Verification

The maintainer downloaded the official ZIP (520,705 bytes); the supplied file's SHA-256 matches upstream SHA256SUMS and its ZIP CRC passes. The executable is unsigned. The detached OpenPGP signature is available but has not been verified. No executable was run. [VirusTotal](https://www.virustotal.com/gui/file/6989342c9b026a00a72a38f23b62a8e6a22cc5de69805cf47d68ac2fec993065) results, Windows install/update/uninstall and reproducible-build verification are outstanding. Main packages the same ZIP from constexpr.org using SHA-512. This package uses GitHub Releases and the upstream SHA-256; the official site is configured as a mirror.

[All packages](../../README.md#packages)
