# VirusTotal batch scanning via archive bundles

Research on 14 Dec 2026 against [`ges4/bucket` at `3ff4c46`](https://github.com/ges4/bucket/tree/3ff4c4639290ba4f68c9afebeda614e8ae6b1a44). Maintainer proposal: reduce redundant API requests by retrieving individual file reports through an archive's relationships. Documentation review and experimental design only; no live submission, quota measurement or implementation.

## Current bucket boundaries

[Automation](../automation.md#checking-virustotal) describes two distinct workflows:

- [vt-get](../../.github/workflows/vt-get.yml) and [check-virustotal.py](../../bin/check-virustotal.py): look up exact indexed SHA-256 hashes, deduplicate and cache results; public hash research is also lookup-only. Scheduled jobs must remain lookup-only.
- [vt-add](../../.github/workflows/vt-add.yml): manual main-branch submission of publicly shareable, verified manifest downloads, with offline preview and explicit `submit=true`. No automatic uploads or rescans. Only current indexed SHA-256 downloads qualify; custom payloads remain lookup-only. The existing limit is five unique files per run, with a default of one.

Preserve their shared concurrency group, quota reserve, request pacing, exact-hash validation, disclosure requirements and failure semantics. The experiment is not permission to increase throughput beyond the licensed limits.

## Documented API capabilities

- [bundled_files relationship](https://docs.virustotal.com/reference/file-object-bundled-files): `GET /api/v3/files/{sha256}/bundled_files` returns File objects and bundle context (including filename and size), with cursor pagination. The example contains per-file analysis statistics and results. A relationship is not a promise of complete, fresh independent analysis of every member. Verify public-key access, returned attributes, pagination and effective page size on this account.
- [Quota consumption](https://docs.virustotal.com/docs/quota-consumption): ordinarily one call consumes one request. The documented v3 exceptions include a new file upload and subsequent retrieval of that uploaded file's data or analysis; rescans consume quota. No documented exemption for bundled_files calls or their children. Do not assume batching is cheaper than individual uploads.
- [Public API restrictions](https://docs.virustotal.com/reference/public-vs-premium-api): 4 requests/minute, 500/day, non-commercial use and additional workflow restrictions. No account multiplication or quota bypass. Confirm permitted use, report storage/publication and whether synthetic bundles are acceptable before any live experiment; use a suitable licensed service if necessary.
- [File upload](https://docs.virustotal.com/reference/files-scan) and [large upload URL](https://docs.virustotal.com/reference/files-upload-url): existing submission size restrictions still apply. Use smaller experimental limits; no encrypted or nested synthetic archives.

## Proposed opt-in experiment

First evaluate already-existing public archive reports via the relationship endpoint, without submitting anything. Prefer the upstream archive if its relationship already exposes the required hashes. A separate manual submission experiment, only after maintainer approval and policy review, may use a few publicly redistributable, harmless, verified files. Do not submit confidential files, credentials, personal information, local installed files or licensed/gated binaries without explicit redistribution rights.

1. Establish an individual-lookup baseline and capture numeric quota usage before/after each stage using the existing quota endpoint. Record actual charged quota separately from HTTP requests, account for delayed counters and competing clients, and stop on rate limit or unavailable quota data.
2. Select at most 3-5 files for the pilot, deduplicate by SHA-256 and verify source bytes against the approved hashes. Exclude fresh cache hits. Keep total compressed and uncompressed bytes below a proposed 30 MiB pilot cap; reduce further if needed. No execution, extraction of untrusted archives or password protection.
3. If submission is justified and explicitly authorized, create a deterministic ZIP with sorted members, stable safe relative names and timestamps, fixed compression settings and no host metadata. Keep a local member-to-hash map. Verify archive integrity and rehash every member before submission. Record the bundle SHA-256 separately; never change a manifest hash.
4. Use the existing manual submission controls and conservative request budget. Do not retry an uncertain POST blindly. Check the bundle analysis after completion using a bounded manual follow-up, then retrieve all relationship pages within the same quota policy.
5. Match returned File objects by exact SHA-256, not filename. Compare each child's analysis date, engine counts, timeouts, failures, unsupported types and verdict with a direct report. Include already-known and previously unknown hashes when permitted. Test missing children, duplicate names, stale reports, incomplete attributes and partial pagination.
6. Record results with bundle provenance, separate retrieval/analysis timestamps, charged requests, elapsed time and individual-report completeness. Compare against direct lookups and (if authorized) individual submissions. Repeat only if useful and within the approved budget.

## Cost model and acceptance criteria

For N distinct uncached hashes, direct lookup costs N HTTP lookups. A bundle costs the required discovery/validation lookups, upload (if needed), analysis retrieval, relationship pages, and direct fallback lookups. For example, ten children on one page could reduce the relationship retrieval stage from ten requests to one; that is not the end-to-end saving. The upload exception may make individual submissions equally cheap or cheaper. Count all attempted calls conservatively until actual quota accounting is demonstrated. Do not create archives merely to exploit the new-file exemption.

Adopt only if measured charged quota or meaningful workload decreases without loss of individual report coverage or freshness and the use is permitted. Preserve existing per-hash status semantics: archive-level zero detections never implies that a member is clean; missing or stale reports remain unknown/incomplete under the existing policy. A child detection is not suppressed by an archive verdict. Never count the synthetic bundle as an indexed package or increase coverage for unmatched hashes.

## Possible integration, after validation

Keep `individual` as the default. Consider an explicit manual bundle mode in vt-add and an approved relationship lookup mode sharing the existing cache and budget helpers; no automatic submission, scan or fallback upload. Missing or inadequate child reports may fall back to bounded individual lookups. A future automatic *lookup-only* optimization could reuse known upstream archive relationships if tested and approved separately. Cache only validated child results under their own SHA-256 with provenance and the existing status/refresh rules; respect retention and redistribution terms.

Add offline fixtures for deterministic archive creation, exact-hash mapping, pagination, missing/duplicate children, stale/incomplete reports, detections, quota exhaustion, interrupted submissions, and no secret or binary leakage. Review the current scripts and workflows in detail before implementation; this note relies on the documented workflow contract.

## Status

Pending: account access to the relationship, page limits, extraction coverage, child analysis quality, actual quota cost, service-policy and redistribution review, live tests and implementation decision. No API key was used, no sample uploaded and no CI behavior changed in this research.

## Remaining tasks

- [ ] **VirusTotal archive bundle scanning (research)**: [design and pilot plan](virustotal-batch-scanning.md). First test lookup-only `bundled_files` on existing public archives; verify account access, pagination, exact child SHA-256 reports, completeness, analysis dates and actual charged quota against individual lookups. Review service terms and redistribution rights before any separately approved manual `vt-add` experiment with small deterministic ZIPs of verified public files. Preserve shared quota, cache, rate limits and coverage semantics; missing/incomplete child reports require individual lookups or remain unknown. No automated submissions, no archive verdict inherited by members, no implementation until savings and correctness are demonstrated.

Related reporting and storage work: [VirusTotal reporting](ci/virustotal.md).
