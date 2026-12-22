# Spotify

| | |
|---|---|
| Manifest | [`bucket/Spotify.json`](../../bucket/Spotify.json) |
| Upstream | [spotify.com](https://www.spotify.com/) (Spotify AB; proprietary [end-user agreement](https://www.spotify.com/legal/end-user-agreement/)) |
| Install | `scoop install gesu/Spotify` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Spotify) (`unigetui://package?manager=scoop&source=gesu&id=Spotify`) |

Official stable Spotify Desktop client for Windows, without third-party modifications. The package uses the vendor's complete setup binaries and their `/extract` mode, not a third-party repack. It supports x64 and ARM64, not x86.

## Distribution

| Architecture | Vendor download | Known SHA-256 | Size |
|---|---|---|---|
| x64 | [SpotifyFullSetupX64.exe](https://download.scdn.co/SpotifyFullSetupX64.exe) | `ceba3041c2748dfcf8849b24ea619c85f07082c2cf354429e6a3bc2b6869696d` | 170,912,416 bytes |
| ARM64 | [SpotifyFullSetupARM64.exe](https://download.scdn.co/SpotifyFullSetupARM64.exe) | `ab7ee71677cbf89ef4689964abcfe7308b7832b8563e9124d8ef7230aac5d387` | 150,890,928 bytes |

Both hashes identify version `1.3.14.3042.gfdd7fef95d9f`. Local Windows inspection of the original downloaded executables established matching ProductVersion, valid Authenticode signatures and Spotify AB as signer, alongside the sizes and hashes above. VirusTotal results: 0/68 (x64) and 0/66 (ARM64). These results do not guarantee that any later file served at the same URL is identical.

Scoop verifies SHA-256 before extraction; the install hook additionally requires a valid Spotify AB signature and the expected version. The `/extract` stage must produce `Spotify.exe`, after which the setup and `SpotifyMigrator.exe` are removed. A Scoop Apps shortcut starts `Spotify.exe`.

The official setup URLs are **mutable**. `checkver` validates signatures and requires matching ProductVersion from both architectures. Automatic manifest rewriting is **disabled** until a reliable, version-addressed distribution or another atomic per-architecture update procedure is established. If the CDN changes, Scoop will stop on a hash mismatch rather than silently install a different file.

## Data and updater

Spotify keeps account and user data under `%APPDATA%\Spotify` and `%LOCALAPPDATA%\Spotify`, outside Scoop's `persist`. The package does not copy or delete these folders. Uninstall does not remove them.

Spotify's own updater remains enabled. It might modify application files outside Scoop's expected version lifecycle; the interaction with Scoop update, cleanup and rollback still requires Windows testing. The package never recursively deletes an AppData Update directory or changes ACLs.

## Conflicts

On a **fresh** installation, the package stops if a standalone Spotify executable exists in `%APPDATA%\Spotify\Spotify.exe` or Microsoft Store package `SpotifyAB.SpotifyMusic` is installed. It does not silently adopt or delete either installation. This check is not applied on Scoop updates. Spotify processes must be closed before Scoop install, update and uninstall.

`extras/spotify` and `gesu/Spotify` are the same Scoop application name; uninstall one before installing the other. The package is installed per user rather than globally.

## spotify: protocol

The package generates optional current-user registry templates and does not change Windows defaults on install. To register *Spotify (Scoop)* as an available handler:

In cmd:

```cmd
reg import "%USERPROFILE%\scoop\apps\Spotify\current\install-associations.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Spotify\current\install-associations.reg"
```

Then choose *Spotify (Scoop)* for `spotify:` under Windows **Settings > Apps > Default apps**. The uninstall hook removes only the namespaced `Spotify.Scoop.URL` handler and `Spotify (Scoop)` registration. It does not modify Windows UserChoice or another app's protocol keys. If Windows retains a reference to the removed handler, choose another handler.

## Verification

- Previously verified in Windows: both downloaded executables, sizes, SHA-256, ProductVersion, Authenticode and VirusTotal reports.
- Static manifest and template validation: performed for this draft.
- Not yet validated for this exact manifest: unattended installation, Scoop Apps shortcut, Windows conflict checks, protocol activation, update, uninstall and cleanup.
- Updater interaction and version-pinned URL availability are unresolved; see [Spotify research](../research/spotify.md).

[All packages](../../README.md#packages)
