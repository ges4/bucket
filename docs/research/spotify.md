# Spotify Desktop — stable package

## Evidence available on 22 December 2026

- Official full setup files from `download.scdn.co`: `SpotifyFullSetupX64.exe` and `SpotifyFullSetupARM64.exe`.
- ProductVersion `1.3.14.3042.gfdd7fef95d9f` for both architectures; Windows Authenticode `Valid`, signer Spotify AB.
- x64 SHA-256 `ceba3041c2748dfcf8849b24ea619c85f07082c2cf354429e6a3bc2b6869696d`, 170,912,416 bytes, VirusTotal 0/68.
- ARM64 SHA-256 `ab7ee71677cbf89ef4689964abcfe7308b7832b8563e9124d8ef7230aac5d387`, 150,890,928 bytes, VirusTotal 0/66.
- The [Extras manifest](https://github.com/ScoopInstaller/Extras/blob/master/bucket/spotify.json) uses the upstream `/extract` mode. This proposed manifest's behaviour on Windows is not yet demonstrated.
- Other references: [Scoop-Spotify](https://github.com/TheRandomLabs/Scoop-Spotify) and [version history](https://github.com/RobyRew/spotify-versions-history/blob/main/docs/SPOTIFY_DOWNLOADS.md).

## Packaging decisions

- x64 and ARM64 only; no third-party modifications.
- No ACL changes or recursive deletion of `AppData\Spotify\Update`; the vendor updater remains enabled.
- Preserve user data in AppData, not Scoop persist.
- Reject standalone and Store installations on fresh install only; require Spotify processes to be closed during package changes.
- Make `spotify:` registration optional via namespaced Windows registration; preserve UserChoice.
- `checkver` verifies both architectures and refuses mismatched versions. `autoupdate` withheld because mutable URLs have no immutable artifact identity.

## Remaining tasks

- [ ] Validate an unattended installation on clean Windows x64 and ARM64, with a bounded timeout and no prompts.
- [ ] Test Spotify launch and shortcut, preservation of AppData, conflict handling, `scoop update Spotify -f`, `scoop uninstall Spotify`, and `scoop cleanup Spotify`.
- [ ] Test the vendor's built-in updater interaction with Scoop's versioned install directory and rollback.
- [ ] Validate optional protocol registration, Windows default-app selection and uninstall without erasing any existing `spotify:` handler.
- [ ] Find an official immutable versioned URL or implement an atomic validated hashing/publishing procedure for **both** architectures; only then enable automatic manifest rewriting.
- [ ] Run Windows bucket validation wrappers and inspect results.
- [ ] Obtain an appropriately licensed 192×192 upstream icon and document its source; prepare a UniGetUI PR after the bucket package is merged to main.

See the [Spotify package page](../packages/spotify.md).
