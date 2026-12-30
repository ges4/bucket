# Jinn'sLiveUSB

Reviewed 2026-12-30. Candidate package `JinnsLiveUSB` would install only the USB builder. No installable manifest is available.

## Release evidence

[Eagle123's release post](https://nnmclub.to/forum/viewtopic.php?t=1907101) describes version 11.8. The [forum listing](https://nnmclub.to/forum/viewforum.php?f=764) reports 33.6 GB for the entire torrent. The distribution includes modified Windows installation media, third-party utilities and an activator. The author describes eight optional components and supports adding custom images. These options do not establish which files the builder requires to start.

The author documents an optional Windows-1251 `Jinn2USB.ini` beside the writer. Preserve an existing file byte for byte. The release description does not establish a separate licence for the builder. No verified standalone download or corresponding SHA-256 was found. A torrent metadata checksum would cover the metadata alone. GitHub searches found no matching manifest in Main or Extras. The all-bucket search required JavaScript.

## Remaining tasks

- [ ] Identify an author-published builder archive or a documented minimal file set. Verify licence terms, provenance and an unattended download method that excludes activation tools and bundled OS images.
- [ ] Inspect the files, confirm the executable name and supported architectures, compute SHA-256, check VirusTotal and verify a reproducible update source.
- [ ] Test installation, startup without bundled images, update and removal on Windows. Verify that custom images and settings survive updates. Keep disk selection, elevation for writing and formatting outside Scoop hooks.
