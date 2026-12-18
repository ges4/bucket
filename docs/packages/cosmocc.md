# cosmocc

| | |
|---|---|
| Manifest | [`bucket/cosmocc.json`](../../bucket/cosmocc.json) |
| Upstream | [jart/cosmopolitan](https://github.com/jart/cosmopolitan) ([ISC](https://github.com/jart/cosmopolitan/blob/HEAD/LICENSE) for Cosmopolitan Libc; bundled toolchain components have their own licenses) |
| Install | `scoop install gesu/cosmocc` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=cosmocc) (`unigetui://package?manager=scoop&source=gesu&id=cosmocc`) |

The Cosmopolitan C/C++ toolchain builds Actually Portable Executables (APE) for multiple operating systems from one build, including both x86-64 and AArch64 targets. The previously inspected release 5.0.0 includes GCC 16.2.0, Clang 23, Cosmopolitan Libc, LLVM libc++ and compiler-rt. The toolchain archive ships the relevant GPL/LGPL license texts and notices; see its README for details.

## Distribution and extraction

The current manifest (checked 2026-12-16) downloads the official [5.1.0 release archive](https://github.com/jart/cosmopolitan/releases/tag/5.1.0), 443880999 bytes (423.32 MiB), with SHA-256 `5b315854a1700760dbb9bd4b0278e924b55cbc368d233cce429c7e6d0ea2ca69`. The maintainer verified this hash against the release metadata and supplied four extracted executables for the [security review](../research/cosmocc/README.md). The full archive has not been independently inspected in this environment.

Historical 5.0.0 evidence: the maintainer's download was 440852161 bytes (420.4 MiB) and matches the GitHub asset SHA-256, `a452a98100902479a8f36eda9c2b5f99556784127799609b01bb4cffc345efe0`. Initial static inspection verified every ZIP entry's CRC: 3237 entries, 208 Unix symbolic links (186 in include, 20 in bin and 2 in libexec), and 1440117243 bytes uncompressed. Every link resolved to a regular archive file and no case-insensitive duplicate paths were found. A subsequent extraction attempt in the assistant's environment failed when its mounted copy of the archive became truncated; no build was completed. These observations refer to 5.0.0, not to all future archives.

The [extraction helper](../../scripts/cosmocc/Install-Cosmocc.ps1) reads the ZIP's Unix metadata and reconstructs file links as hard links (copies if needed) throughout the tree. It preserves the compiler's relative layout and original APE names and supplies private Windows executable aliases. It validates paths and link targets; no compiler or upstream script is run during installation. Allow at least 3 GiB of free space for the download, extraction and possible copied aliases; updates may temporarily need more.

Only the x64 Windows host is packaged pending other-host testing. This does not restrict the compiler's target architectures. The compiler's upstream scripts require a POSIX shell and utilities; this package depends on [Git](git.md) for Git Bash instead of the full Cosmos userland. Upstream recommends its own Cosmos shell; Git Bash integration is a package design choice that still needs a Windows smoke test.

## Commands

`cosmocc`, `cosmoc++`, `cosmoar`, `cosmoranlib`, `cosmoinstall`, `cosmoaddr2line`. The shortcut in Scoop Apps shows the version and examples. The toolchain's bin directory and Git's Unix utilities are added to PATH only for the launcher process. No generic GCC, Clang, make, rm or other Unix tools are exported globally. The runner uses POSIX drive paths and disables MSYS argument rewriting; use a working directory, temporary directory, Scoop root and arguments without spaces, and prefer relative file names.

From PowerShell in a disposable Windows VM:

```powershell
cosmocc --version
cosmoc++ --version
'int main(void) { return 0; }' | Set-Content hello.c -Encoding ascii
cosmocc -O2 -o hello.exe hello.c
Get-FileHash hello.exe -Algorithm SHA256
'int main() { return 0; }' | Set-Content hello.cpp -Encoding ascii
cosmoc++ -O2 -o hello-cpp.exe hello.cpp
Get-FileHash hello-cpp.exe -Algorithm SHA256
```

A successful build must produce the APE executable and its architecture-specific debugging outputs. Do not run newly built binaries outside the test VM until their provenance and behavior have been checked. The package does not change file associations, enable Windows exclusions, or alter the compiler itself.

There is no persisted toolchain configuration; project sources and build outputs remain in the working directory. The normal temporary directory is outside Scoop. Update using `scoop update cosmocc`; uninstall removes only the installed toolchain and launchers.

## Other buckets and updates

As checked on 2026-12-12, [Main's cosmopolitan](https://github.com/ScoopInstaller/Main/blob/master/bucket/cosmopolitan.json) installs version 4.0.2 with both cosmocc and the full Cosmos userland, including its own dash shell. This package tracks only the compiler archive and uses an existing Git Bash dependency, restores header symlinks too, keeps the toolchain PATH private, and supplies a Start-menu shortcut. The full Cosmos POSIX userland is not provided here. The packages conflict on command shims; uninstall the other before switching.

Checkver follows GitHub releases and autoupdate downloads the versioned ZIP, extracting its SHA-256 from the release asset digest. Upstream declares a [5.1.0 mirror](https://cosmo.zip/pub/cosmocc/cosmocc-5.1.0.zip), but its bytes have not been independently verified and it is not configured in the bucket. The all-bucket search was not exhaustive; Main, Extras and Versions were checked.

## Security review

The [5.1.0 archive VirusTotal report](https://www.virustotal.com/gui/file/5b315854a1700760dbb9bd4b0278e924b55cbc368d233cce429c7e6d0ea2ca69) showed 5/55 detections in the saved snapshot on 2026-12-16 UTC. Four selected binaries (cocmd, apelink, cp.ape, echo.ape) showed 12/69, 9/68, 6/69 and 6/69 respectively. Their matching hashes, common APE loader region, repeated detection labels and selected source-correlated AMD64 call sites are documented in the [5.1.0 security review](../research/cosmocc/README.md). Runtime/format-related false positives are plausible, but the samples and the full toolchain are not cleared. No behavior reports were returned for the four files. No antivirus exclusions or CI detection suppressions are recommended.

The older [5.0.0 archive report](https://www.virustotal.com/gui/file/a452a98100902479a8f36eda9c2b5f99556784127799609b01bb4cffc345efe0) was not independently reviewed. A matching upstream hash is not a security clearance. Full archive inspection, independent reproducible builds, isolated dynamic analysis, unattended Windows installation, compiler execution, update and uninstall remain pending. See the [bareiron review](../research/bareiron/README.md) for the separate APE investigation; it is not evidence that this release is safe.

## Historical verification record

On 18 December 2026, maintenance and verification statements were moved out of manifest notes. The following preserves the previous record; this documentation-only cleanup did not run new application, hardware or security tests and does not upgrade the verification status.

From `bucket/cosmocc.json` (version `5.1.0`):

> Windows support in this package is x64 only pending tests on other host architectures. Both x86-64 and AArch64 compilation targets are included.
>
> Windows integration is not yet validated. Test a small C and C++ program in an isolated VM before using this package for production builds.
>

See the [manifest notes cleanup record](../research/manifest-notes.md) for scope and checks.
