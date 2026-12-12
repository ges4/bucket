# UCraft

| | |
|---|---|
| Manifest | [`bucket/UCraft.json`](../../bucket/UCraft.json) |
| Upstream | [vimpop/UCraft](https://github.com/vimpop/UCraft) (MIT) |
| Install | `scoop install gesu/UCraft` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=UCraft) (`unigetui://package?manager=scoop&source=gesu&id=UCraft`) |

Minimal Minecraft 1.21.10 server written in C for low-resource systems.

## Distribution and updates

Tracks stable releases rather than the default branch. The release configuration enables Mojang session authentication and uses compiled-in settings. The Windows executable imports VCRUNTIME140.dll and Universal CRT components; the runtime package is global-only, so it is suggested with explicit installation instructions rather than automatically installing it into a per-user Scoop folder. No persistent world storage was found in the v1.0.2 source.

The x86-64 Windows binary was checked against the GitHub release digest using the maintainer's downloaded file; its PE header and SHA-256 were independently inspected. The maintainer reported that the executable is not Authenticode-signed. A matching hash is not a malware verdict. [VirusTotal report](https://www.virustotal.com/gui/file/07789a7e40a7cd3626401ec2523e59501de83cdb7c6364695786ea3e81ce4d7f) (verdict not yet verified).

## Running and data

Start from 'Scoop Apps' > 'UCraft (Minecraft server)' or run 'ucraft' in a console.

The stable v1.0.2 release supports Minecraft 1.21.10; the default branch supports a newer protocol.

Minimal gameplay only. No disk-backed world saving was found in the release source. Settings are compiled in.

The release enables Mojang session authentication. World changes are not known to survive a restart.

Requires Microsoft Visual C++ v14 runtime (x64). If missing, run scoop install -g gesu/VCRedist-14 in an elevated console.

Stop with Ctrl+C.

Default port: 25565. Stop other Minecraft servers using the same port before starting.

Windows x64 only.

No data is imported automatically from standalone copies. No file associations are registered by this package. No standalone installer is supplied for this binary. Windows install, update and uninstall have not yet been tested.

No counterpart was found in the official Main, Extras, Games, Java or Versions buckets in December 2026. A complete third-party bucket search was not available. No verified alternative download mirror was found.
