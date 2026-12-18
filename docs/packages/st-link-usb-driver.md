# ST-LINK-USB-Driver

| | |
|---|---|
| Manifest | [`bucket/ST-LINK-USB-Driver.json`](../../bucket/ST-LINK-USB-Driver.json) |
| Upstream | [STSW-LINK009](https://www.st.com/en/development-tools/stsw-link009.html) (STMicroelectronics, SLA0048) |
| Install | `scoop install -g gesu/ST-LINK-USB-Driver` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ST-LINK-USB-Driver) (`unigetui://package?manager=scoop&source=gesu&id=ST-LINK-USB-Driver`) |

STSW-LINK009 2.0.2 stages the vendor's three original debug, bridge and VCP INFs on native Windows x86/x64. It is not the native STM32 ROM DFU driver and does not contain ARM64 support. It is distinct from Main's open-source `stlink` programmer tools.

## Download and install

Download the original ZIP from the [official product page](https://www.st.com/en/development-tools/stsw-link009.html) yourself after accepting the applicable terms, then leave it in Downloads (including a moved Windows Downloads folder) or Scoop cache. Accepted file names include `stsw-link009.zip`, `en.stsw-link009.zip` and browser duplicate suffixes such as `stsw-link009 (1).zip`.

The bucket does not redistribute the ZIP. Scoop downloads the bucket's LICENSE as a placeholder; it is not the vendor's licence or binary. The actual archive is pinned to SHA-256:

`df015c7760f974e9da0f4c5a098d62c72157ea45cd0e80694eb47ab7ef28352b` (5,329,298 bytes).

Disconnect probes and install globally from an elevated shell. [The helper](../../scripts/st-link-usb-driver/Install-STLink.ps1) copies and re-hashes the archive before extraction, checks the INF/CAT hashes and valid ST Authenticode signatures, then stages the three INFs without /install or /force. A Windows publisher confirmation may appear. Do not select permanent publisher trust unless intended. No certificate import, DPInst, registry trust changes or firmware actions are performed by the package. Existing matching INFs are not adopted; a different OEM INF with an overlapping exact ST-LINK ID stops staging for manual review. This guard is not a full PnP ranking analysis.

Only newly identified published INF names and exact hashes are recorded in `persist/published-inf.txt`. Avoid concurrent driver installations. Actual uninstall attempts reverse-order removal without forced deletion. In-use packages and unresolved records remain for review; do not erase ownership records before cleanup. Updates retain older records. Staging can affect future device enumeration even without /install. The Start menu information shortcut does not install or remove anything. No application file associations or separate user settings.

## Evidence and limits

Maintainer's 14 Dec 2026 Windows tests: six CATs Valid, six INF/catalog pairs passed SignTool /pa, all six /kp tests failed Microsoft root-chain policy. All three original INFs were staged and deleted successfully with exit code 0; published INF hashes matched. Windows reported 2.2.0.0 (1 Apr 2021), ST signer, Legacy, WHCP Unknown. No claim of WHQL certification. See [research](../research/st-link-usb.md). Actual physical probe binding, coinstaller behavior, x86 runtime, Scoop lifecycle and VirusTotal verdict are not verified. The exact licensed user download is required; the bucket does not redistribute it. No autoupdate: future archive hashes, signatures and driver IDs need review.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/ST-LINK-USB-Driver.json` (version `2.0.2`):

> Windows x86/x64 only. Authenticode passed; SignTool kernel policy failed. No WHQL claim. Device binding remains untested.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
