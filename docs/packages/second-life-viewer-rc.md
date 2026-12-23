# Second Life Viewer RC

| | |
|---|---|
| Manifest | [`bucket/Second-Life-Viewer-RC.json`](../../bucket/Second-Life-Viewer-RC.json) |
| Upstream | [secondlife/viewer](https://github.com/secondlife/viewer) (LGPL-2.1-only source; bundled components have their own licenses) |
| Install | `scoop install gesu/Second-Life-Viewer-RC` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Second-Life-Viewer-RC) (`unigetui://package?manager=scoop&source=gesu&id=Second-Life-Viewer-RC`) |

Official desktop client for the Second Life virtual world, Windows x64, using the official release-line prerelease portable archive. Not Firestorm or another third-party viewer.

## Installation and updates

The upstream Velopack ZIP contains a `.portable` marker, a launcher, an updater and the real GUI executable at `current/SecondLifeViewer.exe`. Scoop extracts the archive unchanged and runs no vendor installer. The shortcut launches the real executable with upstream's documented-in-source `--skipupdatecheck` option so Scoop manages updates. Use the Scoop Apps shortcut, not the bundled updater or launcher. Service-side version requirements still apply.

The RC package tracks the highest numeric version among official release-line GitHub prereleases newer than the Default viewer, excluding Develop, Project and Test channels. RC is the package label for these release-line candidates; the build is not necessarily advertised as a public release candidate on the official downloads page. If no newer candidate is available, checkver stops rather than switching to Default or an unrelated build.

Only per-user installation is supported because portable account data is stored in the install root. The other variant ([Second-Life-Viewer](second-life-viewer.md)) and registered standalone installs are blocked on fresh install; all running official viewer processes are checked before install/update/uninstall. Uninstall the other variant without `-p` to keep its own profile before installing this one. Standalone user data is not automatically copied.

## Data

Upstream's portable mode stores settings, account data and logs under `UserData` beside its `.portable` marker; Scoop persists that folder separately for each package. The default cache remains outside Scoop at `%LOCALAPPDATA%\SecondLife`; it is not removed by `scoop uninstall -p`. The two variants share that default cache, and the optional URL handlers, so install one at a time. Back up files before migrating manually. Standalone data is not deleted by these hooks.

## URL handlers

The vendor installer registers `secondlife://` and `x-grid-location-info://`. Scoop creates an optional registry template pointing at its stable `current` junction. Import only to make this viewer the handler: it replaces the previous registration. Uninstall removes only registrations that still point to this package's exact command; it does not restore an earlier handler.

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\Second-Life-Viewer-RC\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Second-Life-Viewer-RC\current\install-associations.reg"
```

## Verification

- [Pinned upstream release](https://github.com/secondlife/viewer/releases/tag/Second_Life_Release%2322c7d038-26.5.2), 26.5.2.48603193851.
- Downloaded official ZIP, matched GitHub SHA-256 digest, ZIP CRC integrity and PE x64 GUI checked. The root Velopack launcher is x86.
- Scoop schema and PowerShell parsing passed. Scoop checkver and forced autoupdate on a scratch copy rediscovered the exact URL and GitHub asset digest.
- [VirusTotal](https://www.virustotal.com/gui/file/2764a3625c59d940af2f4b27e2248b1b66ac8636ee45e7340c9eeb9233e6f1e4): report not retrieved; this is not a clean result.
- Windows install, launch, data persistence, URL handlers, update and removal require validation. See [research](../research/second-life-viewer.md#remaining-tasks).

No byte-identical alternative mirror identified. Scoop search on 23 December 2026 returned no official Linden Lab viewer; Firestorm and Aurora from biscuit-scoop-bucket are different clients, not equivalent packages.

[All packages](../../README.md#packages)
