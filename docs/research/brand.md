# Bucket branding and forkability

Research on 14 Dec 2026 against [`ges4/bucket` at `4bdd46e`](https://github.com/ges4/bucket/tree/4bdd46eed5534256e8c18f43f3be610a65ec1470). This is a staged design, not an implemented migration.

## Motivation

[MeshChatX's brand.json](https://github.com/Quad4-Software/MeshChatX/blob/master/brand.json) centralizes product identity. Its [forking guide](https://github.com/Quad4-Software/MeshChatX/blob/master/FORKING.md) separates derived runtime values, literal surfaces checked for drift, and material that must not be renamed. Adopt that distinction, not its application-specific fields (container images, app IDs, signing contacts).

The root [`brand.json`](../../brand.json) is public project metadata. [`brand.schema.json`](../../brand.schema.json) uses [JSON Schema Draft 2020-12](https://json-schema.org/draft/2020-12/), closed objects and an explicit schema version. `repository` is canonical identity, `upstream` is optional ancestry, and `presskit` identifies a separate branding repository. The current bucket has no `upstream` field; this is not a claim about GitHub fork metadata. `name` is the recommended Scoop registration name, not the name every user installed under. The display name is `Gesugao-san's Scoop Bucket`. Independent homepage is optional; do not duplicate derived URLs. GitHub.com is the only supported host in v1. The schema validates structure, not network ownership or trust. Validate Git refs separately; schema patterns are deliberately not a replacement for Git's rules.

## Observed integration surfaces

| File | Existing evidence | Proposed treatment |
|---|---|---|
| [README.md](../../README.md) | Repository URLs, Actions badges, `gesu` install commands, `ges4/presskit` badges | Generate only marked owned regions; prefer relative documentation links. Leave credits and external sources intact. |
| [bin/add-unigetui-links.py](../../bin/add-unigetui-links.py) | `BUCKET = "gesu"` | Read recommended name for generated package-page links; test custom names. |
| [bin/check-adblock.py](../../bin/check-adblock.py) | `OWNER_REPO = "ges4/bucket"`, generated GitHub and raw URLs using `BRANCH` | Use actual checkout/CI context when checking the executing fork; allow explicit canonical checks. Keep upstream filter URLs unchanged. |
| [bin/bucket-statistics.py](../../bin/bucket-statistics.py) | `DUMMY` matches pinned `ges4/bucket` LICENSE URLs; used to recognize aliases | Preserve historical origins; recognize aliases via validated structural policy plus approved pinned origins. Do not silently reclassify aliases after rebranding. |
| [bin/auto-pr.ps1](../../bin/auto-pr.ps1) | Default `ges4/bucket:main` | Keep explicit `-Upstream` override; define safe default based on declared upstream/canonical intent; require explicit destination for writes on mismatches. |
| [bin/Export-InstalledApps.ps1](../../bin/Export-InstalledApps.ps1) | Download-and-run command and project link in help | Keep standalone script usable without brand.json; generate/check documentation literals rather than fetching brand at runtime. |
| [statistics.yml](../../.github/workflows/statistics.yml), [vt-get.yml](../../.github/workflows/vt-get.yml) | `refs/heads/main` guards; statistics already compares repository context | Use actual default branch for intended fork-safe jobs; preserve permission, event and same-repository guards. Review scheduled publishing separately. |
| [bucket/Python.json](../../bucket/Python.json) | `gesu/Python-3` dependency; canonical package page; pinned LICENSE download and SHA256 | Keep valid literal manifests. Treat dependency source changes as migration, not search-and-replace. Never update pinned URLs and hashes blindly. |
| [skills/scoop-bucket-add/SKILL.md](../../skills/scoop-bucket-add/SKILL.md) and [docs/conventions.md](../conventions.md) | Canonical bucket references, naming and alias rules | Point maintainers to brand metadata; preserve policy, author attribution and historical examples. |

This is a representative static audit, not a complete occurrence inventory. The recursive repository tree returned 1,474 paths without truncation; only the named files were inspected in detail. A full local inventory is still needed.

## Identity and trust boundaries

- Canonical identity comes from the checked-out brand file; derive canonical GitHub web/clone/API/raw URLs in one helper. Do not assume GitHub Pages is enabled or a custom domain exists.
- Runtime repository and ref come from [GitHub Actions contexts](https://docs.github.com/en/actions/reference/workflows-and-actions/contexts) or explicit local Git remote selection. A fork may have an unchanged brand file; report drift rather than redirecting writes. Treat pull-request content as untrusted. Never let a PR-controlled brand file grant permissions, choose a secret destination, or override workflow trust checks.
- [Scoop buckets](https://github.com/ScoopInstaller/Scoop/wiki/Buckets) have a locally chosen registration name. [Manifest dependencies](https://github.com/ScoopInstaller/Scoop/wiki/Dependencies) are literal package identifiers. Do not assume Scoop interpolates brand variables; preserve compatibility for installed users. A renamed dependency prefix requires a separately planned migration and tests.
- Upstream vendor URLs, third-party mirrors, signatures, hashes, pinned archive URLs, licenses, historical changelog/credits, AI co-authorship and security policy are not branding strings. Keep the separately maintained presskit explicit; do not assume the bucket owner owns a forked copy of it.
- Do not store tokens, signing keys, credentials, permissions or policy allowlists in brand.json. Validate all derived destinations before publishing. No automatic global replacements.

## Implementation plan

1. Adopt the two root files; validate locally with Python `jsonschema` Draft202012Validator (explicit schema path, format checker) and test malformed input, missing fields, wrong version and a fork. Keep the metadata inert until integration is reviewed.
2. Inventory literal occurrences using `git grep -n -I -e 'ges4/bucket' -e 'gesu/' -e 'ges4/presskit' -e 'refs/heads/main'`. Classify as derived, canonical, execution, upstream, historical, immutable or security-sensitive. Keep the list reviewable.
3. Add a shared loader and URL derivation contract for Python and PowerShell, with parity tests. Validate branch via `git check-ref-format --branch`; validate resolved endpoints and compare actual remotes only when appropriate. No network access should be required for schema validation.
4. Add `bin/Check-Brand.ps1` and/or a Python checker with read-only, scoped drift output; add deterministic `Sync-Brand` with dry-run default and explicitly approved generated regions. Test idempotence; avoid editing Scoop manifests automatically.
5. Migrate read-only generators first, then review each workflow independently. Add CI schema/drift validation with least privileges, including fork/PR tests and protected write destinations. Document `FORKING.md`, required variables and manual steps, including custom local bucket names and pinned aliases.
6. Run existing statistics, alias, custom download and Scoop tests; verify UniGetUI links, ad-block checks, Windows and GitHub Actions behavior. Do not treat static validation as runtime validation.

## Validation and limitations

The schema and instance were validated offline using Python jsonschema: meta-schema, original instance, a sample fork, and negative cases. The final validation also checked Git branch names. No scripts or workflows were migrated or executed; no network endpoint or GitHub Pages deployment was tested. Full inventory, Windows checks and CI integration are pending.

## Remaining tasks

### Centralized brand metadata and forkability

Requested on 14 Dec 2026, inspired by [MeshChatX's brand.json](https://github.com/Quad4-Software/MeshChatX/blob/master/brand.json) and [FORKING.md](https://github.com/Quad4-Software/MeshChatX/blob/master/FORKING.md). Root [`brand.json`](../../brand.json) and [`brand.schema.json`](../../brand.schema.json) (JSON Schema Draft 2020-12, schema version 1) are in place. Use a canonical GitHub repository object (host, owner, name, default branch), recommended Scoop bucket name, display name, optional upstream and separate presskit repository. Derive URLs rather than duplicate them; actual checkout/Actions identity is separate.

- [x] **Adopt brand metadata and research**: added both root files and [research](brand.md), linked the research index, and validated the instance, meta-schema, sample fork, negative cases and Git branch names offline. Runtime integration remains pending.
- [ ] **Inventory and classify**: audit `ges4/bucket`, `gesu/`, `ges4/presskit` and `refs/heads/main` occurrences; distinguish canonical, executing repository, upstream, historical, immutable and security-sensitive values. Review README/docs, skill, scripts and workflows without global replacement.
- [ ] **Shared loader and read-only integrations**: migrate `bin/add-unigetui-links.py`, `bin/check-adblock.py` and generated README/badge regions. `bin/bucket-statistics.py` recognizes aliases by pinned LICENSE URLs: preserve historical origins and classification. Keep standalone `bin/Export-InstalledApps.ps1` usable without the metadata file.
- [ ] **Fork-safe automation**: review `bin/auto-pr.ps1`, `statistics.yml`, `vt-get.yml` and other workflow guards. Use GitHub Actions runtime context for actual repository/default branch; do not allow PR-controlled branding to redirect writes, secrets or permissions. Preserve explicit upstream overrides and same-repository checks.
- [ ] **Drift check, sync and documentation**: add schema validation, `Check-Brand` read-only checker, deterministic dry-run-first `Sync-Brand` for approved generated regions, CI and `FORKING.md`. Test idempotence, sample fork, Git ref validity, custom bucket name, alias statistics, existing Scoop wrappers and Windows behavior. Never change third-party URLs, pinned artifacts/hashes, licenses, authorship, trust policies or dependency prefixes blindly. A Scoop bucket rename needs a separately reviewed migration.

References: [JSON Schema 2020-12](https://json-schema.org/draft/2020-12/), [GitHub Actions contexts](https://docs.github.com/en/actions/reference/workflows-and-actions/contexts), [Scoop buckets](https://github.com/ScoopInstaller/Scoop/wiki/Buckets), [Scoop dependencies](https://github.com/ScoopInstaller/Scoop/wiki/Dependencies). The research is a representative static audit, not a complete repository-wide occurrence inventory or runtime test.
