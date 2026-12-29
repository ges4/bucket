# CI email alerts and incident recovery

Proposed on 29 December 2026. This plan covers monitoring for [bucket automation](../../automation.md). Delivery stays disabled until a controlled mail test passes.

## Signals and severity

Start with Excavator, Hashes and VirusTotal. Track workflow execution separately from findings inside a report. A successful job can still report incomplete coverage.

| Source | Condition | Default severity |
|---|---|---|
| Excavator 4h, 1d, 1mo | Update failed or required checks were skipped | High for failure, Warning for omissions |
| Hashes | Downloaded content differs from the manifest SHA256 | Critical |
| vt-get | Lookup errors, missing required results or incomplete tier | Warning |
| vt-get | New detection for a package hash | High, pending review |
| vt-add | Submission failed | Warning |
| VT coverage | Coverage fell below an agreed threshold for the same scope | Warning |
| CI, TLS | Test or TLS verification failed | High |
| Adblock, upstream archives, statistics | New block, newly archived upstream or statistics failure | Warning |
| Any monitored workflow | Timeout or otherwise unclassified failure | High |

A detection is a review signal. It does not establish that a file is malicious. Distinguish a missing VirusTotal report from a failed API request. Establish a baseline before enabling change alerts. Reserve Information for optional summaries and Disaster for a confirmed widespread outage observed independently.

## Collection and trust boundaries

