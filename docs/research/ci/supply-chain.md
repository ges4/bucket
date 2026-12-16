# Supply-chain checks

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

- [ ] **OSV / Vulnerabilities** (`vulnerabilities.yml`): map each package and exact version to a reliable upstream identity and query OSV (and other suitable advisory sources where OSV has no coverage). Handle Windows software, forks, bundled dependencies and aliases explicitly; report known findings, unknown identities and unsupported ecosystems separately. Never equate zero returned advisories with absence of vulnerabilities.
- [ ] **ClamAV** (`clamav.yml`): scan downloads and safely extracted contents using current signatures; report signature database age, detection, skipped files and scan errors. Cache results by SHA-256 and scanner/signature version; establish bandwidth and archive limits and false-positive review.
- [ ] **Secrets** (`secrets.yml`): run Gitleaks or equivalent against repository changes and periodically against history; redact findings and avoid exposing any secret in reports or artifacts.
- [ ] **OpenSSF Scorecard** (`scorecard.yml`): evaluate repository development and security practices, publish the actual score and link to findings. Check current integration requirements and permissions; do not present this as a score of the packaged binaries.
- [ ] **Script Analysis** (`script-analysis.yml`): run PSScriptAnalyzer on repository PowerShell scripts and parsed PowerShell hooks in manifests (`pre_install`, `post_install`, installers, uninstallers, `checkver.script`, etc.). Add rules for risky patterns and document reviewed exceptions; do not run the hooks merely to analyse them.
- [ ] **YARA** (`yara.yml` or shared scan workflow): use a maintained, licensed rule set to scan files, with versioned rules, safe archive handling and per-hash caching. Triage matches rather than declaring every match malicious.
