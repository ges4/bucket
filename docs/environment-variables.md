# Environment variables

This page is the central reference for bucket-specific environment variables and the main maintenance workflows. Ordinary installations do not require any `GESU_` variable. The three documented user switches below are optional. This is a maintained reference, not a generated inventory of every variable mentioned by every upstream program, manifest or script.

## Scope and reset

PowerShell's `$env:NAME = 'value'` changes the environment of the current process and its future child processes. In cmd, use `set NAME=value`. A running UniGetUI or terminal does not automatically inherit a change made in a different process. Do not set these switches permanently unless you understand their effects. Clear a PowerShell setting with `Remove-Item Env:NAME -ErrorAction SilentlyContinue`, or in cmd with `set NAME=`. Closing the shell also discards its process-local changes. Resetting a variable does not undo an installation or a previously saved package choice.

## User settings

Full unattended installation is the bucket's goal. Users must not need to set or modify these variables to perform a normal supported installation. Prefer automatic preparation and checks in `pre_install`, declarative dependencies and separate package variants. Existing optional overrides and runtime configuration are not required setup steps; they must never become mandatory for ordinary installation. See [Full unattended installation](conventions.md#full-unattended-installation).

| Variable | Accepted values | Unset/default | Consumer |
|---|---|---|---|
| [`GESU_ALLOW_EXISTING`](#gesu_allow_existing) | `1` enables the override; other values do not | Conflict checks remain enabled | Package-specific installation hooks and shared scripts |
| [`GESU_KAG_SOURCE`](#gesu_kag_source) | `steam`, `standalone` | Existing saved choice on update; otherwise detect Steam or ask | [King-Arthurs-Gold](packages/king-arthurs-gold.md) |
| [`GESU_GEOIP_MMDB`](#gesu_geoip_mmdb) | Database filename, absolute file path, `none` | `Country.mmdb` | [RealiTLScanner](packages/realitlscanner.md) launcher |

### GESU_ALLOW_EXISTING

Allows an existing-installation conflict to be overridden only where the package explicitly implements this switch. It is not a universal force flag and does not override all command, driver or service conflicts. Some packages adopt the old installation, which means a later Scoop uninstall can remove that copy; others merely permit coexistence, and may share user data, file associations, shims or services. Read the package's notes and [migration guide](migrating.md#taking-over-without-uninstalling) before enabling it. For packages without an override, resolve the conflict first.

PowerShell, for the current shell only:

```powershell
$env:GESU_ALLOW_EXISTING = '1'
# Run the intended installation, using -g and elevation where required.
Remove-Item Env:GESU_ALLOW_EXISTING
```

In cmd:

```bat
set GESU_ALLOW_EXISTING=1
REM Run the intended installation, then clear the override.
set GESU_ALLOW_EXISTING=
```

Do not enable it for every install. The list and distinction between adoption and coexistence live in the [migration guide](migrating.md#taking-over-without-uninstalling) and individual package pages; the actual current hook determines whether the override is supported. See [Conventions](conventions.md#programs-installed-outside-scoop).

### GESU_KAG_SOURCE

The [King-Arthurs-Gold manifest](../bucket/King-Arthurs-Gold.json) uses the explicit value before the saved choice. On update without the variable it reuses `source.txt` in the package's persisted data. A fresh install detects an existing Steam copy; without Steam it chooses standalone. Otherwise the prompt defaults to Steam after 30 seconds, or immediately if no console is available. The selected source is saved. Invalid values stop the installation.

```powershell
$env:GESU_KAG_SOURCE = 'standalone'
scoop install gesu/King-Arthurs-Gold
Remove-Item Env:GESU_KAG_SOURCE
```

Use `steam` instead for Steam installation. Clearing the variable does not erase `source.txt` or switch an installed copy.

### GESU_GEOIP_MMDB

The [RealiTLScanner launcher](../scripts/realitlscanner/RealiTLScanner.ps1) reads this variable when launched, not only on installation. A local `Country.mmdb` in the working directory takes precedence over the variable, even over `none`. Otherwise the launcher uses the selected filename from the Loyalsoldier-GeoIP package, an absolute path to a database file, or `Country.mmdb` by default. `none` disables the launcher's database selection; it does not override a local database. A missing explicitly selected database produces a warning and the scanner runs without GeoIP. The launcher caches the selected database as `Country.mmdb` under `%TEMP%` and preserves relative argument paths.

```powershell
$env:GESU_GEOIP_MMDB = 'Country-without-asn.mmdb'
realitlscanner -h
Remove-Item Env:GESU_GEOIP_MMDB
```

See the [package page](packages/realitlscanner.md) for database dependencies and scanner usage.

## Automation

These names belong to repository maintenance, not package installation. Prefer the documented workflow inputs and CLI parameters over setting internal environment variables directly. See [Automation](automation.md) for the full workflow contracts. Default values below refer to the current workflows, not to an arbitrary local invocation of their scripts.

### Credentials

| Name | Source and scope | Required/default | Consumer |
|---|---|---|---|
| `VIRUSTOTAL_API_KEY` | Repository Actions secret (or process environment for authorized local use) | Required for live API requests | [vt-get](../.github/workflows/vt-get.yml), [vt-add](../.github/workflows/vt-add.yml), [checker](../bin/check-virustotal.py) |
| `VIRUSTOTAL_USER_ID` | Optional repository Actions secret | If absent, the quota endpoint uses the existing API key as the account ID | VirusTotal quota checks |
| `GH_TOKEN`, `GITHUB_TOKEN` | Job environment, populated from `github.token` in the relevant workflows | One authenticated token is required for live API requests; supplied by Actions, permissions depend on the job | GitHub CLI and API operations, including Launcher snapshots, upstream archive checks and EVE-IPH watch |
| `SCOOP_GH_TOKEN` | Job environment populated from `github.token` | Required for authenticated Scoop maintenance (Scoop also accepts its `GH_TOKEN` config or `GH_TOKEN` / `GITHUB_TOKEN`); supplied by Actions | Scoop GitHub requests |

Never put credentials into manifests, example commands, commits, package notes or logs. Workflow mappings show variable names, not secret values. See [VirusTotal configuration](automation.md#checking-virustotal).

### Update and validation workflows

| Variable | Producer / default | Purpose |
|---|---|---|
| `CHECKVER_FAILURES` | 4-hour and daily Excavator; path in runner TEMP | Collect skipped checkver errors, then fail the reporting step; unset for ordinary local checks |
| `EXCAVATOR_START` | 4-hour and daily Excavator; starting HEAD SHA | Identify manifests changed by the run |
| `FORCE` | Excavator `force` input; empty by default | Extra comma-separated packages to rehash |
| `SPECIAL_SNOWFLAKES` | Generated package list plus `FORCE` | Forced hash/version checks through Excavator |
| `SKIP_UPDATED` | `1` in the relevant Excavator step | Skip already updated packages |
| `SCOOP_HOME` | Path to the CI checkout of Scoop core | Locate Scoop scripts for checks and tier maintenance |
| `DRY_RUN` | Monthly Excavator `dry_run` input; `false` | Preview tier work instead of applying it |
| `PROMOTED` | Monthly tier step output | Packages moved back to Daily; triggers the daily workflow when appropriate |
| `APPS` | Hashes / TLS `app` input; empty means all in the respective workflow | Select package(s) for checks |
| `BASE_SHA` | CI event base SHA | Identify changed files for validation |
| `EXTRA_URL` | Adblock `url` input; optional | Check an additional proposed image URL |
| `APP` | Upstream archives `app` input; `*` if absent | Select archives to inspect |
| `COMMIT`, `VERSION`, `REPORT` | EVE-IPH workflow input and step outputs | Select upstream revision and pass build-check metadata |

Sources: [4-hour Excavator](../.github/workflows/excavator-4h.yml), [daily Excavator](../.github/workflows/excavator-1d.yml), [monthly Excavator](../.github/workflows/excavator-1mo.yml), [Hashes](../.github/workflows/hashes.yml), [TLS](../.github/workflows/tls.yml), [CI](../.github/workflows/ci.yml), [Adblock](../.github/workflows/adblock.yml), [archives](../.github/workflows/upstream-archives.yml), [EVE-IPH](../.github/workflows/iph-watch.yml).

### VirusTotal workflow inputs

| Variable | Input/default | Purpose |
|---|---|---|
| `APPS` | `app`, `*` | Select manifests for report retrieval |
| `SHA256` | `sha256`, optional | Select explicit hashes |
| `PUBLIC_HASHES` | `public_hashes`, `false` | Explicit public-hash lookup mode |
| `TIER` | `tier`, `all` | Select update tier |
| `MAX_REQUESTS` | `max_requests`, `480` | Upper bound on new report lookups, subject to quota |
| `REFRESH` | `refresh`, `false` | Refresh existing report data |
| `VALIDATE_INDEX` | `validate_index`, `false` | Validate the hash index |
| `EVENT`, `SCHEDULE` | GitHub event and schedule metadata | Determine workflow invocation context |
| `APP` | `app`, optional (vt-add) | Select manifest(s) for the separate submission workflow |
| `MAX_FILES` | `max_files`, `1` | Bound files considered for submission |
| `SUBMIT` | `submit`, `false` | Explicitly permit submission in vt-add |

See the [vt-get](../.github/workflows/vt-get.yml) and [vt-add](../.github/workflows/vt-add.yml) inputs. Report retrieval and submission are separate workflows; do not set `SUBMIT` merely to retrieve an existing report. Quota and submission safeguards still apply.

## Variables managed by Windows, Scoop and upstream programs

`PATH`, `ProgramFiles`, `ProgramData`, `USERPROFILE`, `APPDATA`, `LOCALAPPDATA`, `TEMP` and similar names are normal OS environment variables. `SCOOP` and `SCOOP_GLOBAL` are Scoop's own configurable installation roots. Internal PowerShell hook variables such as `$dir`, `$app`, `$cmd`, `$global` and `$persist_dir` are not environment variables. GitHub-provided names such as `GITHUB_ENV`, `GITHUB_REF_NAME`, `GITHUB_REPOSITORY`, `GITHUB_STEP_SUMMARY`, `GITHUB_ACTIONS` and `RUNNER_TEMP` are supplied by the runner. Do not create them for ordinary installs.

Some manifests use Scoop's `env_set` or `env_add_path` to configure the upstream program. Those are package-managed settings, not additional `GESU_` switches. See the relevant package page and manifest before changing or removing them. This reference does not duplicate every upstream application's environment contract.

## Maintenance

When adding or changing a bucket-specific environment variable, update this page, its consuming manifest or script, and affected package and migration documentation in the same commit. Include accepted values, default or unset behavior, precedence, scope, reset instructions and side effects. Keep credentials out of the documentation. Reuse shared controls. Materially different installation or distribution branches must use explicitly named [package variants](conventions.md#package-variants), not environment-variable selectors, installation prompts or saved mode switches. Existing `GESU_KAG_SOURCE` is a documented legacy selector, not a pattern for new packages; propose a migration before changing it. Ordinary runtime settings, the existing shared conflict override, upstream variables and CI settings remain separate from package selection. No custom user environment variable may be mandatory for a normal supported install; prefer hooks and declarative dependencies. Record any unavoidable external prerequisite and do not claim unattended support until tested.

[Back to the documentation index](README.md)