Use a dedicated `.github/workflows/notify.yml` on the default branch. Subscribe to [workflow_run](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#workflow_run) with type `completed` and an explicit list of workflow names. Exclude the notifier itself. Verify workflow ID, source repository, head repository, main branch and event against an allowlist. Exclude pull requests and forks. Confirm the origin of chained runs before processing them.

Use authenticated GitHub API calls to read the exact run attempt, jobs, failed steps and reports. The [vt-get workflow](../../../.github/workflows/vt-get.yml) uploads `virustotal-results.json` as `virustotal-results` when available. Align its fields with the [VirusTotal reporting plan](virustotal.md). Define versioned summaries for missing signals before enabling those rules. If evidence is unavailable, report the observed failure and mark the cause unknown.

Run only trusted notifier code. Treat artifacts as untrusted data. Limit sizes, validate schemas and reject unexpected paths. Never execute artifact content or interpolate it into shell commands. Restrict run and report links to trusted destinations. Use read-only Actions and contents access for collection. Isolate state writes and SMTP credentials in separate jobs. Pin external actions by commit SHA.

## Incident lifecycle

1. Key each condition by repository, branch, workflow, check and scope. Include tier, package, architecture and hash when relevant. Assign a stable incident ID on first occurrence. Deduplicate deliveries by run ID, attempt and condition.
2. Send PROBLEM immediately. Count repeated failures silently. Send an update for a changed confirmed cause or increased severity. Group related findings from one run into a single message.
3. Send REMINDER after 24 hours and at most once per subsequent 24 hours while open. Use a scheduled sweep for infrequent jobs. Include the last observation time so stale evidence is clear.
4. Send RESOLVED once a newer equivalent check positively verifies recovery. A partial scan, unrelated tier, missing report, cancellation or older completion cannot resolve an incident. Require explicit review for superseded hashes. Ignore manual cancellation by default.
5. Keep minimal state on a proposed separate `monitoring-state` branch. Store IDs, normalized condition keys, counters, timestamps and pending delivery metadata. Exclude addresses, raw logs, secrets and message bodies. Use conditional writes and retry conflicts after reloading state. Prevent state commits from triggering monitored jobs.
6. Retry transient SMTP failures with bounded backoff. Record acceptance only after SMTP confirmation. Reuse a stable Message-ID on retry. A crash after acceptance can still produce a duplicate. Surface delivery failures in the job summary and use independent monitoring for notifier outages or missed schedules.

## Email examples

All names, counts, errors and times below are illustrative. Render both plain text and accessible HTML. Use text labels alongside severity colors. Include validated run, job and report links where available. Remove secrets, escape HTML, reject header line breaks and omit raw log attachments. Display UTC by default.

### Workflow failure

```text
From: Bucket Monitoring <monitoring@example.com>
Subject: [HIGH] [ges4/bucket] Excavator 4h — Workflow failed

PROBLEM | HIGH | INC-20261229-0001
Automatic package updates failed during the Excavate step.

Started       2026-12-29 12:24:17 UTC
Repository    ges4/bucket
Branch        main
Workflow      Excavator 4h
Job / step    excavate / Excavate
Trigger       schedule
Run time      00:12:34
Failures      1

Error         HTTP 403 — GitHub API rate limit exceeded.
Impact        Some manifests may still reference older releases.
Action        Check the authenticated API quota and review the failed step.

View run      {{run_url}}
View job      {{job_url}}
```

### Incomplete report

```text
Subject: [WARNING] [ges4/bucket] vt-get — Frequent tier incomplete

PROBLEM | WARNING | INC-20261229-0002
VirusTotal results are unavailable for 31 of 1,248 hashes.

Observed      2026-12-29 14:42:08 UTC
Reports       1,217 of 1,248 (97.52%)
No report     18
Lookup errors 13

Error         HTTP 429 — VirusTotal request quota exceeded.
Impact        The current report does not cover all requested hashes.
Action        Review missing reports separately from rate-limited requests.

View report   {{report_url}}
View run      {{run_url}}
```

### Integrity incident

```text
Subject: [CRITICAL] [ges4/bucket] Hashes — SHA256 mismatch for ExamplePackage

PROBLEM | CRITICAL | INC-20261229-0003
The downloaded file differs from the checksum in the manifest.

Package       ExamplePackage 1.2.3 (64bit)
Expected      {{expected_sha256}}
Observed      {{observed_sha256}}

Action        Verify the upstream release and file provenance before
              changing the manifest checksum.

View manifest {{manifest_url}}
View run      {{run_url}}
```

### Reminder

```text
Subject: [REMINDER] [HIGH] [ges4/bucket] Excavator 4h — Open for 24 hours

REMINDER | HIGH | {{incident_id}}
Automatic package updates remain unavailable.

First failure {{started_utc}}
Last failure  {{last_failure_utc}}
Failures      {{failure_count}}
Latest run    {{run_url}}
```

### Recovery

```text
Subject: [RESOLVED] [ges4/bucket] Excavator 4h — Workflow recovered

RESOLVED | PREVIOUSLY HIGH | INC-20261229-0001
The latest Excavator 4h run completed all required checks.

Started       2026-12-29 12:24:17 UTC
Resolved      2026-12-29 16:31:42 UTC
Duration      4h 07m 25s
Failed runs   1

No further action is required.

Recovery run  {{run_url}}
Original run  {{original_run_url}}
```

## Configuration and implementation

Use Python standard library modules under `bin/monitoring/` for collection, classification, incident state, rendering and SMTP. Keep templates alongside the renderer and offline fixtures under `tests/monitoring/`.

| Setting | Proposed value |
|---|---|
| Actions secrets | `SMTP_USERNAME`, `SMTP_PASSWORD`, `SMTP_FROM`, `SMTP_RECIPIENTS` |
| SMTP variables | `SMTP_HOST` required, `SMTP_PORT=587`, `SMTP_SECURITY=starttls` |
| Delivery | `NOTIFY_ENABLED=false`, `NOTIFY_MIN_SEVERITY=warning` |
| Lifecycle | `NOTIFY_REMINDER_HOURS=24`, `NOTIFY_RECOVERY=true`, `NOTIFY_TIMEZONE=UTC` |

Require verified TLS before authentication. Fail closed if encryption or certificate validation fails. Send recovery only for previously notified incidents, regardless of the current severity filter.

## Remaining tasks

- [ ] Inventory workflow IDs, triggers, report schemas and tier boundaries. Define coverage thresholds and detection baselines.
- [ ] Implement classification and offline fixtures for success, failure, timeout, cancellation, missing reports and successful runs with findings.
- [ ] Implement state transitions and test duplicates, concurrent writes, out-of-order attempts, reminders and recovery across tiers.
- [ ] Render both email formats and test redaction, header injection, malformed artifacts and TLS failure.
- [ ] Integrate the allowlisted notifier with a dry run that previews synthetic messages without sending mail or changing live state.
- [ ] Verify delivery to a controlled recipient, test retry behavior and confirm one recovery per incident before enabling the initial workflows.
- [ ] Extend coverage to the remaining workflows and evaluate a daily health summary and an independent missed-run watchdog.
