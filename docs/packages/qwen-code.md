# Qwen Code

| | |
|---|---|
| Manifest | [`bucket/Qwen-Code.json`](../../bucket/Qwen-Code.json) |
| Upstream | [QwenLM/qwen-code](https://github.com/QwenLM/qwen-code) (Apache-2.0) |
| Install | `scoop install gesu/Qwen-Code` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Qwen-Code` |

[Qwen Code](https://github.com/QwenLM/qwen-code) is an open-source AI coding agent with a full-screen terminal interface. It can use Qwen services, Alibaba ModelStudio, third-party providers and local OpenAI-compatible servers. Start it in a project with `qwen`; run `/auth` in the session to select and configure the provider.

The manifest downloads upstream's official standalone Windows x64 ZIP. It includes its own Node.js runtime and does not depend on the bucket's `NodeJS` packages. Upstream does not currently publish a standalone Windows ARM64 archive; its installer falls back to npm on ARM64, so that architecture is not claimed by this manifest.

The versioned Aliyun release URL and the matching upstream `SHA256SUMS` are used for installation and autoupdate. This follows the current official installer's pointer scheme: `latest/VERSION` selects a release, then the installer downloads from that version's directory. The old `latest/qwen-code-win-x64.zip` and `latest/SHA256SUMS` objects still describe 0.15.11 and are legacy paths, not the files selected by the current installer. The manifest therefore reads only the version pointer under `latest` and downloads immutable versioned paths.

## Commands and shortcut

- `qwen`: interactive terminal UI in the current folder.
- `qwen -p "<prompt>"`: one non-interactive task.
- `qwen serve --open`: experimental browser interface.

*Scoop Apps* gets a **Qwen Code** shortcut that starts the agent in the profile folder. Update it with `scoop update Qwen-Code`; do not use the standalone self-updater, which would modify files managed by Scoop.

## Settings and data

User configuration, sessions, custom commands, skills and credentials are under `%USERPROFILE%\.qwen`, outside Scoop. They survive updates and uninstall, and `scoop uninstall --purge` does not delete them. Project-specific configuration can be stored in a project's `.qwen` directory.

## Conflicts

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop package owns a `qwen` shim and warns about a copy installed outside Scoop, including one installed by npm or upstream's standalone installer.

## Local Qwen models

Qwen Code can connect to a local provider, including Ollama. Install [`Ollama`](ollama.md), run its server, download the chosen model explicitly (for example `ollama pull qwen3:4b`), and configure Qwen Code for the local endpoint. Model weights are deliberately not downloaded by this package: Qwen3 tags range from hundreds of megabytes to more than 100 GB, tags and hardware needs differ, and Ollama keeps models independently under `%USERPROFILE%\.ollama`.

[All packages](../../README.md#packages)
