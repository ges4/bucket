# curl

| | |
|---|---|
| Manifest | [`bucket/curl.json`](../../bucket/curl.json) |
| Upstream | [curl.se](https://curl.se/) ([curl license](https://curl.se/docs/copyright.html)) |
| Install | `scoop install gesu/curl` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=curl) (`unigetui://package?manager=scoop&source=gesu&id=curl`) |

Official curl command-line tool for URL transfers, using the [Windows builds](https://curl.se/windows/) published by the curl project. This is the ordinary curl, not the browser-profile fork. It installs its own `curl.exe` shim; it never replaces the Windows system file. A system or external copy can coexist, and the first executable on PATH wins. Use `curl.exe` explicitly in PowerShell where `curl` is an alias.

## Optional related package

[`curl-impersonate`](curl-impersonate.md) is a separate package, with its own releases, executable and hashes. The manifest suggests it for browser-compatible HTTP and TLS profiles; neither requires the other. Install it separately if needed:

```powershell
scoop install gesu/curl-impersonate
```

Only `curl.exe` is shimmed. The official archive also contains libcurl, trurl and wcurl; they remain in the upstream distribution and do not receive additional global commands from this package. The package creates no file associations or persistent settings. Existing curl configuration in the user profile is not migrated or modified.

## Release verification

Version 8.24.0_1 is the official Windows build of curl 8.24.0, dated 9 December 2026. The supplied x64 and ARM64 ZIPs were independently opened, checked for CRC errors and hashed; their executable PE machine identifiers are 0x8664 and 0xaa64, respectively. Both hashes match the [WinGet installer manifest](https://github.com/microsoft/winget-pkgs/blob/master/manifests/c/cURL/cURL/8.24.0.1/cURL.cURL.installer.yaml). The x64 hash also matches [Fossies](https://fossies.org/windows/www/curl-8.24.0_1-win64-mingw.zip/). No official x86 Windows build is used for this release. The upstream checksum file could not be retrieved independently in the assistant environment, and publisher signatures, VirusTotal and Windows Scoop installation have not been verified.

Scoop Main packages the same version as tar.xz archives; this bucket uses the independently inspected ZIPs and adds a Scoop Apps usage shortcut, shim-conflict checks and the optional package suggestion. Version checks use the upstream Windows build page, and autoupdate is configured to read the upstream hashes.txt file; the full autoupdate path still needs a live test.

[All packages](../../README.md#packages)
