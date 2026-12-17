# Recovery after an interrupted Scoop bucket update

## Evidence and scope

A Windows Scoop checkout on 2026-12-16 exhibited a failed fast-forward. Git 2.56.1.2 and PowerShell 7.7.1 were reported. HEAD remained at `c084112`, with four upstream commits through `a884b3e`. The last successful reflog entry was 20:11:38 +0300. Both affected files had a reported last-write time of 20:42:35 local time.

| Path | HEAD | Working tree | Upstream evidence |
|---|---|---|---|
| `misc/metrics/vt-coverage.json` | 169/606 (27.9%) | 191/606 (31.5%), 507 bytes | Normalized blob `b537c7e51a566b859d9d07e30c025c0c30cb2d69` equals `e244001`; later `b0c00eb` has 210/606 (34.7%) |
| `misc/metrics/vt-coverage.svg` | 19 lines | zero bytes | Empty blob prefix `e69de29`; target SVG content not independently inspected |

Both paths were unstaged modifications; no staged changes were reported. Index LF and working-tree CRLF for JSON were consistent with `text=auto eol=crlf`. The SVG was empty, not merely differently normalized. The exact JSON blob match and simultaneous timestamps strongly support a partial checkout, but do not identify the writer or prove interruption, antivirus involvement, or a Git defect. No CI defect is established. The original Windows failure has not been reproduced.

## Maintenance script audit

The supplied `fix_scoop_buckets.bat` was inspected in full; its repository location is unconfirmed. Mode U runs `git clean -fd` and `git gc --auto` before Scoop updates. The former deletes untracked files and is incompatible with a preservation-first default. Modes S and H use `reset --hard @{u}` and clean; H additionally resets ACLs and runs immediate aggressive pruning. These are destructive operations, not safe recovery. The script resets and cleans the Git package before bucket maintenance and later cleans installed packages; these operations should be separated from repository repair.

`:SCOOP_UPDATE` ignores the native exit status and searches only for `fatal:`. The observed `error: ... overwritten by merge` followed by `Aborting` was missed. A fixed temporary log name can collide between runs. `:CHECK_SYNC` compares local refs and attempts another merge without classifying dirty state. A fetch timestamp does not prove a successful current fetch. A synchronized ref does not imply a clean worktree. The reported `errors: 0, out of sync: 1` is consistent with these defects.

## Proposed preservation-first design

Use a PowerShell helper with a thin batch launcher (proposed, not implemented). Default to diagnosis and clean fast-forward only. Separate fetch, classification, recovery and verification. Never run clean, hard reset, aggressive pruning, ACL changes or automatic stash/pop in the default path.

1. Acquire a per-repository cooperative lock outside the worktree; serialize this tool's runs. Other Git clients do not honor this lock. Stop on existing Git locks or active operations; never delete a lock automatically. Resolve actual Git directory, worktree and upstream; reject unsupported layouts (linked worktrees, submodules, sparse checkout, special index flags, reparse points, custom filters) until tested.
2. Record HEAD, upstream, index identity, raw file hashes and `git status --porcelain=v2 -z --untracked-files=all --ignored`. Check command exit codes and parse NUL-delimited paths, not localized messages. Detect merge/rebase/cherry-pick/revert/bisect state. Fetch configured upstream without merging; record successful fetch and pin target SHA. Stop on detached HEAD, missing upstream, divergence, ahead-only state or non-ancestor target; never discard local commits.
3. For clean repositories use `git merge --ff-only` against the pinned target, with no automatic stash and no overwrite of ignored files (`--no-overwrite-ignore`). For dirty repositories compare HEAD, index, working-tree raw bytes and Git-normalized blobs with the target and bounded ancestry between HEAD and target. Require ordinary tracked regular files and stable attributes. Exact matches to intermediate blobs are evidence only, not authorization. Empty or truncated files are ambiguous even when a sibling matches upstream. Unknown changes, staged edits, deletions, untracked or ignored collisions and mixed states require manual review by default.
4. Before any explicitly authorized dirty repair, make a verified external backup of affected raw bytes, file metadata, index, staged/unstaged binary diffs, untracked/ignored files at risk and relevant refs. Use a protected unique directory outside Scoop cleanup paths; record a manifest and hashes; fail closed if backup or verification fails. Patches alone cannot preserve all bytes or metadata. Do not log secrets or upload backups. Preserve local commits with refs if a future explicit destructive mode is designed.
5. Recheck HEAD, target, index and file identities immediately before mutation. If changed, abort. For approved ordinary unstaged paths only, restore from index using literal pathspecs, then fast-forward to pinned target. Do not restore unrelated paths. On failure retain backup and journal, stop further mutation, report exact state and recovery location. Do not blindly replay a patch or pop a stash. A cooperative lock cannot eliminate races with unrelated writers; strict guarantees require exclusive access or an isolated replacement checkout with verified migration and rollback.
6. Verify HEAD equals pinned target, index/worktree state is as expected, preserved data remains byte-identical and no operation is pending. Keep backup until explicit disposal. Return distinct statuses for clean success, recovered, local changes preserved/manual review, fetch failure, divergence and verification failure. A later remote update is not a failure against the pinned target.

