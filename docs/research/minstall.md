# MInstAll shell provenance

Research status on 30 December 2026. Two version numbers are relevant to a standalone Windows application installer. Neither candidate has a verified archive or SHA-256 digest. The scope excludes bundled applications, activation tools and populated installation profiles.

## Standalone releases

CHDevice announced releases through 1.0.1.68 in the [archived Ru-Board thread](https://ru-board.club/computers/soft/49149.html). Later participants discussed 1.0.1.93 Beta and questioned who changed 1.0.1.94. Those posts do not establish the origin of either binary.

[FreeSoft lists 1.0.1.93 Beta](https://freesoft.ru/windows/minstall/versions/1-0-1-93-beta-106870) as a 9.57 MB download for 32-bit and 64-bit Windows. The listing alone cannot establish the executable architecture or whether the mirror supplies an unchanged archive. The [developer's version history](https://checkdevice.narod.ru/index/minstall_history/0-28) displayed a temporary closure notice. The [OSZone discussion](https://forum.oszone.net/thread-265582-184.html) was inaccessible during review.

## Shell distributed with collections

The [22 April 2019 release credited to Andreyonohov and Leha342](https://nnmclub.to/forum/viewtopic.php?start=15&t=994500) already lists shell version 1.0.2.4 and reports an update to `MInst.exe` for .NET Framework 4.8 detection. The [22 February 2021 release credited to Andreyonohov](https://nnmclub.to/forum/viewtopic.php?t=1449647) also lists 1.0.2.4.

These credits identify the collection maintainers. They do not establish who wrote the shell changes, whether the files match across releases or whether 1.0.2.4 was an independent upstream release. No standalone 1.0.2.4 archive was located. A collection date cannot serve as a shell version.

## Remaining tasks

- [ ] Recover the [developer's download page](https://checkdevice.narod.ru/index/download/0-2) or an archived release record and compare the 1.0.1.93 Beta mirror against it.
- [ ] Locate a shell-only 1.0.2.4 distribution and document its publisher, modification history and licence terms.
- [ ] For each candidate, record a reproducible download URL, archive inventory, SHA-256, PE architecture, file and product versions, and signature status. Compare the executables and bundled resources before deciding whether separate manifests are warranted.
- [ ] Test unattended installation on Windows with an empty application list. Verify that user-created profiles survive updates and that uninstall leaves unrelated software untouched.
