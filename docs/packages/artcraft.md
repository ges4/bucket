# ArtCraft

| | |
|---|---|
| Manifest | [`bucket/ArtCraft.json`](../../bucket/ArtCraft.json) |
| Upstream | [storytold/artcraft](https://github.com/storytold/artcraft) |
| License | [MIT](https://github.com/storytold/artcraft/blob/artcraft-v0.41.1/LICENSE-MIT) OR [Apache-2.0](https://github.com/storytold/artcraft/blob/artcraft-v0.41.1/LICENSE-APACHE) |
| Install | `scoop install gesu/ArtCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ArtCraft) (`unigetui://package?manager=scoop&source=gesu&id=ArtCraft`) |

IDE for AI-assisted image and video creation. Follows non-prerelease releases. The maintainer's download on 13 December 2026 matched the GitHub SHA-256 digest and 7-Zip NSIS listing; the executable and installer-only files were identified. No alternate mirror verified.

## Installation and data

- The upstream NSIS installer is unpacked, not executed. Only the x64 build is published for this release.
- Microsoft Edge WebView2 Runtime is required; use the installed Evergreen Runtime or Microsoft's official installer. The optional fixed-version gesu/WebView2-Runtime package changes a machine-wide policy and is not installed automatically.
- Use Scoop for updates.
- Numbered releases may still be early development builds.
- The default data folder is %USERPROFILE%\Artcraft, including settings, assets and credentials. It is not managed by Scoop persist; protect backups and do not share credential files.
- Windows runtime behavior and VirusTotal status have not been verified.

The package unpacks the NSIS installer and removes only its installer plug-ins and uninstaller. It does not execute the installer, change WebView2 policies, or migrate standalone data. Microsoft provides the [Evergreen Runtime](https://developer.microsoft.com/microsoft-edge/webview2/). Use the existing system runtime when available. The [fixed-version bucket package](webview2-runtime.md) is not an automatic dependency because it overrides WebView2 for every application on the machine.

[Tagged data-root source](https://github.com/storytold/artcraft/blob/artcraft-v0.41.1/crates/desktop/artcraft/src/core/state/data_dir/app_data_root.rs) confirms the default home directory path. Protect the credentials stored in this folder. Uninstalling the Scoop package does not delete these external data. Fresh installs check for known standalone copies. Close the app before update or uninstall.

## File associations

No file associations are registered; command-line file opening has not been verified.

## Other buckets

[Extras manifest](https://github.com/ScoopInstaller/Extras/blob/HEAD/bucket/artcraft.json). Both packages unpack NSIS. This package adds standalone and running-process checks, tagged dual-license links and the upstream SHA256SUMS source for autoupdate. Extras suggests WebView2 separately. No machine-wide WebView2 policy is applied by this package.

## Verification status

Windows runtime, Scoop update/uninstall, PowerShell lint, TLS, live autoupdate, VirusTotal and bundled third-party notices have not been verified. Icons and screenshots are not included.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/ArtCraft.json` (version `0.41.1`):

> Windows runtime behavior and VirusTotal status have not been verified.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
