# Checking upstream archives

[Upstream archives](https://github.com/ges4/bucket/actions/workflows/upstream-archives.yml) checks the GitHub REST API's `archived` boolean for the repositories associated with the manifests in `bucket/`. It runs daily at 01:35 UTC, on pushes to `main` that change the checker or its configuration, and by hand. It uses the workflow's read-only `GITHUB_TOKEN` and does not change manifests, tiers, issues or Git history.

It checks `homepage` and the GitHub references in `checkver` first. If neither identifies an external GitHub repository, it falls back to top-level and architecture-specific download URLs. References are deduplicated case-insensitively, with one lookup per distinct repository. The report lists each package and the manifest fields that supplied the reference. If several repositories are identified, each is reported separately. The bucket's own repository is ignored; aliases pointing only to it and packages without an identifiable GitHub source are counted separately. Arbitrary PowerShell hooks, license URLs, external websites, and non-GitHub forges are not searched.

| Status | Meaning |
|---|---|
| `not_archived` | GitHub explicitly returned `archived: false`; not evidence that development is active. |
| `archived` | GitHub explicitly returned `archived: true`; review the package's upstream and maintenance status. |
| `unknown` | An API, network or response error prevented confirmation. A 404 is not proof of archiving. |

The Actions summary shows archived and unknown findings and stale acknowledgements. The `upstream-archives` artifact contains a timestamped JSON report of all results and the names of manifests without an identifiable source (14-day retention). An unacknowledged archive, unknown status, or stale acknowledgement makes the run fail so the maintainer can investigate. The first full run may find existing archived repositories as well as recently archived ones. A download-only repository may be a distributor or mirror rather than the project's source; confirm its role before taking action.

After reviewing an archived source, add its lowercase `owner/repo` to the corresponding manifest-name array in [`bin/upstream-archive-acknowledged.json`](../bin/upstream-archive-acknowledged.json). Impactor's known upstream (`claration/impactor`) is already recorded. Acknowledged sources are still checked and reported; if GitHub reports that one is no longer archived, remove its acknowledgement. This list records review of the archive flag, not end-of-life status. Independently decide whether to add an EOL entry to `update-tiers.json`, update package notes, or retire a manifest. Do not retire a package solely because one associated repository was archived.

## Running by hand

```powershell
gh workflow run upstream-archives.yml -R ges4/bucket
gh workflow run upstream-archives.yml -R ges4/bucket -f app=Impactor
```

The optional `app` input accepts a manifest name or a wildcard, case-insensitively. A pattern matching no manifest fails explicitly. Locally, run from the bucket root with Python 3.9 or later and an authenticated GitHub CLI (the CLI is used only to obtain a token):

```powershell
python bin/test-upstream-archives.py
$env:GH_TOKEN = gh auth token
python bin/check-upstream-archives.py --app Impactor
Remove-Item Env:GH_TOKEN
```

[Back to automation](automation.md)
