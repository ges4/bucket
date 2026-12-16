# Bucket statistics

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Dynamic bucket statistics

- [ ] **Statistics** (`statistics.yml`): generate machine-readable metrics from the current manifests, update-tier configuration, git history and check reports; publish SVG badges or [Shields.io endpoint](https://shields.io/endpoint) JSON. Refresh on relevant changes and on a suitable schedule; avoid commit/workflow loops. Document metric definitions, scope, snapshot timestamp and unknown/stale results. Provide the full report behind the badges.
  - [ ] **Manifests**: count JSON manifests in `bucket/`; distinguish aliases/metapackages from distinct applications where useful.
  - [ ] **Autoupdate**: percentage with usable `checkver` and `autoupdate`; define denominator and show fixed/manual/alias exceptions.
  - [ ] **Up to date**: percentage confirmed current by successful, recent upstream checks; disclose skipped, failed, unknown and stale checks instead of treating them as current.
  - [ ] **FLOSS**: percentage of packages with verified free/open-source licences; keep proprietary, mixed, source-available and unknown licences separate, and define alias counting. Initial manifest-declaration classification uses a pinned SPDX policy; review unknown/custom identifiers, mixed bundles, exceptions and actual binary licence evidence separately.
  - [ ] **x86**, **x64**, **ARM64**: counts of packages supporting each architecture; resolve top-level downloads and architecture overrides, neutral packages and unknown support; counts can overlap. The first pass counts explicit variants with effective URLs and separates unknown shared downloads; verified neutral/shared-download classification remains open.
  - [ ] **VT coverage**: percentage of unique current downloadable SHA-256 hashes with existing VirusTotal reports; show denominator, report age and unknown/error/unchecked counts. A report is not necessarily a clean verdict; a green workflow is not complete coverage. Use the current `SHA256SUMS` snapshot and identify stale or missing entries.
  - [ ] **EOL**: count manifests in the bucket's EOL update tier from `update-tiers.json`; distinguish this scheduling classification from upstream end-of-support.
  - [ ] **Deprecated**: count retired manifests in `deprecated/`.
  - [ ] **Last update**: time since the last actual manifest version change, not the most recent documentation or statistics commit.
