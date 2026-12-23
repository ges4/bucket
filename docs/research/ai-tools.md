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
