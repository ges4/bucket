# Unity Assets Explorer

## Evidence

- [Archive item](https://archive.org/details/unity-assets-explorer), [download](https://archive.org/download/unity-assets-explorer/UnityAssetsExplorer.exe).
- [Historical discussion](https://reshax.com/topic/13611-unity-assets-explorer-v-13/), [ZenHAX thread](https://www.zenhax.com/viewtopic.php%40t%3D36.html), [historical Dropbox URL](https://www.dropbox.com/s/2qorsfd50ixvn6o/UnityAssetsExplorer.exe). Historical links do not establish binary provenance.
- Title bar: Unity Assets Explorer by Haoose v1.5 test [02.09.2015].
- Portable PE x86, 945664 bytes, SHA-256 `af7ca8f4c0ecd9c087bd52f11236cc3a3d15a596ea88d5088e6462a0d75b9d77`; local binary and Windows archive download match. UPX-packed; no Authenticode security directory.
- [VirusTotal](https://www.virustotal.com/gui/file/af7ca8f4c0ecd9c087bd52f11236cc3a3d15a596ea88d5088e6462a0d75b9d77): 0/70 reported 2026-12-22.
- Windows launch and exit succeeded; no new files beside executable. Ostranauts export failed with an out-of-bounds error.

## Packaging status

- [x] Add the fixed-version test package, archive URL, documentation and hash index entry. The executable itself is not hosted in this bucket.
- A web search and GitHub search scoped to ScoopInstaller/Main and Extras found no matching manifest; this does not establish absence from all buckets.

## Remaining tasks

- [ ] Establish original binary provenance and redistribution terms; verify the embedded icon resource and its license before proposing it to UniGetUI.
- [ ] Complete the all-buckets search and identify byte-identical mirrors.
- [ ] Test older Unity assets, export destination, settings storage and command-line file opening.
- [ ] Run Scoop schema, formatting, hash, TLS, adblock and unattended lifecycle tests; confirm the SHA256SUMS entry using the repository wrapper.
