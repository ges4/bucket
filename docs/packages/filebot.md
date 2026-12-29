# FileBot

| | |
|---|---|
| Manifest | [`bucket/FileBot.json`](../../bucket/FileBot.json) |
| Upstream | [FileBot](https://www.filebot.net/download.html) ([EULA](https://www.filebot.net/eula.html)) |
| Install | `scoop install gesu/FileBot` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=FileBot) (`unigetui://package?manager=scoop&source=gesu&id=FileBot`) |

Open **FileBot** in Scoop Apps or run `filebot -version` in a terminal. The Windows portable ZIP includes Java x64. The native ARM64 installer is available separately from upstream. Evaluation is free. Continued use requires a [license](https://www.filebot.net/purchase.html).

## Data and migration

The default per-user data directory is `%USERPROFILE%\scoop\persist\FileBot\data`. Both launchers use its `settings.properties`. Close FileBot before updates or removal. Normal removal retains data. Purging removes it.

The package does not import standalone settings. To switch from `extras/filebot`, back up the data folder, uninstall without `-p`, then install this package in the same scope. Both packages use the same name on Windows and the same portable layout. Check `Get-Command filebot -All` if another installation is on PATH.

## Verification

The 5.3.1 ZIP matched the publisher's SHA-256. Both launchers, the x64 JVM and portable settings paths were checked in the archive. The version pattern matched the Windows download page. Windows installation, update, conflict handling and removal still need runtime testing. A VirusTotal verdict was unavailable.
