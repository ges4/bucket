# curl-impersonate

| | |
|---|---|
| Manifest | [`bucket/curl-impersonate.json`](../../bucket/curl-impersonate.json) |
| Upstream | [lexiforest/curl-impersonate](https://github.com/lexiforest/curl-impersonate) (MIT; bundled components retain their licences) |
| Install | `scoop install gesu/curl-impersonate` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=curl-impersonate) (`unigetui://package?manager=scoop&source=gesu&id=curl-impersonate`) |

Native curl with browser-compatible HTTP and TLS profiles. It does not replace Windows curl.exe or change Scoop's download configuration. Use the explicit `curl-impersonate` command, for example:

```powershell
curl-impersonate --compressed --impersonate firefox160 --help
```

The official release includes Windows x86, x64 and ARM64 archives. Version 2.4.2 uses curl 8.23.0. The maintainer downloaded the x64 archive, matched its SHA-256 to GitHub's release digest, extracted it, ran its version command and downloaded the official Silicon Labs CP210x ZIP with the Firefox 160 profile. The driver ZIP matched the independently inspected SHA-256. The other architectures' hashes match the GitHub release metadata and Scoop Main, but their contents and execution have not been tested here. See [Heltec V3 research](../research/heltec-v3-usb.md).

## Settings and conflicts

Only the executable is shimmed; upstream's per-browser batch wrappers remain inside the app directory. The explicit profile option works without those wrappers. Scoop Apps gets a usage shortcut. The package creates no settings, file associations or persistent data; curl can still read its normal configuration when called without `-q` as its first argument. A conflicting Scoop shim is rejected, and an external copy is reported. Scoop Main's package has the same app name and more wrapper shims, so only one of the two manifests can own the app.

GitHub release tags drive version checks and autoupdate. Windows Scoop install/update/uninstall, all architecture builds and VirusTotal results remain to be verified.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/curl-impersonate.json` (version `2.4.2`):

> The native Windows x64 build was checked against the GitHub release digest and tested with Silicon Labs' driver ZIP.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
