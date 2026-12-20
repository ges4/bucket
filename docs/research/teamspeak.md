# TeamSpeak historical releases and packaging

Research snapshot: 2026-12-20. Scope: client and server distributions for every major generation, prioritizing Windows and original archived downloads. No manifests have been created. Versions below are observed candidates, not an exhaustive release inventory or verified latest-version claims.

## Candidate inventory

| Generation | Client | Server | Evidence status |
|---|---|---|---|
| 1 (Classic) | 1.5 | 1.2.2 | Historical filenames reported; binaries not recovered |
| 2 | 2.0.32.60 + 2.0.33.7 update | 2.0.23.19 + 2.0.24.1 update | Community archive with published SHA-1 |
| 3 | 3.6.2 | 3.13.7 archived; 3.13.9 candidate | Official distribution and historical mirror; current versions need confirmation |
| 4 | Unknown | Unknown | No public distribution identified; absence is not proof of nonexistence |
| 5 | 5.0.0-beta77; later prerelease sightings | beta-58rc20 candidate | Client announcement confirmed; server distribution and exact tag require verification |
| 6 | 6.0.0 beta line | 6.0.0 beta line | Official distribution leads; exact current releases need confirmation |

## Archive-first recovery

Start with [Internet Archive](https://archive.org/search?query=teamspeak), then enumerate Wayback CDX captures for `teamspeak.org`, `teamspeak.com`, `ftp.4players.de`, `ftp.freenet.de` and `files.teamspeak-services.com`, including historical subdomains and HTTP/HTTPS variants. Search filenames, download pages and redirects separately. Example discovery endpoint:

```text
https://web.archive.org/cdx/search/cdx?url=*.teamspeak.org/*&output=json&filter=statuscode:200&collapse=urlkey
```

Record original URL, capture timestamp, status, MIME type, CDX digest and replay URL. Retrieve candidate payloads with the `id_` replay modifier. A captured HTML page or CDX digest alone is not evidence that an executable can be recovered. Check archived FTP directory listings, old software collections and independent mirrors after original sources. Preserve all provenance; do not redistribute proprietary binaries without permission.

## TeamSpeak Classic

The [2019 Noirth thread](https://noirth.com/threads/teamspeak-1-classic-client-download.8328/) reports these files and VirusTotal links:

- `TSC_setup15.exe` — client 1.5.
- `TSS_setup122.exe` — server 1.2.2.
- `TSS_setup_service122.exe` — service installer candidate.

The original payloads and complete hashes have not been recovered in this research. Search all three names in archive indexes and follow original download links. Do not treat forum attachments or truncated VirusTotal links as authenticated binaries.

## TeamSpeak 2

Sources: [archived official download page](https://web.archive.org/web/20140625091456/http://www.teamspeak.com/?page=downloads&archive=1), [archived 4Players directory](https://web.archive.org/web/20240211094833/http://ftp.4players.de/pub/hosted/ts3/archives/ts2/releases), [PaulArgent archive](https://github.com/PaulArgent/teamspeak-archive/tree/main/ts2), [additional mirror](https://github.com/itseyup/teamspeak-repo).

Published Windows SHA-1 values from the PaulArgent archive README (not independently recalculated):

| Component | Version | SHA-1 |
|---|---|---|
| Client installer | 2.0.32.60 | `666c23e4bf275d109475f03821790b9268f94ae0` |
| Client updated binary | 2.0.33.7 | `5b21f93b5574b067ac24515e1d43f7dde3297945` |
| Server installer | 2.0.23.19 | `010040a2f52ee91964df5bfb241a46ecc00afd21` |
| Server updated binary | 2.0.24.1 | `4e7e85a87b997f5091657402a5564b8e222a2819` |

The archive also lists Linux distributions. Check whether each updated executable requires the base installer and whether the update is compatible with extracted files. SHA-1 is historical comparison evidence, not sufficient modern integrity assurance.

## TeamSpeak 3

Sources: [official downloads](https://www.teamspeak.com/en/downloads/), [official file host](https://files.teamspeak-services.com/), [April 2025 capture](https://web.archive.org/web/20250410014320/https://teamspeak.com/en/downloads/), [historical mirror](https://github.com/PaulArgent/teamspeak-archive/tree/main/ts3).

Published historical Windows SHA-256 values from the mirror README:

| Component | Version | SHA-256 |
|---|---|---|
| Client x64 | 3.6.2 | `eab9e0c1a7134643e5f7116b7e0e58faffb20d6db528f8b333d2c2b5d1ab68ae` |
| Server x64 | 3.13.7 | `489f6f02b336f80812ad0307897e072c37042d1c39341e4efbe7c09d1e100f59` |
| Server x86 | 3.13.7 | `03ec18e7700d0884d09e6cbb9419cc8ea80736bf5ac82582941bbe8dc81f3d52` |

Do not reuse historical hashes for newer versions. Confirm supported architectures, current releases and the reported 2027-12-31 EOL date against official notices and [terms](https://www.teamspeak.com/en/terms-and-conditions).

## TeamSpeak 4

No public client or server has been identified. The [2020 development update](https://community.teamspeak.com/t/teamspeak-development-status-update/11419) confirms the version 5 naming. The reason for skipping 4 is not established. Do not create placeholder manifests.

## TeamSpeak 5

Client sources: [beta77 announcement (2023-12-12)](https://community.teamspeak.com/t/teamspeak-5-0-0-beta77/44784), [installer discussion](https://community.teamspeak.com/t/where-can-i-download-teamspeak-5-0-0-beta77/44991), [beta68.1 MSI candidate](https://files.teamspeak-services.com/pre_releases/client/5.0.0-beta68.1/teamspeak-client.msi), [archived prerelease URLs](https://web.archive.org/web/*/https://files.teamspeak-services.com/pre_releases/client/*).

The beta76 installer and beta77 standalone MSI are recovery targets. Do not assume beta77 is the last version-numbered TS5 build: [TS3index observations](https://ts3index.com/clientversions) include beta78-pre-9 (2024-11-28) and a 5.0.0-beta1 build dated 2025-01-20. These observations are not proof of public installer availability. Distinguish public releases, QA builds and the transition to TS6.

Server leads: [ts-services repository](https://github.com/TeamSpeak-Systems/ts-services), [archived repository](https://web.archive.org/web/*/https://github.com/TeamSpeak-Systems/ts-services), [outdated server discussion](https://community.teamspeak.com/t/outdated-ts5-server/44082). Earlier research reported a Docker Compose distribution, PostgreSQL and expiring licences. The exact beta-58rc20 tag, registry, image digests, dependencies and licence terms remain unverified. Recover the Compose configuration and image manifests before evaluating availability. No native Windows distribution has been established. Do not bypass licence expiry or authentication.

## TeamSpeak 6

Sources: [official downloads](https://www.teamspeak.com/en/downloads/), [server release repository candidate](https://github.com/teamspeak/teamspeak6-server/releases), [Docker Hub candidate](https://hub.docker.com/r/teamspeaksystems/teamspeak6-server). Confirm official ownership, latest tags, direct downloads, supported architectures, signatures and licensing. Keep beta channels distinct from stable packages.

## Packaging decisions

Provisional identities: `TeamSpeak-1`, `TeamSpeak-1-Server`, `TeamSpeak-2`, `TeamSpeak-2-Server`, `TeamSpeak-3`, `TeamSpeak-3-Server`, `TeamSpeak-5`, `TeamSpeak-5-Server`, `TeamSpeak-6`, `TeamSpeak-6-Server`. Final names must follow release-channel conventions; experimental Docker-only candidates may instead remain research-only. Plain aliases must not silently select experimental builds. Review existing bucket packages and other Scoop buckets before deciding names or aliases.

Treat unsupported generations as historical software. Test in isolated Windows VMs with restricted networking, not on production systems. Confirm redistribution and installation licence terms separately for every generation. No licence bypass, automatic public server exposure or destructive migration. Determine unattended extraction or supported silent installation, updater ownership, data persistence, services, ports, conflicts, shortcuts and uninstall behavior. Frozen releases require a documented update exception.

## Remaining tasks

- [ ] Enumerate Internet Archive collections and CDX captures; recover all Classic client/server/service installers and record provenance.
- [ ] Download TS2 base installers and updates, compare independent sources and verify architecture and file versions.
- [ ] Confirm TS3 official release inventory, support dates and historical/current hashes.
- [ ] Investigate TS4 historical references without assuming a release existed.
- [ ] Recover TS5 beta76/beta77 installers and identify later publicly distributed TS5 builds.
- [ ] Recover TS5 server Compose files, registry tags and digests; establish legitimate licence viability and native Windows availability.
- [ ] Confirm TS6 official release assets, architectures and beta/stable channels.
- [ ] Validate file formats, sizes, SHA-256, Authenticode and VirusTotal reports for each exact artifact; record missing reports and obtain approval before any submission requiring it.
- [ ] Compare existing Scoop manifests, verify licences, test isolated client/server compatibility and unattended Windows lifecycle, then decide package eligibility and aliases.

[Research index](README.md) | [Communication tools](communication.md)
