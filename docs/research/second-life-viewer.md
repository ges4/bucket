# Second Life Viewer

## Scope and evidence

- [Official Default release](https://releasenotes.secondlife.com/categories/viewer.html): 26.5.1.44796176794 as of 23 December 2026. Its [release notes](https://releasenotes.secondlife.com/viewer/26.5.1.44796176794.html) compare GitHub tag `Second_Life_Release#a29aae20-26.5.1`; GitHub's latest endpoint returns an older 26.4 build.
- [Release-line candidate](https://github.com/secondlife/viewer/releases/tag/Second_Life_Release%2322c7d038-26.5.2): 26.5.2.48603193851, GitHub prerelease. This is not a Develop or Project build and is not listed as Default.
- [Upstream portable data detection](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/llfilesystem/lldir_win32.cpp), [UserData name and cache location](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/llfilesystem/lldir.cpp), [updater startup flag](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/newview/app_settings/cmd_line.xml), [protocol registration](https://github.com/secondlife/viewer/blob/Second_Life_Release%23a29aae20-26.5.1/indra/newview/llvelopack.cpp).
- Independent SHA-256 matches GitHub digests for both complete ZIPs. ZIP CRC validation succeeded; actual viewer PE is AMD64 and bundled root launcher is x86. No redistributable installer is run; runtime DLLs are bundled.
- Scoop search index queries `secondlife`, `"second life"` and `firestorm` found Firestorm, Firestorm beta and Aurora, not the official viewer. Main, Extras and Games trees have no matching manifest. Firestorm is a third-party viewer, also distributed via Chocolatey; it is not a counterpart of this package.
- Both manifests pass the Scoop JSON schema; all hooks and checkver scripts parse in PowerShell 7.5.4. Scoop checkver.ps1 -ForceUpdate ran against copies of both manifests on Linux, rediscovering exact versions, encoded tags, URLs and API digests without semantic changes.
- VirusTotal API returned HTTP 401 without credentials; no report status established.

| Package | Version | SHA-256 |
|---|---|---|
| [Second-Life-Viewer](../packages/second-life-viewer.md) | 26.5.1.44796176794 | `f5527c3f63c2f94bf6b7014457d65111b7d3e8eef958cc06146915f4a4a6bb28` |
| [Second-Life-Viewer-RC](../packages/second-life-viewer-rc.md) | 26.5.2.48603193851 | `2764a3625c59d940af2f4b27e2248b1b66ac8636ee45e7340c9eeb9233e6f1e4` |

## Remaining tasks

- [ ] Validate non-interactive installation, launch/login, shortcut arguments, portable data location, preservation across updates, and normal uninstall on Windows for both variants.
- [ ] Validate standalone and mutually exclusive variant conflicts, global install rejection, protocol registration/uninstall and protection of an unrelated handler.
- [ ] Run Windows bucket wrappers and PSScriptAnalyzer; confirm schema, URLs, hashes, checkver, forced autoupdate and TLS in the supported Windows environment.
- [ ] Retrieve VirusTotal reports for both exact hashes, record detections or NO_REPORT.
- [ ] Monitor changes in the official Default promotion process and candidate build naming.
