# VirusTotal reporting and durable storage

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

- [ ] **Improve VirusTotal reporting**: cache lookups by SHA-256 with report dates and a refresh policy; prioritise new and changed hashes to stay within the public API quota. Reuse shared hashes; do not upload files or request new scans automatically. Distinguish detections, no report, errors, incomplete and unchecked results. Publish coverage separately from workflow status (see Statistics below).
  - [ ] **Persistent VirusTotal storage**: consider an independent `virustotal-data` branch in the same repository as the durable source of truth, keeping GitHub Actions Cache as a disposable fast layer. The current SHA-256 cache and new-hash priority are implemented and tested across independent runs; cache eviction must not force a full re-query. Proposed layout: `reports.json` for current results, `quota.json` for shared API request accounting, `history/YYYY-MM.jsonl` for changes in report verdicts, and `README.md` for the data format. Restore from durable storage on cache miss; persist successful lookups even on partial failures. Coordinate writes and quota accounting across manual runs and any future Excavator tier integration. Keep credentials and binaries out of storage, use narrowly scoped write permissions, avoid workflow loops, and define history retention and repository growth limits. Before implementation, verify VirusTotal's terms for retaining and publicly redistributing report data; use private storage or minimise retained data if required. Evaluate a separate repository or external object/database storage if a public Git branch is unsuitable. No branch or storage migration yet.

Related opt-in experiment: [VirusTotal batch scanning](../virustotal-batch-scanning.md).
