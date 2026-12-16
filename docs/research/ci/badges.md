# Package and repository badges

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Per-package badges

- [ ] **Manifest pages**: add a consistent, compact row of badges to every package page in `docs/packages/`, including aliases, using the shared `bin/metric_badge.py` renderer. Derive the page mapping from actual manifests and documentation; cover new packages automatically and keep generated sections idempotent.
  - [ ] Show the packaged version, Checkver/Autoupdate configuration, Excavator tier, supported architectures and licence where applicable. Distinguish aliases and dependency-only bundles from real applications; link to their target packages instead of treating dummy downloads as application files.
  - [ ] Add package-specific VirusTotal coverage and other individual check results as their reports become available. Link badges to the underlying package, hash or report; distinguish unknown, stale, skipped, not applicable and failed results. Do not copy repository-wide workflow success to individual packages.
  - [ ] Reuse cached results and the common statistics pipeline, avoid API calls just to render badges, validate generated links and image URLs (Adblock), and document the layout and semantics.

### Standard GitHub badges and presentation

- [ ] **Repository metadata**: consider dynamic Shields.io badges for License (Unlicense, bucket-owned files only), Stars, Forks, Contributors, Last commit, Issues, Pull requests, Repo size and Created. Verify that each endpoint works and links to the relevant repository page; use a static creation date only if verified and no suitable dynamic endpoint exists.
- [ ] **README layout**: keep the existing Scoop and UniGetUI install badges and workflow badges, group new badges by automation, security, quality and statistics/architectures/licence. Link each check to its report or workflow. Prefer a compact header and put detailed or less useful metrics in a dedicated section or documentation. Do not use mock scores, coverage percentages or passing badges as real results; pending, stale, skipped and failed checks must remain distinguishable.
- [ ] **Shared workflow design**: choose event triggers and cadences by cost and risk, reuse verified downloads and hash-keyed results, use least-privilege permissions and isolated runners, publish actionable summaries and bounded-retention artifacts. Separate infrastructure failures from package findings, document exceptions and review findings before changing manifests. Check any new badge image URLs with the existing Adblock checker; document the workflows and badge semantics in [Automation](../../automation.md). No individual check or aggregate badge is a guarantee of software safety.
