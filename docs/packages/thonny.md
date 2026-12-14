# Thonny

| | |
|---|---|
| Manifest | [`bucket/Thonny.json`](../../bucket/Thonny.json) |
| Upstream | [thonny/thonny](https://github.com/thonny/thonny) |
| Install | `scoop install gesu/Thonny` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Thonny) |

The official x64 portable ZIP contains thonny.exe, portable_thonny.ini and bundled Python 3.14. Upstream selects user_data beside the executable in portable mode unless THONNY_USER_DIR is already set. Scoop persists user_data and does not set a global variable. Install without -g; a standalone installation is not taken over. Bundled Python is not exposed as a shim; packages installed into its own site-packages may need reinstalling after update. Verify settings, plugins, interpreter selection and board connectivity on Windows.

**Verification.** Maintainer supplied Windows download logs: actual ZIP files match GitHub release digests and pass 7-Zip testing.

| Asset | Bytes | SHA-256 |
|---|---:|---|
| `thonny-5.0.1-windows-portable-x64.zip` | 46225570 | [031f2df02ca1e849cb677f5f2597e23e5826e8aab9bcaa96e05170667155ae9f](https://www.virustotal.com/gui/file/031f2df02ca1e849cb677f5f2597e23e5826e8aab9bcaa96e05170667155ae9f) |

The assistant did not independently download binaries. VirusTotal report, mirror verification, TLS, Windows runtime and Scoop wrapper/CI tests are pending. No claim of a clean scan.

[All packages](../../README.md#packages)
