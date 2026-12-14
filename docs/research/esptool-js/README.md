# esptool-js packaging research

Status: draft, not installable from the bucket yet.

Two packages, as requested by the maintainer:

- `esptool-js`: official npm tarball, browser bundle, ES modules and types.
- `esptool-js-server`: official example UI adapted to use the independently
  installed browser bundle; Node.js foreground HTTP server on 127.0.0.1.

No separate GitHub Actions workflow or custom release distribution. The
server builds its UI during Scoop installation from the upstream source
archive, using the existing Node.js dependency. Installation needs npm
registry access; running the flasher must not need internet access.

## Sources

- [Stable release v0.7.1](https://github.com/espressif/esptool-js/releases/tag/v0.7.1)
- [Pinned source d5b779b](https://github.com/espressif/esptool-js/tree/d5b779b0314bdec367125f4c7e3c6d2206b14311)
- [Official example](https://github.com/espressif/esptool-js/tree/v0.7.1/examples/typescript)
- [Official demo](https://espressif.github.io/esptool-js/)

Library archive size: 265785 bytes; release API reports SHA-256
`2fec38259eaeb65aacfac87806625c2da6d2296da59c6dfaee7debba9f63f6b9`.
This digest is upstream metadata, NOT independently verified. Do not copy
it into the active manifest before downloading and inspecting the file.
The source ZIP also needs independent verification.

## Install-time build

The server manifest template downloads the tagged source ZIP; it expects
the scripts to be moved to `scripts/esptool-js-server/` when activated.
The source has a root npm lockfile, but the example has no committed
lockfile. The draft build resolves a separate frontend lock and installs
exact direct dependency versions with lifecycle scripts disabled. The
resulting lock must be reviewed and pinned before publishing. Do not
silently accept dependency changes. No custom workflow is required.

The server snapshots the library bundle at startup and refuses a version
mismatch. Update the two packages together; a Scoop dependency does not
express an exact version constraint. The browser handles serial access and
firmware files, not the HTTP server. No service, LAN listener, or automatic
flash operation. Browser permission and device driver requirements remain.

## Verification gates

- Download both official archives, inspect their contents and independently
  hash them. GitHub DNS was unavailable in the analysis environment.
- Review dependencies, especially old xterm, CryptoJS and Bootstrap assets,
  licenses and generated lock. The old jQuery and Bootstrap JS are not
  needed by this draft and are removed from the page.
- Test the full build with the actual current gesu/NodeJS-LTS runtime and
  verify no remote requests in the UI.
- Test Scoop install, shortcuts, update, uninstall, version checks,
  TLS, SHA256SUMS, VirusTotal and real Web Serial access on Windows.
- Add the two package pages and README rows, then move TODO entries to DONE
  only when their manifests are activated. Icon work remains open.

The templates deliberately omit valid hashes and are outside bucket/.
The adapted installer and actual frontend build have not been executed.
