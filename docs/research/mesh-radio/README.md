# Mesh radio ecosystems and hardware

Research date: 15 December 2026. A consolidated record of the discussion about Meshtastic alternatives, broad firmware coverage, development and flashing, and simple standalone communicators. It covers software, physical transports and hardware separately. No purchase, hardware test or firmware change was made.

| Page | Scope |
| --- | --- |
| [Alternatives](alternatives.md) | Independent LoRa systems, experimental projects, MeshCore variants, Reticulum, amateur radio, offline messengers, IP networks and commercial systems |
| [Hardware and firmware coverage](hardware.md) | Board selection, historical compatibility tables, keyboard terminals, chip families, firmware testing matrix and candidate laboratory |
| [Development and multi-boot](development.md) | Arduino, PlatformIO, ESP-IDF, Ripple lineage, libraries, Launcher, LoRaHAM and modular radio bench |
| [MeshApp crash consistency](meshapp-crash-consistency.md) | Profile persistence, title bar and controlled write interruption |
| [Accessible standalone pagers](accessible-pagers.md) | Simple phone-free two-way communication, Cyrillic, preset replies, commercial shortlist and dedicated pager prototype |

## Evidence and boundaries

This is a research inventory, not an exhaustive audit. The original conversation contained provisional compatibility claims and live catalogue counts. Keep them as leads, not guarantees. Upstream documentation for MeshCore Ninja, original Ripple, RippleCore, Launcher and LoRaHAM Pi Control was reopened during consolidation; most other links and individual build targets were not re-audited. A source tree or catalogue entry is not evidence that a specific binary works on an exact board. No licence, firmware hash, radio compliance or physical usability test is implied by listing a project.

Track independent network families separately from UI forks and firmware roles. LoRa is a physical modulation, not an interoperability guarantee. A Linux radio stack and a microcontroller firmware are different deployment models. For experiments, maximize compatible platforms and reproducible recovery; for daily communication, prioritize proven delivery and usability rather than firmware count.

Related bucket material: [mesh node USB drivers](../mesh-node-usb-drivers.md), [embedded board coverage](../embedded-board-coverage.md), [Heltec V3 stability](../heltec-v3-stability.md), [Heltec T1 buzzer](../heltec-t1-buzzer.md), and mesh radio / Reticulum candidates in [TODO.md](../../../TODO.md). No new Scoop packages or TODO changes are proposed by this documentation-only update.

[Back to research](../README.md)

## Remaining tasks

