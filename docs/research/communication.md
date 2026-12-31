# Communication tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Communication

- [ ] Validate the [AyuGram directory lock](#ayugram-directory-lock) on Windows. Test a pre-uninstall check and a separate shortcut working directory independently.
- [ ] **Telegram**: Telegram Desktop (GPL-3.0). To check: portable zip with `tdata` in persist, its own updater (turn off), conflicts with the installed copy.
- [ ] **Discord**: chat client (proprietary). Squirrel per-user installer that updates itself. To check: whether a Scoop package can work at all (Update.exe, the `app-<version>` folders), or a portable layout; Extras has `discord`?
- [ ] **Zoom**: Zoom Workplace client ([zoom.us/download](https://zoom.us/download), proprietary). To check: per-user exe vs MSI, whether it can be unpacked instead of run, where settings live, its own updater.
- [ ] **Webex**: Cisco Webex App ([webex.com/downloads](https://www.webex.com/downloads.html), proprietary). To check: MSI only?, per-user vs per-machine, its own updater.
- [ ] **Jitsi Meet**: Jitsi Meet Electron ([jitsi/jitsi-meet-electron](https://github.com/jitsi/jitsi-meet-electron), Apache-2.0), open-source video meetings. To check: portable build in releases, settings folder for `persist`, auto-updater.
- [ ] **Mumble**: voice chat ([mumble-voip/mumble](https://github.com/mumble-voip/mumble), BSD-3-Clause), 1.5.857. To check: MSI/Burn installer, a portable layout, settings in `%APPDATA%\Mumble`; Extras has `mumble`.
- [ ] **MicroSIP**: SIP softphone ([microsip.org](https://www.microsip.org/), GPL-2.0), 3.22.12. Official portable zip; `microsip.ini` for `persist`; Extras has `microsip`.
- [ ] **Thunderbird**: mail client (MPL-2.0). To check: portable profile (`-profile` into persist) vs the regular profile in %APPDATA%, its updater (policy `DisableAppUpdate`), language packs.
- [ ] **KDE Connect**: phone integration (GPL-2.0+, KDE). To check: Windows builds from KDE's binary factory or the Microsoft Store, installer vs portable.

## AyuGram directory lock

### Reported on 2026-12-31

Removing `extras/ayugram` 7.2.9 during migration to `gesu/AyuGram` removed the shortcut and unlinked `current`. Scoop then failed to remove the empty `apps\AyuGram\7.2.9` directory. The persisted `tdata` directory still existed. Session integrity and the final installation were unverified.

Process Explorer returned 19 LibreWolf handle matches for the version directory. The main browser process showed `%USERPROFILE%\scoop\apps\AyuGram\current\` as its working directory and a URL launch argument. Its parent had exited. The junction path and resolved version path explain the different names in the two views.

Windows [locks a process's working directory](https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-setcurrentdirectory). [CreateProcessW](https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-createprocessw) can inherit the caller's working directory when no directory is specified. The evidence supports a browser directory lock. The exact launch chain and inheritance mechanism remain unconfirmed.

### Coverage in this bucket

The failed removal used the Extras manifest. In this bucket, [AyuGram](../../bucket/AyuGram.json) 7.6.0 passes `-ProcessName 'AyuGram' -Path $persist_dir` to [Test-AppBusy.ps1](../../scripts/common/Test-AppBusy.ps1). The helper matches process names and probes files with `Get-ChildItem -File`. A browser holding only the installation directory escapes both checks. Adding the version path to the existing file scan alone would still miss an empty directory.

### Windows validation

Use a disposable profile and a test URL. Compare a cold browser launch from AyuGram with an already running browser and a launch from the Start menu. Exit AyuGram, then compare **Properties → Image → Current directory** with **Find → Find Handle or DLL** results for the resolved version path. Exit the browser normally and repeat the search. Keep URLs, command lines and session files out of logs.

For an isolated control, start a shell in an empty temporary version directory through a junction. Compare removal before and after the shell exits. Evaluate a non-destructive probe for delete sharing on the resolved directory in `pre_uninstall`. Distinguish sharing violations from access denial. Verify that a confirmed conflict stops updates and removal before shortcut or junction changes, and that unrelated browser instances do not block either operation. Never force-close handles.

Separately test a stable, user-owned shortcut working directory outside the version tree. Check whether the browser still receives the version directory and whether portable mode, persisted sessions, local history and updates survive. Require a successful retry after normal browser exit before recommending a workaround across packages.
