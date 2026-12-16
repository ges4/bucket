# Boorusama: Windows package candidate

Research date: 15 December 2026. Scope: a future Scoop package. No manifest or binary redistribution is proposed in this change. See [TODO](../../TODO.md).

## Release and provenance

- Upstream: [khoadng/Boorusama](https://github.com/khoadng/Boorusama), Flutter/Dart, GPL v3 ([COPYING at v4.6.3](https://github.com/khoadng/Boorusama/blob/v4.6.3/COPYING)). Confirm the precise SPDX suffix and individual component notices before publication.
- GitHub latest stable release observed: [v4.6.3](https://github.com/khoadng/Boorusama/releases/tag/v4.6.3), published 20 November 2026 at 02:25:25 UTC. The tagged [pubspec](https://github.com/khoadng/Boorusama/blob/v4.6.3/pubspec.yaml) reports `4.6.3+190`, Dart `^3.13.0`, Flutter `^3.47.0`.
- Windows x64 [ZIP](https://github.com/khoadng/Boorusama/releases/download/v4.6.3/boorusama-4.6.3-windows-x64.zip), 52,731,938 bytes (50.3 MiB), content type `application/zip`, asset ID 769909200. No x86 or ARM64 Windows assets in this release. Android APKs, iOS IPA, Linux tar.gz/AppImage and macOS DMG are separate distributions, not Scoop package candidates.
- [Release API](https://api.github.com/repos/khoadng/Boorusama/releases/latest) reports digest `sha256:30c14743a0656b520ad97d5ea9d09e32f032abe1e5ed5e57e473e36dd686d0f7`. This is metadata only: local DNS resolution of github.com failed, so the ZIP was not downloaded, opened, hashed or scanned. Do not treat the digest as an independently approved manifest hash or infer a clean VirusTotal result.
- No Boorusama entry was found in the bucket's manifests, TODO (before this addition), DONE or NOT-PLANNED. The expected `bucket/boorusama.json` path returned 404 in Scoop Main and Extras. The complete Scoop index was not searched successfully; check again before adding the package. No verified alternative mirror.

## Packaging design

Proposed `bucket/Boorusama.json`, Media category, x64 only, user-level install, original unmodified upstream ZIP. Do not build Flutter from source merely to install the released binary. The tagged [Windows packager](https://github.com/khoadng/Boorusama/blob/v4.6.3/packages/boorusama_cli/lib/src/package/windows.dart) archives the x64 runner Release directory; its [archive helper](https://github.com/khoadng/Boorusama/blob/v4.6.3/packages/boorusama_cli/lib/src/io/archive.dart) passes the contents via `Compress-Archive -Path ...\*`. [CMake](https://github.com/khoadng/Boorusama/blob/v4.6.3/windows/CMakeLists.txt) specifies `boorusama.exe`, adjacent native libraries and `data/`. The source therefore suggests a flat archive and shortcut to `boorusama.exe`, but actual asset layout must be checked before writing a manifest. Do not persist the bundled Flutter `data/` directory.

Use stable GitHub release version tracking and the versioned URL pattern `https://github.com/khoadng/Boorusama/releases/download/v$version/boorusama-$version-windows-x64.zip`; verify the correct asset and hash behavior using the bucket's checkver and autoupdate tests. Evaluate the VC++ runtime and WebView2 dependency against the actual PE import tables and a clean Windows x64 VM. Do not assume Flutter SDK is a runtime dependency. Check for any existing standalone installation and shared application data; do not silently migrate or delete it. Confirm file associations/protocols rather than guessing.

### Update ownership

The tagged [GitHub update checker](https://github.com/khoadng/Boorusama/blob/v4.6.3/lib/foundation/app_update/src/github_release_update_checker.dart) parses `version`, `releaseUrl` and `notes` from an update manifest, compares versions and reports availability. The [dialog](https://github.com/khoadng/Boorusama/blob/v4.6.3/lib/foundation/app_update/src/widgets/app_update_dialog.dart) calls an external URL launcher; it does not overwrite the application. The [provider](https://github.com/khoadng/Boorusama/blob/v4.6.3/lib/foundation/app_update/src/providers.dart) enables release-channel checks on supported desktop/mobile platforms and disables them on web/dev. A `boorusama-update.json` asset exists in v4.6.3. Keep Scoop responsible for application updates; confirm the actual release behavior and whether an update notification can be disabled. Do not patch the binary to suppress a notification.

### User data

The tagged [IoFileSystem](https://github.com/khoadng/Boorusama/blob/v4.6.3/lib/foundation/filesystem/io_file_system.dart) calls `getApplicationSupportDirectory()` on Windows and resolves the download folder separately. The [database provider](https://github.com/khoadng/Boorusama/blob/v4.6.3/lib/foundation/database/providers.dart) appends `data` to application storage. This indicates application-support storage, not necessarily Scoop-managed persist. The exact Windows folder, cache, backups, logs, database and credential storage must be observed in an isolated profile. Do not redirect, copy or expose credentials or image history by default. Keep user downloads and app data on normal uninstall unless the user explicitly requests removal. Test survival of settings across upgrades and document whether Scoop `persist` applies.

## Gates before adding the package

- [ ] Download the official ZIP; verify byte count, ZIP integrity, SHA-256, layout and executable/DLL metadata against upstream release metadata.
- [ ] Check all Scoop buckets; record comparison in `docs/compared.md` if applicable.
- [ ] Look up the exact verified hash in VirusTotal; no submission without the bucket's explicit opt-in workflow. Inspect native dependencies and provenance; a missing report is not a clean result.
- [ ] Test first launch in a clean Windows x64 VM with synthetic/local SFW data and no personal accounts; check external requests, update notification, application-support paths, file associations and credentials.
- [ ] Verify `checkver`, `autoupdate`, schema, URLs, TLS, install, shortcut, update and uninstall; document the outcome. Add original icon only after maintainer approval and check its licence.

For the archive check on Windows (does not launch or upload the app):

```powershell
$url = 'https://github.com/khoadng/Boorusama/releases/download/v4.6.3/boorusama-4.6.3-windows-x64.zip'
$zip = Join-Path $env:TEMP 'boorusama-4.6.3-windows-x64.zip'
Invoke-WebRequest -Uri $url -OutFile $zip
Get-Item $zip | Select-Object Name, Length
Get-FileHash $zip -Algorithm SHA256
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::OpenRead($zip)
try {
  $archive.Entries | Select-Object -First 40 FullName, Length
} finally {
  $archive.Dispose()
}
```

## Remaining tasks

- [ ] **Boorusama**: cross-platform Flutter imageboard client ([khoadng/Boorusama](https://github.com/khoadng/Boorusama), GPL-3.0). Checked 15 Dec 2026: [v4.6.3](https://github.com/khoadng/Boorusama/releases/tag/v4.6.3), official Windows x64 ZIP (52,731,938 bytes), no Windows x86/ARM64 release asset observed. GitHub reports SHA-256 `30c14743a0656b520ad97d5ea9d09e32f032abe1e5ed5e57e473e36dd686d0f7` (not independently verified). The tagged update dialog opens the release URL rather than replacing the executable itself. Prefer a normal user-level archive package, with GitHub release version tracking and a Scoop Apps shortcut. To check: download, ZIP layout, native DLL dependencies (VC++/WebView2), AppData and portable state, account-secret handling, safe first launch with local/SFW test data, update/uninstall, VirusTotal lookup, upstream icon and other buckets. Main/Extras have no manifest at the expected path; all-bucket search remains unconfirmed.
