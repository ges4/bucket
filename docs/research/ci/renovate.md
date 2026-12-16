# Renovate integration

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Renovate and infrastructure dependencies

- [ ] **Renovate** (top-three priority, alongside Authenticode and Links): extend the existing root [renovate.json](../../../renovate.json), which currently only extends `config:recommended`. The maintainer's Mend dashboard showed the Community (Free) plan and completed Renovate jobs on 12 Dec 2026; no second installation or duplicate configuration is needed. See [Renovate documentation](https://docs.renovatebot.com/) and the [Mend dashboard](https://developer.mend.io/github/ges4/bucket).
  - [ ] Review the detected managers and dependencies: GitHub Actions and reusable workflows first, then Python dependencies, Docker images and other infrastructure dependencies where present. Keep Scoop package versions under Excavator's control; explicitly exclude `bucket/**` and `deprecated/**` from Renovate (preserve any other needed ignore patterns).
  - [ ] Evaluate `helpers:pinGitHubActionDigests` and migrate third-party Actions to full commit SHAs with readable version comments. Verify the referenced releases and let Renovate propose future SHA/version updates. Review reusable workflows and local references separately.
  - [ ] Keep the Dependency Dashboard enabled; explicitly disable automerge initially, review proposed PRs and require CI before considering any narrow automerge policy. Decide grouping, schedules, major-update approval and PR limits to avoid notification noise. Validate the existing config and review Renovate's dry-run or actual discovery logs before applying changes.
  - [ ] Add a **Renovate** status/integration badge and a **Dependency Dashboard** link/badge; verify a supported official or custom endpoint rather than inventing a GitHub Actions status for the hosted service.
  - [ ] Extend the planned statistics with **Dependencies up to date**, **Actions pinned** (percentage of eligible external action/workflow references pinned to full SHAs), **Pending updates** (including dashboard-only updates, if accessible) and **Outdated actions** (count of eligible references with known updates). Link to the reports/dashboard, define denominators and timestamps, distinguish unknown/stale data, and never present completed Renovate jobs or zero open PRs as proof that all dependencies are current.
  - [ ] Document the division of responsibilities between Renovate and Excavator in [Automation](../../automation.md). Mend SAST, SCA and IaC engines were marked unavailable in the supplied dashboard; do not imply those security checks are enabled by Renovate. Keep the separately planned vulnerability, secret and script checks.