- [x] **Launcher packaging**: [103 board-specific image packages](../../packages/launcher-all.md), aggregate and alias; verified release asset digests and sizes.
- [ ] **Launcher validation**: [development and multi-boot](development.md#launcher-and-multi-boot): Windows lifecycle, actual Scoop checkver/autoupdate, API load, VirusTotal and board compatibility/recovery tests. No automatic hardware writes.

### Mesh radio clients

- [x] **MeshCore CLI packaging**: prepared [MeshCore-CLI](../../packages/meshcore-cli.md) 1.6.18, verified the official PyPI wheel SHA-256, both entry points and Linux smoke tests; private uv-managed Python.
- [ ] **MeshCore CLI validation**: clean Windows unattended install, both shims and shortcut, serial/TCP/BLE and raw repeater console, data preservation, conflict checks, forced autoupdate, update/uninstall and VirusTotal. No UniGetUI icon requested.

- [x] **MeshMonitor packaging**: added [MeshMonitor](../../packages/meshmonitor.md) 4.18.3, extracted official Windows x64 NSIS, bundled Node/Apprise, verified GitHub SHA-256, stable asset-gated checkver and digest autoupdate.
- [x] **MeshMonitor RC packaging**: prepared [MeshMonitor-rc](../../packages/meshmonitor-rc.md) 4.18.3-rc8; official NSIS extraction and SHA-256 verified; numeric RC selection, shared installation checks and mutual channel conflicts. Both channels suggest the optional global WebView2 runtime.
- [ ] **MeshMonitor RC validation**: clean Windows installation, WebView2 prerequisite and suggestion, tray/children, shared data and channel conflicts, backup/restore across versions, forced autoupdate, update/uninstall and VirusTotal.
- [x] **MeshMonitor dashboard smoke check**: a Windows screenshot on 18 December 2026 shows the 4.18.3 dashboard at localhost:8080; anonymous session, default source disabled, no radio connection demonstrated.
- [ ] **MeshMonitor validation**: clean Windows unattended install on a prepared WebView2 system; runtime detection; tray/dashboard launch; external-install and data-lock safeguards; child shutdown; update/database preservation; uninstall; forced autoupdate; VirusTotal. No UniGetUI icon requested.

Candidates from [meshtastic.ru/cliens/](https://meshtastic.ru/cliens/), checked on 15 Dec 2026. None of the following was found in the bucket, Main or Extras by code search; the all-bucket search on scoop.sh requires JavaScript and was inconclusive. The existing Meshtastic-CLI and planned Meshtastic-Web-Flasher are separate products.

- [ ] **Meshtastic-Network-Management-Client-Pre validation**: Windows install/launch/BLE, shared settings, conflicts, autoupdate, uninstall, VirusTotal and original UniGetUI icon.
- [ ] **Meshtastic-Network-Management-Client validation**: Windows install/launch/serial/TCP, shared settings, conflicts, autoupdate, uninstall, VirusTotal and original UniGetUI icon.
- [ ] Complete [MeshApp crash consistency](meshapp-crash-consistency.md#remaining-tasks).
- [ ] **MeshApp validation**: verify Scoop install/extraction, GUI and RPC launch, payload bypass and update notifications, H2 data, native BLE/serial, channel/external-install conflicts, forced autoupdate, uninstall, VirusTotal and original UniGetUI icon.
- [ ] **MeshApp-Unstable validation**: verify Scoop install/extraction, GUI and RPC launch, payload bypass and update notifications, H2 data, native BLE/serial, channel/external-install conflicts, forced autoupdate, uninstall, VirusTotal and original UniGetUI icon.
- [ ] **Contact**: [pdxlocations/contact](https://github.com/pdxlocations/contact), [PyPI](https://pypi.org/project/contact/). Latest visible PyPI release 1.7.4 (28 Oct 2026), universal `contact-1.7.4-py3-none-any.whl` with provenance pointing to commit `f375d788f16256c48be4a54396e5bd1a2aff2db8`; exact source confirms GPL-3.0-only, Python >=3.9,<3.15, meshtastic >=2.7.5,<3.0.0, entry point `contact.__main__:start`, separate Windows requirement `windows-curses`. Prefer private uv-managed Python 3.13 and the verified PyPI wheel. `CONTACT_CONFIG_ROOT` must point to an existing writable directory; upstream defaults to writable package directory then `~/.contact_client` then temporary directory. Config stores absolute paths for `client.db`, `client.log` and `node-configs/`, so wrapper must set a stable actual persist path before import (not version directory), preserve arguments and exit status; no global environment change. Custom sounds reside inside upstream package and need separate migration/persistence review. Use `--help`, `--version`, import checks and `--demo-screenshot` (fake interface, separate demo DB) for Windows tests. Check shim conflicts using shared helper, data locks and local/global behavior. Main/Extras and bucket source search found no matching manifest; all-bucket search inconclusive. Direct PyPI API DNS resolution fails in execution environment and web page returns client challenge; obtain wheel URL, size, SHA-256, metadata and archive listing from maintainer before writing manifest. VirusTotal and autoupdate pending.
- [ ] **Meshtastic-Desktop**: [Meshtastic-Android](https://github.com/meshtastic/Meshtastic-Android) also ships a Kotlin/Compose desktop client, with Windows MSI/EXE in its releases (upstream README lists v2.8.5 as the current release). Separate from MNMC. Check licence, desktop asset versions, architectures, bundled JVM, data directory, updater and file associations.
- [ ] **Meshtastic-Web**: [official client](https://client.meshtastic.org/), [source](https://github.com/meshtastic/web). Investigate a locally served commit-pinned web build vs a launcher for the official HTTPS site; verify licence, browser requirements, Web Serial/BLE, persistence and updates. Keep separate from Meshtastic-Web-Flasher.
- [ ] **GTK-Meshtastic-Client**: [GitLab](https://gitlab.com/kop316/gtk-meshtastic-client/), Linux GTK client. Check licence, dependencies and whether a supported Windows build or feasible MSYS2 build exists; otherwise move to NOT-PLANNED.
- [ ] **SocialMesh**: [official site](https://socialmesh.app/), currently distributed for Android and iOS, no Windows client advertised. Verify desktop plans, licence and distribution; if mobile-only, move to NOT-PLANNED.
- [ ] **Meshtastic-Android**: [upstream](https://github.com/meshtastic/Meshtastic-Android), Android APK; verify whether there is any useful Windows packaging distinct from Meshtastic-Desktop. Otherwise move the APK-only entry to NOT-PLANNED.
- [ ] **Meshtastic-Apple**: [upstream](https://github.com/meshtastic/Meshtastic-Apple), Apple platforms; check licence and supported platforms; if no Windows build, move to NOT-PLANNED.
