# bin

Maintainer scripts, run from the bucket root.

| Script | Does |
|---|---|
| [`Use-Mirror.ps1`](Use-Mirror.ps1) | Puts a download from a mirror into Scoop's cache, see [Installing from a mirror](../docs/mirrors.md) |
| [`Test-Tls.ps1`](Test-Tls.ps1) | Checks TLS of every host the manifests use, see [Checking TLS](../docs/automation.md#checking-tls) |
| [`Test-Hashes.ps1`](Test-Hashes.ps1) | Lists the manifests whose hash comes from upstream, downloads the others and compares their hashes, or updates [`SHA256SUMS`](../SHA256SUMS), see [Checking hashes](../docs/automation.md#checking-hashes) |
| [`Get-CustomDownloadCandidate.ps1`](Get-CustomDownloadCandidate.ps1) | Read-only version and SHA-256 probe for registered custom payloads |
| [`Update-CustomDownload.ps1`](Update-CustomDownload.ps1) | Apply an explicitly reviewed candidate hash, updating the local manifest and checksum files; see [Custom downloads](../docs/automation.md#custom-downloads) |
| [`custom_downloads.py`](custom_downloads.py) | Shared offline manifest payload parser for VirusTotal tools |
| [`Test-NetMetadata.ps1`](Test-NetMetadata.ps1) | Compares .NET assemblies with a snapshot, see [Checking EVE-IPH builds](../docs/automation.md#checking-eve-iph-builds) |
| [`Repair-BucketHistory.ps1`](Repair-BucketHistory.ps1) | Brings a user's copy of the bucket back in line with GitHub after a history rewrite (backup branch first; Scoop optional, git required), see the [CHANGELOG](../CHANGELOG.md#2026-11-28-history-of-main-rewritten) |
| [`Watch-Tiers.ps1`](Watch-Tiers.ps1) | Sorts manifests into the 4-hour, daily and monthly (EOL) update schedules, see [Update tiers](../docs/automation.md#update-tiers) |
| [`Export-InstalledApps.ps1`](Export-InstalledApps.ps1), [`Export-InstalledApps-Legacy.cmd`](Export-InstalledApps-Legacy.cmd) | List every installed program of a machine in a CSV file (the legacy one for Windows XP to 11), see [Listing installed programs](../docs/export-apps.md) |
| [`check-adblock.py`](check-adblock.py) | Checks that ad blockers will not hide the images the bucket's Markdown shows |
| [`bucket-statistics.py`](bucket-statistics.py) | Publishes manifest counts and update configuration coverage |
| [`metric_badge.py`](metric_badge.py) | Shared SVG metric badge renderer |
| [`test-bucket-statistics.py`](test-bucket-statistics.py) | Offline statistics regression tests |
| [`check-virustotal.py`](check-virustotal.py) | Looks up existing reports by SHA-256, with shared quotas, tiers, optional caching and index validation; see [Checking VirusTotal](../docs/automation.md#checking-virustotal) |
| [`test-check-virustotal.py`](test-check-virustotal.py) | Offline regression tests for VirusTotal lookups and caching |
| [`check-upstream-archives.py`](check-upstream-archives.py) | Checks GitHub archive flags for upstream repositories; see [Checking upstream archives](../docs/upstream-archives.md) |
| [`test-upstream-archives.py`](test-upstream-archives.py) | Offline regression tests for archive detection and API errors |
| [`submit-virustotal.py`](submit-virustotal.py) | Preview or submit selected, verified public downloads with no existing report; see [Submitting files to VirusTotal](../docs/automation.md#submitting-files-to-virustotal) |
| [`test-submit-virustotal.py`](test-submit-virustotal.py) | Offline submission regression tests; never contacts VirusTotal |
| [`add-unigetui-links.py`](add-unigetui-links.py) | Adds the `UniGetUI` row with the package's `unigetui://` link to every package page that lacks it; `--check` only reports them |
| [`update-host-notes.py`](update-host-notes.py) | Refreshes the host survey in [`docs/research/`](../docs/research/README.md) |
| `checkver.ps1`, `checkurls.ps1`, `checkhashes.ps1`, `formatjson.ps1`, `missing-checkver.ps1`, `auto-pr.ps1`, `test.ps1` | Wrappers that run Scoop's own maintainer scripts and tests against this bucket |

[Back to the main README](../README.md)
