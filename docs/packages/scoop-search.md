# scoop-search

| | |
|---|---|
| Manifest | [`bucket/scoop-search.json`](../../bucket/scoop-search.json) |
| Upstream | [shilangyu/scoop-search](https://github.com/shilangyu/scoop-search) (MIT) |
| Install | `scoop install gesu/scoop-search` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=scoop-search) (`unigetui://package?manager=scoop&source=gesu&id=scoop-search`) |

Fast search across locally installed Scoop buckets. This is not a search of every public bucket: add the required buckets first, and run `scoop update` to refresh their metadata.

```powershell
scoop-search nodejs
```

The package uses the official portable Windows x64 executable. Upstream v2.1.0 publishes no separate x86 or ARM64 binary. Scoop tracks stable GitHub releases through `checkver` and `autoupdate`. No installer, services, file associations or URL protocols are registered. The Scoop Apps shortcut displays usage and waits for a key.

## Optional PowerShell integration

The standalone command works immediately. To redirect `scoop search` in the current PowerShell session, run upstream's hook:

```powershell
. ([ScriptBlock]::Create((& scoop-search --hook | Out-String)))
```

For persistent integration, add that line to the appropriate PowerShell profile. Installation does not edit profiles. Remove a manually added line before uninstalling, then restart PowerShell to discard the session function.

## Data and other copies

There is no application data to persist. The tool reads existing Scoop bucket manifests and Scoop configuration; it does not migrate or adopt another installation. Scoop configuration and any manually edited PowerShell profile remain outside the package and survive uninstall.

`main/scoop-search` has the same package name: uninstall it before switching to `gesu/scoop-search`. A different Scoop package owning the command shim blocks a fresh installation; a standalone executable on PATH produces a warning. Both portable copies can remain, and PATH order determines which runs.

Compared with Main (checked 18 Dec 2026), this manifest adds a usage shortcut, portable command conflict checks, a license link and an explicit x64 architecture. Both use the same release executable and leave PowerShell integration optional. No verified alternative download mirror was found.

## Validation

On 18 Dec 2026 the downloaded file was a 720,384-byte x64 PE console executable. Its SHA-256 matched GitHub's release asset digest and Main: `387ef78ad8c212a36bb38077e67b51adaec1cee8bbcdc50f35d1107d1fe70705`.

Scoop lifecycle, shortcut and conflict checks require Windows validation. [VirusTotal report](https://www.virustotal.com/gui/file/387ef78ad8c212a36bb38077e67b51adaec1cee8bbcdc50f35d1107d1fe70705) could not be read in this environment; the analysis result is unknown. No file was submitted.

[All packages](../../README.md#packages)