A future opt-in recovery policy may automate restoration of suspected partial checkout files only after verified backup and explicit policy authorization. Content equality alone cannot distinguish intentional edits from interrupted checkout; no heuristic can promise zero loss without preservation and a tested recovery path. Default mode must leave ambiguous files untouched.

## Regression matrix

| Scenario | Expected result |
|---|---|
| Clean behind / clean current | Fast-forward / no-op |
| Intermediate JSON + empty SVG, old HEAD/index | Diagnose; default no mutation; approved repair with verified backup |
| Intentional edit equal to intermediate blob | Preserve; no automatic discard |
| Staged and unstaged edits, untracked/ignored files, binary data | Preserve or stop; verify raw bytes and index |
| Ahead, diverged, detached, no upstream | Report; no reset |
| Lock, concurrent writer, rebase/merge, sparse checkout, custom filter | Stop safely |
| Network failure, stale refs, disk full, denied write, failed backup | Nonzero status; retain evidence |
| Process termination during checkout or recovery | Journal and backup survive; next run diagnoses without blind retry |
| Spaces, Unicode, case collisions, CRLF, symlinks/reparse points | Correct handling or explicit unsupported status |
| Scoop returns zero with Git error; localized output | Detect via repository postconditions and native status, not text alone |

## Remaining tasks

- [ ] Locate the canonical maintenance script in [ges4/scripts](https://github.com/ges4/scripts) or establish its intended location and applicable instructions.
- [ ] Implement read-only classification, per-repository locking, pinned fetch/fast-forward and structured diagnostics.
- [ ] Remove destructive cleanup from default U; isolate explicit destructive modes and package maintenance.
- [ ] Implement verified external backups, recovery journal and explicitly authorized targeted repair; document restore procedure and retention.
- [ ] Build disposable Git fixtures for the regression matrix, including deterministic partial-state simulation and actual process interruption tests.
- [ ] Validate on Windows with Git for Windows and Scoop, including simultaneous updates, file locks and network failure; verify no user data loss.
- [ ] Inspect Scoop update implementation and report a reproducible upstream issue if warranted. Do not change bucket CI or attributes without evidence.

## References and limitations

- [Git status](https://git-scm.com/docs/git-status): stable porcelain output and index/worktree distinction.
- [Git read-tree](https://git-scm.com/docs/git-read-tree): index/worktree update semantics and destructive reset caveats.
- [Git merge](https://git-scm.com/docs/git-merge), [restore](https://git-scm.com/docs/git-restore), [clean](https://git-scm.com/docs/git-clean), [hash-object](https://git-scm.com/docs/git-hash-object): additional implementation references, not all independently reviewed in this pass.
- [Scoop issue #3273](https://github.com/ScoopInstaller/Scoop/issues/3273#issuecomment-1205993450): reference from the supplied script; not independently reviewed.

Evidence is limited to supplied diagnostic output and script, plus documentation review. No Windows execution or production recovery was performed. No changes to agent instructions, CI, manifests or the maintenance script are included.
