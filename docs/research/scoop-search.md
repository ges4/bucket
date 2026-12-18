# Scoop search implementations

Checked 18 Dec 2026. Scope: the 13 manifest names returned from `anderlli0053/DEV-tools`, upstream documentation, current source snapshots, release metadata and limited HTTP probes. This is a source and packaging review, not a binary security audit or an end-to-end Windows test.

## Manifest inventory

The manifest names below refer to [DEV-tools/bucket](https://github.com/anderlli0053/DEV-tools/tree/HEAD/bucket). Versions describe the inspected manifests, not necessarily the latest upstream release.

| Manifest names | Upstream | Manifest version | Findings |
|---|---|---|---|
| `scoop-search`, `scoop-search-aoks`, `scoop-search-shilangyu` | [shilangyu/scoop-search](https://github.com/shilangyu/scoop-search) | 2.1.0 | Same official executable and SHA-256 as gesu/Main; notes differ. No separate implementation. |
| `ScoopSearchCLI-Portable` | [ACooper81/scoop-search](https://github.com/ACooper81/scoop-search) | 0.1.2 | Rust implementation, local manifest name/binary search. No project license identified; manifest license is empty. |
| `scoop-search-chriscp` | [ChrisCatCP/Scoop-Search](https://github.com/ChrisCatCP/Scoop-Search) | 1.1.2 | C++ implementation, x86/x64 ZIPs, searches names, descriptions, binaries and shortcuts. No project license identified; manifest says Freeware. |
| `scoop-search-extended` | [cesaryuan/scoop-search](https://github.com/cesaryuan/scoop-search) | 1.3.1 | Extended Go fork; latest published release is 1.3.2. Manifest uses MD5 and ghproxy.com. |
| `scoop-search_beer-psi`, `scoop-search_beerpiss` | [beer-psi/scoop-search](https://github.com/beer-psi/scoop-search) | 1.3.1 | Same SHA-256; old beerpiss owner redirects to beer-psi. Second manifest routes downloads through ghproxy.com. MIT. |
| `scoop-search-multisource`, `search-multisource` | [plicit/scoop-search-multisource](https://github.com/plicit/scoop-search-multisource) | 0.1.20240202 / 0.1.20230520 | Same Go project, different releases; older manifest uses ghproxy.com. MIT. Commands scoop-search-multisource and scoops. |
| `scoop-search-ss` | [okibcn/ss](https://github.com/okibcn/ss) | 6.1 | PowerShell Scoop Super Search, external ScoopMaster database; GPL-3.0 family. Manifest uses ghproxy.com and requires aria2/7zip. |
| `scoop-search_akirco` | [akirco/powershell](https://github.com/akirco/powershell/tree/HEAD/scoop-search) | 0.1.2 | Old shell-scripts URL redirects to powershell. Downloads a moving script, renames it to a module; no checkver/autoupdate. Manifest says MIT, but project license was not identified. |
| `scoop-search_batkiz` | [tokiedokie/scoop-search](https://github.com/tokiedokie/scoop-search) | 0.6.10 | Independent Rust implementation; latest release dated 13 Oct 2020. MIT. |

Different manifest names do not isolate command shims. Most executable variants expose `scoop-search.exe`, and cannot safely be installed side by side without separate shim names or conflict checks. The case difference in `Scoop-Search.exe` does not avoid the Windows conflict. Multisource uses distinct commands; SS uses ss.ps1; Akirco instead intercepts the PowerShell scoop function.

## Source findings

### Extended forks: beer-psi and cesaryuan

Both inspected default branches point to commit `97dd54e`; their main.go files are identical. These are forks of the older Go implementation, not the current Zig implementation packaged as gesu/scoop-search 2.1.0. Their release assets were not compared or executed.

Online fallback runs only when local results are absent and an API key is available. The program accepts SCOOP_SEARCH_API_KEY or a key linked into the executable at build time. It queries `https://scoopsearch.search.windows.net/indexes/apps/docs/search?api-version=2020-06-30`. A request without a key returned HTTP 403; this does not establish whether requests with a valid key work. This upstream runtime setting is not introduced or changed by this research.

The README incorrectly claims Go regex supports lookaround. The source uses Go regexp; do not repeat that feature claim in package documentation. End-to-end online functionality and available credentials remain unverified. Missing recent development alone is not proof of EOL.

### Multisource

Supports local buckets, remote Git repositories, ZIP archives and an HTML directory. Sources can be combined with fallback-on-zero-results and deduplicated output. Search fields can include name, binaries and description. Default sources include local buckets and Rasa's directory. It does not require adding every indexed bucket to Scoop.

The default Rasa HTML URL returned HTTP 200 with Last-Modified 18 Dec 2026 07:30:04 GMT. This confirms resource availability, not compatibility with the current parser or accuracy of every indexed package.

The HTTP cache code uses a client without an overall timeout, writes directly to the destination with os.Create and terminates on non-200 responses. Failed downloads can leave incomplete cache data; atomic replacement, bounded requests and cache recovery deserve testing. Cache files live under Scoop's cache/buckets area rather than beside the executable. No Windows execution or crash test was performed.

### Scoop Super Search

Provides name/description search, multiple patterns, regex, official-source filtering, a latest-manifest mode and PowerShell object output. The code downloads `https://github.com/okibcn/ScoopMaster/releases/download/Databases/AllAppsDB.7z` into TEMP and extracts CSV through 7z.

The database URL returned HTTP 200 but Last-Modified 18 Sep 2024 23:57:07 GMT. This is evidence suggesting stale data, not a verified timestamp for all database records. The README's claim of updates every 30 minutes was not validated.

The refresh condition uses a TimeSpan's `.Minutes` component instead of `.TotalMinutes`, so it does not measure total cache age. It also does not validate aria2's exit status before attempting extraction. The ghproxy.com manifest URL and checkver expression require independent validation before packaging.

### Akirco module

The module replaces the scoop function, performs local and Azure-backed remote search, and can download a selected manifest into a local remote bucket. Normal Scoop commands are rebuilt as a string and executed through Invoke-Expression; only a fixed number of positional arguments are accepted. This can change quoting and argument forwarding. The module assumes master when constructing raw manifest URLs, which fails for repositories using other branches. Downloaded standalone manifests are not a substitute for tracking their upstream bucket. Do not copy this interception layer without redesign and lifecycle testing.

### Other independent implementations

- ChrisCatCP searches descriptions and shortcut names/targets in addition to names and binaries. It supports a bucket/query form. It only enumerates immediate JSON files in bucket/, so nested manifests are missed. License permission must be resolved separately from the manifest's Freeware label.
- ACooper81 expects every bucket directory to contain bucket/ and calls unwrap on filesystem reads. Nonstandard layouts or unreadable directories can cause a panic. It resolves Scoop through SCOOP or USERPROFILE/scoop rather than the full current configuration resolution. No clear benefit over the existing package was established.
- Tokiedokie's remote search reads Scoop's buckets.json and requests GitHub trees for known buckets not installed locally. It is not a discovery index of all public buckets. GitHub API limits, current Scoop compatibility and old dependencies remain untested.

## Existing package: observed Windows validation

The supplied Windows PowerShell 7.7.1 transcript confirms installation of gesu/scoop-search 2.1.0, a successful SHA-256 check, pre_install completion, shim and shortcut creation, and search results from gesu/Main/DEV-tools. aria2 failed with Error 1; Scoop's fallback downloader succeeded. The transcript does not identify aria2's failure cause. It does not confirm opening the shortcut, updating or uninstalling the gesu version; the preceding uninstall was of the prior installation. VirusTotal status remains unverified.

## Packaging direction

Keep gesu/scoop-search as the default local search implementation. Investigate multisource as a separate optional package with its own commands and optional PowerShell hook. Do not silently replace the existing tool or edit profiles. Evaluate SS only after resolving database freshness; retain other implementations as researched alternatives rather than adding duplicate packages without a concrete benefit.

## Remaining tasks

- [ ] Validate multisource against the current Rasa HTML, local/nested manifests, remote repository and ZIP sources; verify description search, deduplication and fallback behavior.
- [ ] Review multisource network timeouts, atomic cache writes, interrupted downloads and stale-cache handling; check dependencies and supported Windows architectures.
- [ ] If accepted for packaging, verify official release bytes, PE architecture, SHA-256, license and VirusTotal; implement unattended install/update/uninstall with distinct commands, a usage shortcut and optional integration.
- [ ] Determine whether the SS database is maintained; inspect record freshness and resolve refresh/error-handling defects before packaging.
- [ ] Validate extended forks' API-key requirements and current service behavior without publishing credentials; determine whether their extra features justify a separate variant.
- [ ] Resolve ChrisCatCP and ACooper81 licensing before redistribution decisions; assess whether description/shortcut search merits further work.
- [ ] Complete existing scoop-search Windows shortcut/update/uninstall checks in [Windows validation](windows-validation.md#remaining-tasks).

## Reproducible source snapshots

- [ACooper81/scoop-search at 754ebe7b6e75](https://github.com/ACooper81/scoop-search/tree/754ebe7b6e7501c1e6df5b7ab9bf982efb930e7d)
- [ChrisCatCP/Scoop-Search at 49e4f36a88a6](https://github.com/ChrisCatCP/Scoop-Search/tree/49e4f36a88a681073b6429f880517c814cb618b1)
- [cesaryuan/scoop-search at 97dd54e9ff58](https://github.com/cesaryuan/scoop-search/tree/97dd54e9ff5803dc15d3fc81a0e262139a5a1cb5)
- [beer-psi/scoop-search at 97dd54e9ff58](https://github.com/beer-psi/scoop-search/tree/97dd54e9ff5803dc15d3fc81a0e262139a5a1cb5)
- [plicit/scoop-search-multisource at 95c16774f7fd](https://github.com/plicit/scoop-search-multisource/tree/95c16774f7fd0148450b5d203afb2d478ad5c33c)
- [okibcn/ss at 38dee115cbc3](https://github.com/okibcn/ss/tree/38dee115cbc3eab06d1da9f314dda9a3b318fe00)
- [akirco/powershell at d267ef33fc66](https://github.com/akirco/powershell/tree/d267ef33fc66d09f0251141767bb20749a64ba59)
- [tokiedokie/scoop-search at 57b51786e35d](https://github.com/tokiedokie/scoop-search/tree/57b51786e35db7ab0a4a3ef4ff4c8793a8ad228d)

Source review used shallow clones and GitHub release metadata. No candidate executable was run, no VirusTotal file submission was made, and no performance claims were independently benchmarked. Third-party proxy references were recorded from manifests; proxy availability was not tested.

[Research index](README.md)
