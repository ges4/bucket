# Shared check results cache

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

Reuse verified downloads and results across Hashes, Authenticode, VirusTotal, ClamAV, YARA and archive checks where appropriate. Key file-based results by SHA-256 plus checker version, rules/signature database version and relevant policy or freshness metadata; a cached result is not necessarily still valid. Keep URL and TLS checks keyed by their own inputs and expiry. Introduce the statistics format early, then integrate the shared cache and reporting as checks are implemented. Do not execute untrusted binaries in a shared scanning environment or share privileged runner state with installation tests.

## GitHub release metadata snapshots

### Evidence (23 December 2026)

The [failed Frequent Excavator run](https://github.com/ges4/bucket/actions/runs/51413828142/job/158864619161) checked 585 manifests. The initial authenticated API quota showed 5,000 remaining requests, but many Launcher variants subsequently returned HTTP 403 (rate limit exceeded) or 429. This is consistent with burst throttling or unauthenticated requests; the logs alone do not establish which limit applied to each request.

The bucket contains 103 independent [Launcher firmware packages](../../packages/launcher-all.md), one aggregate metapackage and a separate alias. For example, [Launcher-lilygo-t-deck](../../../bucket/Launcher-lilygo-t-deck.json) reads the same [latest release endpoint](https://api.github.com/repos/bmorcelli/Launcher/releases/latest) as the other firmware variants, and retrieves the release digest again by tag during autoupdate.

Inspection of [Scoop checkver](https://github.com/ScoopInstaller/Scoop/blob/master/bin/checkver.ps1) shows that its initial downloads are started asynchronously before manifest scripts run. [Autoupdate](https://github.com/ScoopInstaller/Scoop/blob/master/lib/autoupdate.ps1) performs separate hash requests. A sleep or cache inside a checkver script alone cannot prevent that initial request burst. A plain checkver.url targeting the API does not necessarily receive the same authentication as checkver.github. The bucket's [hash policy](../../automation.md#checking-hashes) also forces upstream-digest checks on every applicable Excavator run.

### Proposed design

A release snapshot is a single fresh metadata response for a repository and release selector, shared only within one maintenance run. It contains the tag, release identity, asset names, download URLs and upstream SHA-256 digests, not firmware bytes. No persistent cache, additional public mirror, or new credential is needed for the initial implementation.

- Key snapshots by canonical upstream repository, endpoint/selector and authentication context. Never share credentials or private responses across trust boundaries.
- Coalesce identical requests; use existing authenticated GitHub access for public release metadata, bounded concurrency and bounded retries that respect Retry-After and rate-limit reset information. Do not retry permanent authorization failures blindly.
- Validate the response before use. Reject draft or unexpected release channels, ambiguous/missing assets, unexpected download hosts or paths, malformed versions and absent/invalid SHA-256 digests.
- For each package, match the exact expected asset name and URL, compare versions numerically, reject downgrades and detect changed digests even when the version is unchanged. Do not infer a digest from another asset. Missing metadata must not become a successful update.
- Use only a fresh snapshot; a failed fetch is an error, not permission to silently use an old snapshot. Report each affected package through the existing CHECKVER_FAILURES mechanism.
- Retain separate manifests, existing metapackage/alias and native Scoop local checkver/autoupdate behavior. No device is flashed by maintenance.
- Discard the snapshot after the run. Report request counts, cache hits, skipped packages and changed hashes without leaking credentials.

For 103 firmware manifests in one tier, the theoretical version-plus-forced-hash request count is 206 versus one successful latest-release request, excluding retries, pagination, other repositories and any distinct tag lookups. Actual savings and wall-clock time have not been measured.

### Excavator integration alternatives

1. **Initial Launcher group handler:** run after tier selection and before the stock Excavator action; process only matching visible manifests, update version/URL/hash together, and exclude handled packages from the stock pass even when their upstream check fails. Preserve sparse-checkout semantics, explicit force input, checksum history, failure summary, and unrelated successful updates. Stage and publish manifest and checksum changes consistently; do not let an intermediate failure leave an inconsistent SHA256SUMS index. No workflow changes have been made.
2. **General shared metadata layer:** extend the mechanism to other repositories only after identifying equivalent endpoints, release channels and hash policies. Investigate integration upstream in Scoop/GithubActions rather than maintaining an unreviewed patch to downloaded Scoop code. Keep a safe fallback for ordinary local maintainer commands.

### Snapshot implementation checklist

- [ ] Inventory and validate all Launcher manifest patterns and assets, including case-sensitive filenames.
- [ ] Implement a read-only plan/dry-run mode and a shared release fetcher with explicit validation and retry behavior.
- [ ] Implement group updates and tier-aware exclusion from the stock pass, with checksum-index consistency and safe handling of concurrent branch changes.
- [ ] Add offline regression tests for one-fetch behavior, new/same/older versions, changed hashes, missing/duplicate assets, missing digests, malformed responses, HTTP 403/429 and partial failure. Confirm unrelated manifests remain unchanged.
- [ ] Run PowerShell/Scoop tests and a scratch-checkout integration test, then compare actual API request counts and verify both Frequent and Daily workflows.
- [ ] Document operational behavior and any new configuration in the applicable automation and environment-variable documentation.
- [ ] Evaluate other repeated release endpoints and a general upstream integration after the Launcher pilot.

Status: source and failure-log inspection complete; implementation, PowerShell execution, integration and live performance measurements remain outstanding. This proposal is distinct from the persistent file/security-result cache above.

### Read-only pilot (23 December 2026)

The [planner](launcher-snapshot/launcher_snapshot.py) and [offline tests](launcher-snapshot/test_launcher_snapshot.py) are available as a research prototype. From the repository root:

```powershell
python docs/research/ci/launcher-snapshot/launcher_snapshot.py bucket
python -m unittest discover -s docs/research/ci/launcher-snapshot -v
```

The planner makes a single latest-release metadata request, optionally using the existing `GITHUB_TOKEN` environment variable, and emits a JSON plan. It does not write manifests, download firmware, or push anything. It derives the asset filename from the current manifest URL, preserving case, underscores and hyphens. The ten synthetic regression tests passed locally. Full live validation against all 103 manifests, bounded retries for rate limiting, application of the plan, checksum-index updates and tier-aware Excavator integration remain outstanding. The production workflows are unchanged.

### Production integration (23 December 2026)

The production [handler](../../../bin/launcher_snapshot.py) and [tests](../../../bin/test_launcher_snapshot.py) extend the read-only pilot with bounded retries, an explicit CI apply mode, a single commit for changed manifests and both checksum files, and additional sparse-checkout exclusion before standard Excavator. The monthly EOL path consumes the same planner without writing firmware manifests. Twenty local synthetic and Git sparse-checkout tests passed. Windows PowerShell, full live manifest inventory, scheduled workflow execution and measured request reduction remain to be verified. No manual workflow dispatch was performed.
