# SP Flash Tool 5

| | |
|---|---|
| Manifest | [`bucket/SP-Flash-Tool-5.json`](../../bucket/SP-Flash-Tool-5.json) |
| Upstream | MediaTek; [third-party download page](https://spflashtools.com/windows/sp-flash-tool-v5-2404/) |
| Install | `scoop install gesu/SP-Flash-Tool-5` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SP-Flash-Tool-5) |

Portable x86 Smart Phone Flash Tool V5 for scatter firmware. The two major versions have separate app folders and Start menu shortcuts. The USB driver is not installed automatically; use [`MediaTek-VCOM-Driver`](mediatek-vcom-driver.md) if required. Flashing can erase data or brick a device.

## Distribution and security

This package uses an unsigned main executable from a third-party archive, not a verified vendor download. The supplied ZIP (69,578,624 bytes) passed CRC checks for every entry and its SHA-256 matches [Rommerfy's SourceForge mirror](https://sourceforge.net/projects/rommerfy-archive/files/Other%20stuff/SP_Flash_Tool_V5.2404_Win.zip/download). ZIP SHA-256: `f4c16fcf557647a1fa21fc3992171b59392d2afa0aee76c5ee2876ec3e148b4b`. Main executable `flash_tool.exe` SHA-256: `01359fe5c50bb48b65d65cb6ef10b8f4a1f44abe7850481b562f29ea825c2b2d`. All bundled EXE/DLL PE machine fields are x86 (0x14c). No Windows version resource was present in the main executable; the version comes from the archive and listing. Both archives contain OpenSSL 1.0.2d (9 July 2015). Vendor checksum, licence terms, full Authenticode verification and [VirusTotal result](https://www.virustotal.com/gui/file/f4c16fcf557647a1fa21fc3992171b59392d2afa0aee76c5ee2876ec3e148b4b) remain unverified. A matching mirror hash is not a safety verdict.

The archive's third-party Credits.txt and web shortcuts are removed. The built-in update check is disabled and RiskReminder is enabled in option.ini. No device operation or bundled driver installer is run during installation. Updates are manually reviewed; no automatic checkver/autoupdate is enabled because the distribution is not authenticated. No global file associations are registered for generic TXT/XML files.

## Settings and logs

`option.ini`, `key.ini`, `registry.ini` are copied out before update/uninstall and restored on installation/update. No standalone settings are imported automatically. The registry.ini state is preserved without editing expiry fields. Static strings also refer to SP_FT_Logs in shared application data; the actual runtime log location has not been tested. Settings written outside the app folder are not managed by Scoop. The application has not been launched or tested with a device in Windows.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/SP-Flash-Tool-5.json` (version `5.2404`):

> No VirusTotal verdict or original vendor checksum has been verified. Review the binary before running it.
>
> 32-bit Windows executable; compatible x86 emulation on other Windows architectures is untested.
>
> Updates are pinned pending manual review of the distribution source and hashes.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.

[All packages](../../README.md#packages)
