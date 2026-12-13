# SignTool

| | |
|---|---|
| Manifest | [`bucket/SignTool.json`](../../bucket/SignTool.json) |
| Upstream | [Microsoft SignTool](https://learn.microsoft.com/en-us/windows/win32/seccrypto/signtool), [NuGet](https://www.nuget.org/packages/Microsoft.Windows.SDK.BuildTools) (proprietary, [Windows SDK license](https://aka.ms/WinSDKLicenseURL)) |
| Install | `scoop install gesu/SignTool` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SignTool) (`unigetui://package?manager=scoop&source=gesu&id=SignTool`) |

Microsoft's command-line utility to sign and timestamp files and verify digital signatures. The package extracts the native x86, x64 or ARM64 directory from the official Windows SDK Build Tools NuGet package. The complete architecture directory is preserved so that SignTool's side-by-side manifests, DLLs and SIP configuration stay together. Only `signtool` is exposed on the PATH. Neither the full Windows SDK nor Visual Studio is installed. NuGet requires acceptance of the Windows SDK license.

The *SignTool* shortcut in Scoop Apps displays usage and waits for a key. No file associations are registered and no application-specific data needs to be persisted or migrated. Certificates and private keys remain in their original files or Windows certificate stores, outside Scoop.

The shared command-conflict helper stops a fresh install if another Scoop app owns the `signtool` shim. Copies on the PATH installed outside Scoop only produce a warning. A Windows SDK installed elsewhere can coexist; the command selected by the PATH wins.

## Updates

The version follows the newest stable Microsoft.Windows.SDK.BuildTools NuGet release, not the file version of signtool.exe. The version index excludes prereleases through the numeric-only regular expression; the SDK directory uses the first three version components followed by .0, as in Main's manifest. The official NuGet CDN is listed as an alternative download source; its hash is recorded in Main for this release.

## Comparison

[`main/windows-sdk-buildtools`](https://github.com/ScoopInstaller/Main/blob/master/bucket/windows-sdk-buildtools.json) downloads the same NuGet archive from Microsoft's CDN and exposes all SDK build tools. This package exposes only SignTool, adds a shortcut and checks for shim conflicts. Do not install both Scoop packages together. [`TheRandomLabs/Scoop-Bucket/windows-sdk-signing-tools`](https://github.com/TheRandomLabs/Scoop-Bucket/blob/master/bucket/windows-sdk-signing-tools.json) uses third-party repackaged x86 and x64 downloads for version 10.0.18362.0 and exposes cert2spc, makecat and signtool; this package has native ARM64 and tracks stable NuGet releases.

## Verification

The maintainer downloaded version 10.0.28000.3231 directly from NuGet. The uploaded archive (22,427,665 bytes) passed ZIP integrity checks, and its SHA256 matched both the maintainer's output and the Main bucket manifest. Native SignTool executables and their side-by-side dependencies are present for all three architectures. Full Authenticode chain verification, Windows execution, Scoop installation, URL/TLS and autoupdate testing are pending. VirusTotal report status is unknown; [archive SHA256 report](https://www.virustotal.com/gui/file/8a4264ae5b6294fbe74718f954fe276a5ee88c0df2b2483a6e5f53ce2be963d0).

[All packages](../../README.md#packages)
