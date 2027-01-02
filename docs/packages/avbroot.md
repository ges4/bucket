# avbroot

| | |
|---|---|
| Manifest | [`bucket/avbroot.json`](../../bucket/avbroot.json) |
| Upstream | [chenxiaolong/avbroot](https://github.com/chenxiaolong/avbroot) (GPL-3.0-only) |
| Install | `scoop install gesu/avbroot` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=avbroot) (`unigetui://package?manager=scoop&source=gesu&id=avbroot`) |

Run `avbroot --help` or open **avbroot** in Scoop Apps for command help. The shortcut waits for a key before closing. The package extracts the native Windows x64 or ARM64 ZIP. Installation makes no changes to devices or firmware.

## Data and conflicts

Keep signing keys, certificates, firmware and output files in a separate working directory. Back up private keys securely. Scoop can remove old application directories during cleanup. The package has no persistent settings, imports no standalone data and registers no file associations.

A conflicting Scoop shim stops a fresh install. An external copy on PATH triggers a warning. Use `Get-Command avbroot -All` to check which copy runs.

## Verification

Both [3.41.1 archives](https://github.com/chenxiaolong/avbroot/releases/tag/v3.41.1) matched the published SHA-256 digests and passed [upstream SSH signature verification](https://github.com/chenxiaolong/chenxiaolong/blob/master/VERIFY_SSH_SIGNATURES.md). Updates use GitHub release digests. Scoop does not verify the detached signatures automatically.

Windows installation, shortcut execution, update and removal remain untested. VirusTotal reports were unavailable for both builds.
