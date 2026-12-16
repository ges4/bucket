# Shared check results cache

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

Reuse verified downloads and results across Hashes, Authenticode, VirusTotal, ClamAV, YARA and archive checks where appropriate. Key file-based results by SHA-256 plus checker version, rules/signature database version and relevant policy or freshness metadata; a cached result is not necessarily still valid. Keep URL and TLS checks keyed by their own inputs and expiry. Introduce the statistics format early, then integrate the shared cache and reporting as checks are implemented. Do not execute untrusted binaries in a shared scanning environment or share privileged runner state with installation tests.
