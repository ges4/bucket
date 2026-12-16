# Link validation

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Package quality and availability

- [ ] **Links** (`links.yml`): check HTTP status, redirects, expected content type and obvious error pages for manifest and documentation URLs. Use HEAD only when supported, otherwise a bounded GET; retry transient failures and rate limits. Distinguish download/checkver failures from informational homepage failures and regional/network restrictions. Complements TLS, which only checks the handshake.
