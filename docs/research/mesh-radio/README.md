# Mesh radio ecosystems and hardware

Research date: 15 December 2026. A consolidated record of the discussion about Meshtastic alternatives, broad firmware coverage, development and flashing, and simple standalone communicators. It covers software, physical transports and hardware separately. No purchase, hardware test or firmware change was made.

| Page | Scope |
| --- | --- |
| [Alternatives](alternatives.md) | Independent LoRa systems, experimental projects, MeshCore variants, Reticulum, amateur radio, offline messengers, IP networks and commercial systems |
| [Hardware and firmware coverage](hardware.md) | Board selection, historical compatibility tables, keyboard terminals, chip families, firmware testing matrix and candidate laboratory |
| [Development and multi-boot](development.md) | Arduino, PlatformIO, ESP-IDF, Ripple lineage, libraries, Launcher, LoRaHAM and modular radio bench |
| [Accessible standalone pagers](accessible-pagers.md) | Simple phone-free two-way communication, Cyrillic, preset replies, commercial shortlist and dedicated pager prototype |

## Evidence and boundaries

This is a research inventory, not an exhaustive audit. The original conversation contained provisional compatibility claims and live catalogue counts. Keep them as leads, not guarantees. Upstream documentation for MeshCore Ninja, original Ripple, RippleCore, Launcher and LoRaHAM Pi Control was reopened during consolidation; most other links and individual build targets were not re-audited. A source tree or catalogue entry is not evidence that a specific binary works on an exact board. No licence, firmware hash, radio compliance or physical usability test is implied by listing a project.

Track independent network families separately from UI forks and firmware roles. LoRa is a physical modulation, not an interoperability guarantee. A Linux radio stack and a microcontroller firmware are different deployment models. For experiments, maximize compatible platforms and reproducible recovery; for daily communication, prioritize proven delivery and usability rather than firmware count.

Related bucket material: [mesh node USB drivers](../mesh-node-usb-drivers.md), [embedded board coverage](../embedded-board-coverage.md), [Heltec V3 stability](../heltec-v3-stability.md), [Heltec T1 buzzer](../heltec-t1-buzzer.md), and mesh radio / Reticulum candidates in [TODO.md](../../../TODO.md). No new Scoop packages or TODO changes are proposed by this documentation-only update.

[Back to research](../README.md)
