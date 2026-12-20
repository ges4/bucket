# Instructions for AI agents

This is a [Scoop](https://scoop.sh) bucket. To add or change a package, follow [`skills/scoop-bucket-add/SKILL.md`](skills/scoop-bucket-add/SKILL.md); the conventions it relies on are in [`docs/conventions.md`](docs/conventions.md).

## Resource-efficient agent workflow

- Check current instruction files and their Git blob SHAs before starting work. Reuse previously read content only when its SHA is unchanged and the complete content remains available.
- Discover applicable instructions and skills even when no AGENTS.md is present.
- Read only relevant sections of large reference documents unless a complete review is required.
- Reuse existing research, verified evidence and prepared changes instead of repeating completed work.
- When publishing prepared changes, recheck instructions and the target branch without repeating the original task unnecessarily.
- Batch independent requests where supported and avoid redundant tool calls and excessive output.
- Prefer the least resource-intensive approach sufficient for the task.
- Never sacrifice correctness, security, required verification or repository integrity to reduce resource consumption.

## Full unattended installation

The bucket's primary installation goal is full unattended installation. On a supported, correctly prepared system, selecting the intended package and running a standard `scoop install` command (with `-g` and an already elevated shell where required) should be sufficient. Prefer declarative Scoop fields, named package variants, dependencies and automatic preparation in `pre_install`; use the appropriate installer and other lifecycle hooks for work that belongs there. Never require users to set or change custom environment variables, run preparatory scripts, answer installation questions or perform avoidable manual steps for an ordinary installation. Use safe defaults, supported silent installer switches, and non-interactive checks. Do not silently adopt existing installations, bypass licence or security requirements, force elevation, or make destructive changes to achieve unattended operation. If a necessary prerequisite cannot safely or legitimately be automated, fail clearly, document the limitation and propose an alternative; do not claim full unattended support until verified.

## Public-facing writing

Write public repository content in a neutral, professional, technical style for an independent reader. This applies to documentation, research, TODO entries, code comments, manifest notes, public discussions and commit messages.

- Avoid flattery, personal praise, personal addresses to the maintainer, private conversational context and unnecessary attribution of individual actions. Retain factual source attribution, contributor credits and required co-authorship trailers.
- Keep requests for the maintainer to provide files, run commands, make decisions or respond, as well as conversational progress updates, in the direct conversation rather than public repository content.
- Record incomplete research as a factual status: the scope completed, evidence available, verification performed, limitations and unresolved questions. Describe missing evidence or prerequisites impersonally, without assigning personal tasks or implying that a response is awaited.
- Keep documentation self-contained. Distinguish verified facts from reports and hypotheses. Public instructions intended for package users and reproducible technical procedures remain appropriate; they are not personal requests to the maintainer.
- Use factual commit messages consistent with the repository's commit conventions. Do not include private discussions or personal motivations.

## TODO and research organization

- Keep `TODO.md` as a compact index of actionable work, with one short checkbox and a relative link per research topic or implementation plan.
- Store detailed tasks, candidate inventories, evidence, implementation plans and acceptance criteria in the corresponding documents under `docs/research/`.
- Reuse existing research documents whenever possible; create and index a new document only when no suitable one exists.
- Keep one authoritative checklist for each research topic; do not duplicate detailed checklists in the root TODO.
- Remove a TODO reference only when all associated work is completed, rejected or explicitly superseded.
- Maintain [the research index](docs/research/README.md) and preserve task history, including completed or superseded work in `DONE.md` and rejected package candidates with reasons in `NOT-PLANNED.md`.

## Maintainer approval for instruction changes

Treat agent instructions and repository governance files as read-only by default. This includes `AGENTS.md`, `SKILL.md`, `CLAUDE.md`, `GEMINI.md`, Copilot instructions, agent rules, and documents that define binding repository conventions or workflows for agents, regardless of their location or filename.

If an improvement is needed, propose the exact change to the maintainer, name the affected files, and explain why it is needed. Wait for explicit approval of that specific change before creating, editing, deleting, renaming or moving instruction files, or preparing a commit that changes them. Never change instructions automatically as a side effect of a package, research, documentation, maintenance or automation task. General permission to complete a task, commit or push does not authorize instruction changes. Do not bypass this rule by changing a referenced policy file instead. An explicit maintainer request to make a particular instruction change is approval for that change only; the normal separate push approval still applies.
