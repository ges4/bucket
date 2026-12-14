# arduino-cli

| | |
|---|---|
| Manifest | [`bucket/arduino-cli.json`](../../bucket/arduino-cli.json) |
| Upstream | [arduino/arduino-cli](https://github.com/arduino/arduino-cli) |
| Install | `scoop install gesu/arduino-cli` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=arduino-cli) |

The ZIP contains the executable and license. Native x86, x64 and ARM64 are packaged. A shim invokes a CMD wrapper with SETLOCAL and process-local ARDUINO_CONFIG_FILE and ARDUINO_DIRECTORIES_* variables. Configuration, platforms and sketchbook persist separately from Arduino IDE 2. Install without -g. Existing CLI data is not migrated. The direct executable bypasses this wrapper. Test `arduino-cli version`, `arduino-cli config dump`, argument quoting, exit codes and a benign compile. The checksum sidecar is configured for autoupdate but was not independently fetched.

**Verification.** Maintainer supplied Windows download logs: actual ZIP files match GitHub release digests and pass 7-Zip testing.

| Asset | Bytes | SHA-256 |
|---|---:|---|
| `arduino-cli_1.6.0_Windows_64bit.zip` | 20404890 | [2769b9b282ce597db9679d8ec14d726d57004ca4205ef4d7a795bf36b6cdc9d8](https://www.virustotal.com/gui/file/2769b9b282ce597db9679d8ec14d726d57004ca4205ef4d7a795bf36b6cdc9d8) |
| `arduino-cli_1.6.0_Windows_32bit.zip` | 19965413 | [ce3681599b02a2c917a44a9a7caf2e4e87919ba38438b3c46ee1499f6771468a](https://www.virustotal.com/gui/file/ce3681599b02a2c917a44a9a7caf2e4e87919ba38438b3c46ee1499f6771468a) |
| `arduino-cli_1.6.0_Windows_ARM64.zip` | 18562979 | [ac31be09fcb5ca34af5450ba5a3106ea23394561d6a187cb9f4074756d18b0c6](https://www.virustotal.com/gui/file/ac31be09fcb5ca34af5450ba5a3106ea23394561d6a187cb9f4074756d18b0c6) |

The assistant did not independently download binaries. VirusTotal report, mirror verification, TLS, Windows runtime and Scoop wrapper/CI tests are pending. No claim of a clean scan.

[All packages](../../README.md#packages)
