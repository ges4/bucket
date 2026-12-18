# Arduino-Lab-for-MicroPython

| | |
|---|---|
| Manifest | [`bucket/Arduino-Lab-for-MicroPython.json`](../../bucket/Arduino-Lab-for-MicroPython.json) |
| Upstream | [arduino/lab-micropython-editor](https://github.com/arduino/lab-micropython-editor) |
| Install | `scoop install gesu/Arduino-Lab-for-MicroPython` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Arduino-Lab-for-MicroPython) |

Experimental Electron-based MicroPython editor, not a CircuitPython distribution. The official ZIP has Arduino Lab for MicroPython.exe at the root and resources/app.asar. The 0.31.1 tag has an AGPL-3.0 LICENSE file while package.json declares MIT; upstream clarification is needed. Electron userData is outside Scoop; exact Windows directory needs runtime confirmation. No settings are patched, no firmware is flashed by Scoop. Absence of app-update.yml does not establish absence of an updater. The tagged package.json lists Electron ^19.0.10; confirm the actual bundled Electron version before using with untrusted projects. No file associations registered.

**Verification.** Maintainer supplied Windows download logs: actual ZIP files match GitHub release digests and pass 7-Zip testing.

| Asset | Bytes | SHA-256 |
|---|---:|---|
| `Arduino.Lab.for.MicroPython-win_x64.zip` | 95711098 | [34d66b9b5e46f6932ce6579419a1a6ae3bd7fea35c010a5d3badaad4c2dcd350](https://www.virustotal.com/gui/file/34d66b9b5e46f6932ce6579419a1a6ae3bd7fea35c010a5d3badaad4c2dcd350) |

The assistant did not independently download binaries. VirusTotal report, mirror verification, TLS, Windows runtime and Scoop wrapper/CI tests are pending. No claim of a clean scan.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/Arduino-Lab-for-MicroPython.json` (version `0.31.1`):

> User settings are in Electron userData outside Scoop; the exact Windows directory needs runtime validation.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
