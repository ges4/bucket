# Package quality and availability checks

Planned work migrated from the [bucket TODO](../../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

- [ ] **Dependencies** (`dependencies.yml`): validate dependency names, qualified external buckets and architecture applicability; detect cycles and missing targets; handle aliases, optional suggestions and intentionally external dependencies.
- [ ] **Documentation**: check that manifest names, package pages, README entries, aliases, install commands and local links agree; exclude documented special cases. Detect missing pages and stale references.
- [ ] **Icons**: check expected UniGetUI icon names, PNG dimensions, image validity and the source/licence records in [Icons and screenshots](../../icons.md); account for aliases and intentional upstream icons. Keep Adblock URL checks separate.
- [ ] **Mirrors** (`mirrors.yml`): verify availability, expected content and hashes of configured mirrors against the original manifest; distinguish temporary unavailability and geo-specific behaviour from mismatches. Do not accept changed hashes automatically.
- [ ] **Archive Integrity**: verify archive readability, expected extraction layout and safe paths; cap decompression, nesting, file counts and resource usage. Reuse downloads from hash/signature/scanner jobs when safe rather than downloading everything repeatedly.
