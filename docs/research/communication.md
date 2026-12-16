# Communication tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Communication

- [ ] **Telegram**: Telegram Desktop (GPL-3.0). To check: portable zip with `tdata` in persist, its own updater (turn off), conflicts with the installed copy.
- [ ] **Discord**: chat client (proprietary). Squirrel per-user installer that updates itself. To check: whether a Scoop package can work at all (Update.exe, the `app-<version>` folders), or a portable layout; Extras has `discord`?
- [ ] **Zoom**: Zoom Workplace client ([zoom.us/download](https://zoom.us/download), proprietary). To check: per-user exe vs MSI, whether it can be unpacked instead of run, where settings live, its own updater.
- [ ] **Webex**: Cisco Webex App ([webex.com/downloads](https://www.webex.com/downloads.html), proprietary). To check: MSI only?, per-user vs per-machine, its own updater.
- [ ] **Jitsi Meet**: Jitsi Meet Electron ([jitsi/jitsi-meet-electron](https://github.com/jitsi/jitsi-meet-electron), Apache-2.0), open-source video meetings. To check: portable build in releases, settings folder for `persist`, auto-updater.
- [ ] **Mumble**: voice chat ([mumble-voip/mumble](https://github.com/mumble-voip/mumble), BSD-3-Clause), 1.5.857. To check: MSI/Burn installer, a portable layout, settings in `%APPDATA%\Mumble`; Extras has `mumble`.
- [ ] **MicroSIP**: SIP softphone ([microsip.org](https://www.microsip.org/), GPL-2.0), 3.22.12. Official portable zip; `microsip.ini` for `persist`; Extras has `microsip`.
- [ ] **Thunderbird**: mail client (MPL-2.0). To check: portable profile (`-profile` into persist) vs the regular profile in %APPDATA%, its updater (policy `DisableAppUpdate`), language packs.
- [ ] **KDE Connect**: phone integration (GPL-2.0+, KDE). To check: Windows builds from KDE's binary factory or the Microsoft Store, installer vs portable.
