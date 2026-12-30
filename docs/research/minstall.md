# MInstAll shell provenance

Research status on 30 December 2026. Two version numbers are relevant to a standalone Windows application installer. Neither candidate has a verified archive or SHA-256 digest. The scope excludes bundled applications, activation tools and populated installation profiles.

## Timeline of shell releases and collection credits

Dates refer to forum posts or dated collection releases. Collection credits alone cannot establish who modified `MInst.exe`.

| Date | Source | Evidence |
|---|---|---|
| 25 Aug 2013 | [Ru-Board](https://ru-board.club/computers/soft/49149.html) | CHDevice introduced MInstAll as a silent installation utility. |
| 2 Mar 2015 | [NNM-Club](https://nnmclub.to/forum/viewtopic.php?start=30&t=874457) | The MInstAll collection credited Andreyonohov and Leha342. |
| 21 Apr 2015 | [Ru-Board](https://ru-board.club/computers/soft/49149.html) | CHDevice announced shell version 1.0.1.68. |
| Jul 2016 | [Ru-Board](https://ru-board.club/computers/soft/49149.html) | Users discussed 1.0.1.93 Beta and questioned the origin of 1.0.1.94. |
| 22 Apr 2019 | [NNM-Club](https://nnmclub.to/forum/viewtopic.php?start=15&t=994500) | The Andreyonohov and Leha342 collection listed shell 1.0.2.4 and reported a change to .NET Framework 4.8 detection in `MInst.exe`. |
| 9 Aug 2019 | [Kadets.Net](https://kadets.net/102267-minstall-by-bananabrain-amp-leha342-lite-v09082019-rus.html) | The MInstAll Lite listing credited **BananaBrain and Leha342**. It did not identify the shell version. |
| 3 Sep 2019 | [FOST.CLUB](https://fost.club/viewtopic.php?t=209331) | A later collection again credited Andreyonohov and Leha342 and listed shell 1.0.2.4. |
| 22 Feb 2021 | [NNM-Club](https://nnmclub.to/forum/viewtopic.php?t=1449647) | The release title credited Andreyonohov alone and the description still listed shell 1.0.2.4. |

The August Lite release falls between two joint releases credited to Andreyonohov and Leha342. The dates do not establish a split or a separate shell fork. Comparing the Lite executable with both 2019 copies would help determine whether the collections used the same binary.

## Standalone releases

[FreeSoft lists 1.0.1.93 Beta](https://freesoft.ru/windows/minstall/versions/1-0-1-93-beta-106870) as a 9.57 MB download for 32-bit and 64-bit Windows. The listing alone cannot establish the executable architecture or whether the mirror supplies an unchanged archive. The [developer's version history](https://checkdevice.narod.ru/index/minstall_history/0-28) displayed a temporary closure notice. The [OSZone discussion](https://forum.oszone.net/thread-265582-184.html) was inaccessible during review.

No standalone 1.0.2.4 archive was located. A collection date cannot serve as a shell version.

## Remaining tasks

- [ ] Recover the [developer's download page](https://checkdevice.narod.ru/index/download/0-2) or an archived release record and compare the 1.0.1.93 Beta mirror against it.
- [ ] Identify the shell in the BananaBrain and Leha342 Lite release and compare its version metadata and SHA-256 with the April and September 2019 executables.
- [ ] Locate a shell-only 1.0.2.4 distribution and document its publisher, modification history and licence terms.
- [ ] For each candidate, record a reproducible download URL, archive inventory, SHA-256, PE architecture, file and product versions, and signature status. Compare the executables and bundled resources before deciding whether separate manifests are warranted.
- [ ] Test unattended installation on Windows with an empty application list. Verify that user-created profiles survive updates and that uninstall leaves unrelated software untouched.
