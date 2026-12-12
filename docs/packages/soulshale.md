# Soulshale

| | |
|---|---|
| Manifest | [`bucket/Soulshale.json`](../../bucket/Soulshale.json) |
| Upstream | [hthoene/soulshale](https://github.com/hthoene/soulshale) (Apache-2.0) |
| Install | `scoop install gesu/Soulshale` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Soulshale) (`unigetui://package?manager=scoop&source=gesu&id=Soulshale`) |

Minecraft 26.4 server in Rust with Java and Bedrock clients and experimental Bukkit plugin support. Beta.

## Distribution and updates

Tracks the latest published release, including beta releases, and captures the Minecraft version from its tag for the native executable URL. The Windows x86-64 executable is used, not the JAR. The first start asks for EULA acceptance and may need Internet access for game data. The server directory holds worlds, server.properties, soulshale.toml, plugins and logs. Experimental compatibility with Bukkit/Paper plugins is not a guarantee of compatibility with any particular plugin.

The x86-64 Windows binary was checked against the GitHub release digest using the maintainer's downloaded file; its PE header and SHA-256 were independently inspected. The maintainer reported a valid Authenticode signature. A matching hash is not a malware verdict. [VirusTotal report](https://www.virustotal.com/gui/file/067e2c6ed86f3bd361a1995608fb624089a4de88bc6c931cbe60f6a1f88716d4) (verdict not yet verified).

## Running and data

Start from 'Scoop Apps' > 'Soulshale (Minecraft server)' or run 'soulshale' in a console.

Server data: %USERPROFILE%\scoop\persist\Soulshale\server (for a default per-user installation).

Data survives updates; only scoop uninstall -p deletes it.

Beta: back up worlds before every update. Bukkit, Spigot and Paper plugin support is experimental.

Accept the Minecraft EULA yourself on first start; this manifest does not accept it for you.

The first start may download official game data. Java is not required for the native server itself.

Stop with stop or Ctrl+C before updating or uninstalling.

Default port: 25565. Stop other Minecraft servers using the same port before starting.

Windows x64 only.

No data is imported automatically from standalone copies. No file associations are registered by this package. No standalone installer is supplied for this binary. Windows install, update and uninstall have not yet been tested.

No counterpart was found in the official Main, Extras, Games, Java or Versions buckets in December 2026. A complete third-party bucket search was not available. No verified alternative download mirror was found.
