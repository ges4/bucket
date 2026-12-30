# AI tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### AI

- [ ] **Batch asked for on 11 Dec 2026**: all added (Zed, Cline and Kilo-Code with their -Extension packages, OpenCode-Desktop, Codex, Codex-Desktop, WSL and WSL-pre, Cursor, ClawHub, OpenClaw split); to move to DONE.md once checked on Windows.
- [ ] **From [Lists of open-source artificial intelligence software](https://enwp.org/Lists_of_open-source_artificial_intelligence_software)**:; go through the list and pick the programs that make sense as Windows packages. Libraries, frameworks (PyTorch, TensorFlow, scikit-learn, LangChain…), model weights and hosted services (Colab) are not packages here. Candidates seen on the page:
 - coding agents: Codex CLI, Cline (CLI), goose (desktop and CLI), Kilo Code (CLI), Hermes Agent, Pi, Oh My Pi, OpenHands; OpenCode is in the bucket (`opencode`, 5 Dec 2026);
 - editor: Zed;
 - local inference: llama.cpp, OpenVINO (runtime/tools?); Ollama is in the bucket (`Ollama`, `Ollama-ROCm`, `Ollama-App`, 5 Dec 2026);
 - data mining and ML workbenches: KNIME, Orange, Weka, ELKI;
 - other: Tesseract (OCR), KataGo (Go engine), Apertium (machine translation; Windows builds?).
 To check for each: upstream, license, Windows builds (portable vs installer), self-updater, where settings and models live (`persist`; models can be large), GPU variants (CUDA/Vulkan/CPU as separate packages?), and which are already in Main/Extras. Settle with the user which ones to add and in what order.
- [ ] **Chatbox**: desktop client for LLM APIs and local models ([chatboxai/chatbox](https://github.com/chatboxai/chatbox), GPL-3.0 for the community edition), 1.21.1. To check: which builds are open source vs. the closed Pro app, electron-builder NSIS setup to unpack, data folder; fits next to `Ollama`.
- [ ] **llama.cpp** and **llama-server**: local LLM inference in C/C++ for GGUF models ([ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp), MIT; asked for on 11 Dec 2026). The release zips hold the CLI tools (`llama-cli`, `llama-quantize`…) and `llama-server` (OpenAI-compatible API with a web UI). To check: Windows release assets per backend (CPU, CUDA 12/13 with or without the cudart zip, Vulkan, HIP, SYCL) as separate packages like `Ollama`/`Ollama-ROCm`, builds tagged `b<NNNN>` almost daily (checkver from the GitHub releases, autoupdate per asset), whether Main/Extras already have `llama-cpp`; for the server: a micro-launcher shortcut with the usual arguments (`-m`, `--port`, `--host 127.0.0.1`), models folder in `persist` (models are large; `-hf` downloads into `%LOCALAPPDATA%\llama.cpp`?), firewall note, conflicts with the CLI package if split.
- [ ] **Strata**: local AI app for running Qwen models on consumer hardware ([Niko1221/Strata](https://github.com/Niko1221/Strata), MIT; asked for on 11 Dec 2026), 0.2.15 (release names, as of 16 Nov 2026). Desktop app plus a terminal mode (`strata launch`) and a local server with OpenAI- and Anthropic-compatible APIs (for Claude Code, Codex CLI). Python (`strata.py`, `setup.py`) plus a C++/CMake part. Windows: `Strata-0.2.15-windows-x64-setup.exe` and a PowerShell install one-liner. A small personal repo: VirusTotal the setup first and read what the PowerShell one-liner downloads. To check: installer type (unpack?), whether it bundles its own runtime or needs Python, where settings and models live (`persist`; models are large), its updater, server shortcut with port and `127.0.0.1`, firewall note, overlap with `Ollama` and llama.cpp.
- [ ] **PolyStrata**: fork of Strata running twelve models on two engines (Strata's for Qwen, its own for the rest) behind one local server ([simplexai-labs/PolyStrata](https://github.com/simplexai-labs/PolyStrata), MIT, parts and models under their own licences; asked for on 12 Dec 2026). Server on `127.0.0.1:8080`: OpenAI `/v1`, Anthropic `/v1/messages` (Claude Code via `ANTHROPIC_BASE_URL`), Responses `/v1/responses`; `--host 0.0.0.0 --api-key` for LAN. Windows install is `START-HERE.bat`; GLM 5.3 Flash and DeepSeek V4 Flash are Linux-only. NVIDIA minimum RTX 20, so the user's GTX 1080 Ti (Pascal) is likely unsupported. To check: release tags (`0.1.45-poly.N`), what the .bat downloads (VirusTotal), a runtime it bundles vs Python, models and settings folder (`persist`), conflicts with `Strata` (same engine, same port 8080?).
- [ ] **Qwen Code — validation**: [QwenLM/qwen-code](https://github.com/QwenLM/qwen-code), Apache-2.0. `Qwen-Code` 0.30.8 is prepared from the official standalone Windows x64 ZIP (bundled Node.js 22.24.0); the versioned archive is 71,038,516 bytes and matches upstream SHA-256 `258e277a7d70a1c490b9b09df6f57d3f88c41d5c1d6377391dc76699471964a7`. Upstream publishes no standalone Windows ARM64 build; its installer falls back to npm there, so ARM64 is not included. The current installer intentionally resolves `latest/VERSION` to a versioned directory before downloading. On 20 Dec 2026 that pointer selected 0.30.8; the versioned ZIP and `SHA256SUMS` agreed. The legacy `latest/qwen-code-win-x64.zip` and `latest/SHA256SUMS` objects still contained 0.15.11, but the current installer does not select them. Keep checkver on the pointer and all downloads and hashes on versioned paths. Another public bucket ([zeldrisho/scoop-bucket](https://github.com/zeldrisho/scoop-bucket/blob/master/bucket/qwen-code.json)) packages the older release `cli.js` with Node.js. Pending: Windows install/launch/auth/headless/update/uninstall tests, forced autoupdate inspection, TLS, VirusTotal, wider all-bucket search and icon consent.
- [ ] **Qwen models through Ollama**: no separate `Qwen-Ollama` package for now. Existing `Ollama`, `Ollama-ROCm` and `Ollama-App` already support `ollama pull qwen3:<tag>`. A metapackage would perform a large mutable download outside Scoop's manifest hash (about 523 MB for 0.6B through 142 GB for 235B), could not select a hardware-appropriate tag declaratively, and uninstalling it would not naturally remove the independently stored model. Keep model choice explicit; reconsider only if Scoop gains an appropriate content-addressed model lifecycle or the bucket defines named fixed-model packages with verified digests.

### Coding agent alternatives (2026-12-23)

Preliminary candidate inventory, not a completed release or licensing audit. Reuse the Qwen Code validation entry above and existing manifests before proposing new packages. Priority indicates research order, not a recommendation to install.

| Candidate | Source / discovery lead | Packaging investigation |
| --- | --- | --- |
| Goose | [Upstream](https://github.com/aaif-goose/goose) | CLI and desktop distributions; Apache-2.0 reported |
| Crush | [Upstream](https://github.com/charmbracelet/crush) | Go binaries; FSL-1.1-MIT reported (source-available, not OSI open source) |
| Pi | [Project](https://pi.dev/) | npm and standalone distribution availability |
| Oh My Pi | [Upstream](https://github.com/can1357/oh-my-pi) | Pi fork; native release assets |
| Aider | [Upstream](https://github.com/Aider-AI/aider) | Python runtime and release activity |
| OpenHands | [Upstream](https://github.com/OpenHands/OpenHands) | Python CLI versus container-based platform |
| Hermes Agent | [Upstream](https://github.com/NousResearch/hermes-agent) | Native Windows versus WSL |
| Mistral Vibe | [Upstream lead](https://github.com/mistralai/mistral-vibe) | Python distribution |
| CodeWhale | [Discovery index](https://github.com/RyanAlberts/best-of-Agent-Harnesses) | Rust binaries, canonical upstream and sandbox |
| Deep Agents Code | [Discovery index](https://github.com/bradAGI/awesome-cli-coding-agents) | Python distribution and headless mode |

Additional discovery leads: DeepSeek Harness, MiniMax Code, Every Code, Ante, Autohand Code, Code Puppy, ForgeCode, Freebuff, Jcode, fx, Zero, Reasonix, GitHub Copilot CLI, Cursor CLI, Kiro CLI, Factory Droid, Amp, Junie CLI and Grok Build. Resolve exact upstream identities before recording package names or licenses. Review existing Codex, OpenCode, Cline, Kilo Code and Qwen Code packages for overlap; also investigate Claude Code, Gemini CLI and Open Interpreter. Check Roo Code, Kimi CLI and Continue lifecycle claims against official announcements before classifying them as discontinued.

Discovery references: [terminal agent comparison](https://agentpedia.codes/blog/best-open-source-terminal-coding-agents-2026), [Qwen Code alternatives](https://kunavo.com/guides/qwen-code-alternatives). These are secondary leads, not release verification.

- [ ] Verify canonical upstreams, licenses, release channels, archive/EOL status and existing Scoop manifests.
- [ ] Inventory Windows x64/ARM64 assets, runtime dependencies and WSL-only restrictions; prefer official versioned standalone artifacts.
- [ ] Test nested AGENTS.md precedence, SKILL.md discovery, MCP, ACP, subagents and headless operation using a disposable repository.
- [ ] Check approval defaults, sandbox boundaries, network access, credential storage, telemetry and local model compatibility. Do not equate autonomous mode with safe unattended installation.
- [ ] Check provider authentication, regional availability and free-tier conditions separately from client installation.
- [ ] Investigate GUI frontends and agent orchestration separately from the underlying CLI; avoid duplicate distributions.
- [ ] Verify download integrity, upstream hashes, VirusTotal coverage, checkver/autoupdate and updater ownership before implementation.
- [ ] Validate unattended installation, launch, update, uninstall, conflict handling and user-data preservation on Windows.

No new binaries, hashes, Windows tests or package manifests were produced in this research pass.

### Desktop AI clients and subscription-backed agents (2026-12-30)

Research scope: FLOSS Windows clients for OpenAI and Anthropic, especially
those that can use an existing subscription rather than a separately billed
API key. This is a candidate inventory, not an installation or billing test.

| Candidate | Upstream / license reported by project | Authentication and packaging leads |
| --- | --- | --- |
| Cherry Studio Community | [Source](https://github.com/CherryHQ/cherry-studio), AGPL-3.0 | Multi-provider chat and local agents; [local agent documentation](https://github.com/CherryHQ/cherry-studio-website/blob/main/docs-site/content/i18n/english/advanced-basic/agent-workspace/local-agents.md) documents Codex account sign-in and Claude Code integration. Do not infer subscription access for ordinary API-based chat. Check Windows release assets, portable mode, data and updater. |
| Goddard | [Source](https://github.com/goddard-ai/goddard), GPL-3.0 reported | Local Codex and Claude Code orchestration; upstream documents Windows x64/ARM64 installers and a portable ZIP option in its [wiki](https://github.com/goddard-ai/goddard/blob/main/WIKI.md). Check exact assets, worktree isolation and agent dependencies. |
| Happy Desktop | [Source](https://github.com/slopus/happy-desktop), MIT | [Desktop documentation](https://github.com/slopus/slopus.github.io/blob/main/content/desktop/desktop-app.mdx) describes subscription-backed agents; distinguish its own runtime from the optional original Codex CLI harness. Check Windows distributions, credential storage, remote execution and billing per harness. |
| Nimbalyst | [Source](https://github.com/nimbalyst/nimbalyst), MIT | Windows 10+ visual workspace for Codex, Claude Code and other agents. Check installer, self-updater, Git worktrees and optional sync components. |
| Caprock | [Source](https://github.com/dspv/caprock), Apache-2.0 | GUI for installed coding agents, session and quota tracking. Upstream reports unsigned Windows installer; verify hashes and signatures without disabling Windows security checks. |
| Hydor | [Site](https://hydor.app/), Apache-2.0 reported | [Windows installation](https://hydor.app/docs/install) documents a per-user x64 installer and versioned copies under LocalAppData; Git for Windows is a prerequisite. [Account setup](https://hydor.app/docs/start) describes agent sign-in. Resolve canonical source and updater ownership; upstream reports an unsigned installer. |
| Ferdium | [Source](https://github.com/ferdium/ferdium-app), Apache-2.0 | Web-service container rather than an inference client. Check ChatGPT/Claude recipes, browser authentication compatibility, Electron security and profile isolation. |

#### Provider boundaries

- [OpenAI Sign in with ChatGPT](https://developers.openai.com/siwc) and its [open-source integration guide](https://developers.openai.com/cookbook/articles/sign-in-with-chatgpt) document eligible plan-backed Responses API requests after user authorization. Identity sign-in alone is insufficient. Ordinary API-key usage is separately billed; plan-backed requests do not grant access to native ChatGPT conversations or account context.
- [Claude Code legal and compliance](https://code.claude.com/docs/en/legal-and-compliance) and [setup](https://code.claude.com/docs/en/setup): prefer the original, unmodified Claude Code with its supported sign-in flow. Do not treat third-party reuse of Claude OAuth tokens or undocumented endpoints as an approved integration. Verify the terms and billing behavior of each harness; an open-source frontend is not evidence that the underlying agent is FLOSS.
- Web wrappers use the original service UI and are a separate category. Do not equate imported history, local memory, or CLI session continuation with synchronized native account history and projects.

#### Related Android discovery leads (not Scoop package targets)

[RikkaHub](https://github.com/rikkahub/rikkahub),
[Agora](https://github.com/newo-ether/Agora),
[GPT Mobile](https://github.com/Taewan-P/gpt_mobile),
[ChatterUI](https://github.com/aelcode/chatterui),
[AntiGem](https://antigem.github.io/),
[Blorple](https://github.com/blorpleapp/blorple),
[Happy](https://github.com/slopus/happy),
[RikkaHub Agent](https://github.com/ExTV/rikkahub-agent),
[Kelivo](https://github.com/Chevey339/kelivo) and
[Native Alpha](https://github.com/cylonid/NativeAlphaForAndroid).
These are discovery leads from the earlier mobile-client inventory, not a
fresh license or authentication audit. They are relevant for desktop/mobile
continuity, not for packaging Android APKs in Scoop.

#### Remaining checks

- [ ] Check existing bucket and other Scoop manifests, canonical upstreams, license files and current stable Windows x64/ARM64 assets; distinguish community and proprietary editions.
- [ ] Prioritize Goddard, Cherry Studio Community and Happy Desktop for investigation, then Nimbalyst, Caprock, Hydor and Ferdium. Review overlap with existing Codex and OpenCode Desktop packages.
- [ ] Verify ordinary chat versus original CLI versus custom OAuth harness; test authorized sign-in and plan quota behavior separately for each provider, without exposing credentials or enabling automatic paid fallback.
- [ ] Verify credential protection, optional telemetry, local storage, remote-control pairing, approval defaults and sandbox behavior. Do not persist tokens in plaintext or copy credentials from existing installations.
- [ ] Inspect installers and archive layout, upstream SHA256 and signatures, VirusTotal, dependencies, persistence, updater ownership and checkver/autoupdate. Prefer standalone official assets and safe unattended installation; authentication remains a separate user-consent step.
- [ ] Test Windows install, launch, update and uninstall; document conflicts, data preservation, optional agent dependencies and any limitations before adding manifests.

Desktop upstream documentation and provider policy references were reviewed
on 30 Dec 2026. Exact release inventories, hashes, existing Scoop coverage,
Windows execution, account authorization and billing were not tested.
No new manifests or binaries were produced.
