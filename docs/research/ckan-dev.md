# CKAN development channel

Research date: 2026-12-18. Prepared packages: [CKAN-Dev](../packages/ckan-dev.md) and [CKAN-NetFx-Dev](../packages/ckan-netfx-dev.md). Windows acceptance remains pending.

## Sources and evidence

- [Official updater source](https://github.com/KSP-CKAN/CKAN/blob/master/Core/AutoUpdate/S3BuildCkanUpdate.cs) selects `version.json`, `ckan-windows.exe` or `ckan.exe` from `https://ksp-ckan.s3-us-west-2.amazonaws.com/`.
- Metadata before and after downloads: `v1.36.5.26274`; both PE FileVersion and ProductVersion: `1.36.5.26274`.
- `ckan-windows.exe`: 130356504 bytes, PE32+ AMD64, SHA256 `361d682f371e3313e632c79560b6e9aa484f2b2d1d70d8c29e76e815330046db`.
- `ckan.exe`: 7870728 bytes, PE32 managed assembly, SHA256 `020256d778bc32bdc822620f226f793d2135ec545778e71b5329d9c0b1316e7b`.
- Both files contain PKCS#7 certificate data for SignPath Foundation and GlobalSign. Certificate presence is not an Authenticode validation result; Windows trust and revocation were not checked.
- MIT licence, same project and user-data locations as stable CKAN.
- GitHub code search found no CKAN in ScoopInstaller/Main, Extras or Versions. Global scoop.sh discovery was not verified; no claim of an exhaustive third-party-bucket search is made.

## Rolling downloads

S3 names are mutable. A version query parameter separates Scoop cache entries but does not make the download immutable. The manifest hash rejects changed files. A pre-install PE version check also rejects metadata/binary disagreement, including a race during manifest generation. No hash bypass is used. Old versions may become unavailable. Both variants retain upstream EXE names because the built-in updater selects a build by filename.

All four package variants conflict, including reciprocal checks in stable manifests. They share the ckan shim, Play-KSP.cmd and user data. A portable external copy is not adopted; data backup is recommended before switching. Downgrade compatibility is unverified.

## Local validation

JSON schema validation passed for both new and both changed stable manifests. The version regex returned 1.36.5.26274. Both versioned-query download URLs returned HTTP 200 with the expected content lengths over HTTPS. PowerShell parser and PSScriptAnalyzer checks passed for the pre-install hooks with PSAvoidUsingCmdletAliases excluded: Scoop defines error as a function, while standalone analysis mistakes it for Get-Error shorthand. PE resources were read with pefile; .NET FileVersionInfo on Linux read the managed EXE but returned no version for the native apphost. The latter hook requires Windows validation. Whitespace checks passed with CRLF accounted for.

Direct VirusTotal GUI requests were inaccessible through the web tool; no result was inferred. The existing CKAN icon was not copied or registered pending the optional icon decision.

## Remaining tasks

- [ ] Verify clean noninteractive install, update and uninstall on supported Windows; check shortcuts, ckan shim, Play-KSP.cmd and ckan:// cleanup.
- [ ] Exercise conflicts in both installation orders and confirm failed-install cleanup and unchanged user data.
- [ ] Exercise forced autoupdate through Scoop and a real successive dev release; check full-version ordering, cache separation and metadata/binary disagreement.
- [ ] Validate Authenticode trust and revocation on Windows.
- [ ] Retrieve VirusTotal reports for both exact hashes; no analysis result is currently confirmed and no files were submitted.
- [ ] Verify stable-to-dev and dev-to-stable migration on backed-up game instances.
- [ ] Decide whether to register the existing CKAN icon for the new UniGetUI identifiers.
