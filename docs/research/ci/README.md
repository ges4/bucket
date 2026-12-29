# CI architecture and implementation roadmap

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Bucket automation and README badges

Planned on 12 Dec 2026. Extend the existing CI, Excavator (4h, 1d, 1mo), TLS, Hashes, Adblock and VirusTotal checks (see [Automation](../../automation.md)). These are proposals, not implemented checks or measured results.

### Implementation order

Proposed sequence (12 Dec 2026); the effort estimates are relative, not calendar deadlines. Start with Renovate so that it can maintain the dependencies of subsequent workflows.

| Phase | Order | Task | Effort |
|---|---:|---|---|
| 1. Foundation | 1 | Renovate | Low |
| | 2 | Statistics and reusable badge generation | Low |
| | 3 | Links | Low |
| | 4 | Dependencies | Low |
| 2. Security | 5 | Authenticode | Medium |
| | 6 | Secrets / Gitleaks | Low |
| | 7 | VirusTotal caching and coverage | Medium |
| | 8 | Script Analysis | Medium |
| | 9 | OpenSSF Scorecard | Medium |
| | 10 | OSV / vulnerability checks | High |
| | 11 | ClamAV | Medium |
| | 12 | YARA | Medium |
| 3. Quality | 13 | Install, Uninstall and Update | High |
| | 14 | Archive Integrity | To estimate |
| | 15 | Mirrors | Medium |
| | 16 | Documentation and Icons | To estimate |
| 4. Integration | 17 | Shared results cache, reports and badge integration | To estimate |

```mermaid
flowchart TD
    P1["1. Foundation<br/>Renovate → Statistics → Links → Dependencies"]
    P2["2. Security<br/>Signatures, secrets, VirusTotal, scripts,<br/>Scorecard, OSV, ClamAV, YARA"]
    P3["3. Quality<br/>Install, uninstall, update,<br/>archives, mirrors, docs, icons"]
    P4["4. Integration<br/>Shared cache, reports and badges"]
    P1 --> P2 --> P3 --> P4
```
### Proposed automation architecture

The diagram is a target design, not an assertion that all of these checks are implemented. The roadmap above is an implementation sequence, not a workflow execution dependency graph.

```mermaid
flowchart TD
    R["Renovate"]
    E["Excavator"]
    M["Repository / manifests"]
    S["Security"]
    A["Availability"]
    Q["Quality"]
    C["Shared check results cache"]
    T["Statistics and reports"]
    B["README · Badges · Issues"]

    R -->|Infrastructure dependencies| M
    E -->|Scoop package updates| M
    M --> S
    M --> A
    M --> Q
    S --> T
    A --> T
    Q --> T
    C <--> S
    C <--> Q
    T --> B
```

## Work plans

- [CI email alerts and incident recovery](email-alerts.md)
- [Shared check results cache](shared-cache.md)
- [Renovate integration](renovate.md)
- [Authenticode checks](authenticode.md)
- [Supply-chain checks](supply-chain.md)
- [VirusTotal reporting and durable storage](virustotal.md)
- [Link validation](links.md)
- [Package lifecycle checks](package-lifecycle.md)
- [Package quality and availability checks](package-quality.md)
- [Bucket statistics](statistics.md)
- [Package and repository badges](badges.md)
