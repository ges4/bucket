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

### Unique manifest names

Proposed on 21 Dec 2026. This is a design only; no external index coverage
or unique-name count has been measured.

- [ ] **Unique**: publish the absolute number of active manifest names absent
  from other indexed Scoop buckets, with a fixed neutral blue badge and a
  link to the full report. This measures names, not distinct applications.

#### Definition and scope

Compare manifest filename stems case-insensitively (consistent with the
existing statistics classifier); preserve original spelling for display.
Include active aliases, dependency-only metapackages and named variants.
Report retired manifests separately, outside the active denominator, to
match existing statistics. Do not equate different suffixes or infer
application identity from URLs. Reject case-insensitive duplicate local
names rather than silently collapsing them.

Let L be the local active names and E the union of active names in other
indexed buckets. Unique = L minus E; shared = L intersect E.
A name occurring in any other included bucket is shared, regardless of
version or content.

#### Index and resource use

- [ ] Reuse the proposed global Scoop bucket index rather than building a
  second crawler. Include official and discovered public third-party
  buckets; record discovery sources, repository identities, default refs,
  tree SHAs and snapshot times. The index is a prerequisite, not an
  established service in this repository.
- [ ] Reuse manifest-name inventories by tree SHA; enumerate only actual
  Scoop manifest locations, including supported root-layout buckets.
  Handle truncated trees explicitly; never treat failed reads as empty.
  Avoid fetching manifest contents where a validated layout suffices.
- [ ] Deduplicate identical or behind-only forks for the public index,
  retaining their identity and provenance. Do not lose evidence of names
  present in other repositories: a fork of the local bucket must not
  silently disappear from the comparison if the metric claims to cover
  all indexed repositories. Preserve name inventories or equivalent
  membership evidence for excluded forks, or explicitly define a
  separate canonical-bucket-only metric. Exclude the local repository by
  identity, not merely by its current URL.
- [ ] Measure index size, API requests, rate limits and refresh cost before
  choosing a schedule. Refresh the external index independently and
  recalculate locally from its cached snapshot on name-set changes.
  Version-only changes need no external refresh.

#### Reporting and integration

- [ ] Extend the existing offline [statistics generator](../../../bin/bucket-statistics.py)
  and [shared badge renderer](../../../bin/metric_badge.py), keeping network
  discovery outside the offline calculation. Prefer a separate index
  producer and reuse the existing statistics publication workflow rather
  than adding a redundant badge-only workflow.
- [ ] Propose `misc/metrics/unique.json`, `unique.svg` and
  `unique-manifests.json` (or an equivalent extension of the existing
  statistics schema). Record local and external snapshot identifiers,
  total, unique, shared, percentage, category breakdown, discovered,
  indexed, failed and stale bucket counts, coverage policy and timestamps.
  Keep aliases and metapackages distinguishable where classification is
  reliable; otherwise report the existing combined dependency-only class.
- [ ] Publish a sorted list of original unique names and a report explaining
  scope. An incomplete external snapshot can overstate uniqueness.
  Preserve the last successful result with an explicit stale indication,
  or display unknown if no usable snapshot exists. Never present a
  partial result as complete or imply coverage of every existing bucket.
  A complete run means complete within the declared discovery scope only.
- [ ] Provide offline fixtures and a `--dry-run` or `--plan-only` mode
  without publication. Keep CI changes disabled until review; validate
  generated image URLs using the existing Adblock check before activation.

#### Acceptance criteria

- [ ] Test case-insensitive matches, absent names, named variants, aliases,
  metapackages, retired manifests, local repository exclusion, duplicate
  and divergent forks, root-layout buckets, truncated trees, failed and
  stale sources, empty denominators and deterministic output.
- [ ] Verify unique + shared = active manifest count for a valid snapshot;
  verify that adding or removing a name in another bucket changes the
  result without a local version change.
- [ ] Verify stable output for identical inputs, no publication loops,
  bounded API usage and explicit unknown/stale badge states. Document
  the final semantics in [Automation](../../automation.md) before enabling
  publication.
