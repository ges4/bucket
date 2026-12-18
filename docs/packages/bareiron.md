# bareiron

| | |
|---|---|
| Manifest | [`bucket/bareiron.json`](../../bucket/bareiron.json) |
| Upstream | [p2r3/bareiron](https://github.com/p2r3/bareiron) (GPL-3.0) |
| Install | `scoop install gesu/bareiron` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=bareiron) (`unigetui://package?manager=scoop&source=gesu&id=bareiron`) |

Minimal Minecraft 1.21.8 server for memory-constrained devices, written in C.

## Distribution and updates

Upstream provides a rolling `latest` prerelease with a Cosmopolitan x86-64 polyglot executable, not a native 32-bit Windows release. The version is the UTC timestamp of the release asset update, including seconds, and the hash is taken from the GitHub asset digest. Historical security reports describe an older commit (`8e4d4020d`); upstream subsequently committed [security fixes](https://github.com/p2r3/bareiron/commit/ddb071c36). The current binary has not been independently audited. Do not expose it directly to the Internet.

The x86-64 Windows binary was checked against the GitHub release digest using the maintainer's downloaded file; its PE header and SHA-256 were independently inspected. The maintainer reported that the executable is not Authenticode-signed. A matching hash is not a malware verdict. [VirusTotal report](https://www.virustotal.com/gui/file/1f6f9133ffeed519bbca6bec456ad578a0e699a67b6b3fd7ebeae539566a7b07) (13/69 flagged in the 2026-09-24 analysis). See the [security review](../research/bareiron/README.md) for evidence, unresolved questions and the native-build comparison plan. False positives are plausible but not established. Do not run the reviewed build outside an isolated test VM.

## Running and data

Start from 'Scoop Apps' > 'bareiron (Minecraft server)' or run 'bareiron' in a console.

Server data: %USERPROFILE%\scoop\persist\bareiron\server (for a default per-user installation).

Data survives updates; only scoop uninstall -p deletes it.

Minecraft 1.21.8 vanilla clients only. Settings are compiled in; no runtime configuration.

No Mojang identity verification. Use only on a trusted LAN or isolated test network; do not expose it directly to the Internet.

Historical security reports include CVE-2025-69806, CVE-2025-69807, CVE-2025-69808 and CVE-2025-69809. A later upstream security-fix commit exists; this package has not been independently audited.

World and player data are saved to server\world.bin. Back up before updating; stop the server with Ctrl+C.

The rolling release URL stays the same: the package version follows the UTC asset update timestamp.

Default port: 25565. Stop other Minecraft servers using the same port before starting.

Windows x64 only.

No data is imported automatically from standalone copies. No file associations are registered by this package. No standalone installer is supplied for this binary. Windows install, update and uninstall have not yet been tested.

No counterpart was found in the official Main, Extras, Games, Java or Versions buckets in December 2026. A complete third-party bucket search was not available. No verified alternative download mirror was found.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/bareiron.json` (version `2026.08.22.011958`):

> Historical security reports include CVE-2025-69806, CVE-2025-69807, CVE-2025-69808 and CVE-2025-69809. A later upstream security-fix commit exists; this package has not been independently audited.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
