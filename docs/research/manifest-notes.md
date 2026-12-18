# Manifest notes cleanup

## Scope

Snapshot: `5637da8`, 18 December 2026. All 531 JSON manifests were inspected for development and verification status in `notes`: 528 active and 3 deprecated. The cleanup changes notes in 40 active manifests and one deprecated manifest. Previous statements are retained as historical records on package pages; existing research and validation checklists remain authoritative. No verification result was upgraded by removing text from notes.

Standalone Windows/VirusTotal status, test summaries, internal workflow details and future packaging tasks moved to documentation. Mixed entries retain applicable prerequisites, architecture and data behavior, disabled updates, unsupported components and security warnings. Uncertain data paths were not converted to established paths. No download URL, hash, version, dependency, hook, architecture selection or installer behavior changes.

Concrete warnings remain, including PixelFlasher and bareiron detections, bareiron CVEs, ST-LINK kernel signing restrictions, unsigned/unofficial SP Flash Tool provenance, obsolete Electron/OpenSSL and flashing hazards. The statement about bareiron's missing independent audit moved to documentation while the notes continue to warn that a later source fix does not establish packaged-binary safety.

Publication integration also preserved the concurrently added SQLite package and rechecked its notes. The final tree contains 532 manifests; SQLite adds no maintenance-status finding.

## Changed manifests

| Manifest | Changed notes entries | Historical record |
|---|---:|---|
| [`bucket/AniCraft.json`](../../bucket/AniCraft.json) | 2 | [Verification record](../packages/anicraft.md#historical-verification-record) |
| [`bucket/Arduino-Lab-for-MicroPython.json`](../../bucket/Arduino-Lab-for-MicroPython.json) | 1 | [Verification record](../packages/arduino-lab-for-micropython.md#historical-verification-record) |
| [`bucket/ArtCraft-Launcher.json`](../../bucket/ArtCraft-Launcher.json) | 1 | [Verification record](../packages/artcraft-launcher.md#historical-verification-record) |
| [`bucket/ArtCraft.json`](../../bucket/ArtCraft.json) | 1 | [Verification record](../packages/artcraft.md#historical-verification-record) |
| [`bucket/BOSSA-Seeeduino.json`](../../bucket/BOSSA-Seeeduino.json) | 2 | [Verification record](../packages/bossa-seeeduino.md#historical-verification-record) |
| [`bucket/CADCraft.json`](../../bucket/CADCraft.json) | 1 | [Verification record](../packages/cadcraft.md#historical-verification-record) |
| [`bucket/Codecraft-Lite.json`](../../bucket/Codecraft-Lite.json) | 1 | [Verification record](../packages/codecraft-lite.md#historical-verification-record) |
| [`bucket/Craft-Anything.json`](../../bucket/Craft-Anything.json) | 1 | [Verification record](../packages/craft-anything.md#historical-verification-record) |
| [`bucket/DeckCraft.json`](../../bucket/DeckCraft.json) | 1 | [Verification record](../packages/deckcraft.md#historical-verification-record) |
| [`bucket/DesignCraft.json`](../../bucket/DesignCraft.json) | 1 | [Verification record](../packages/designcraft.md#historical-verification-record) |
| [`bucket/EffectCraft.json`](../../bucket/EffectCraft.json) | 2 | [Verification record](../packages/effectcraft.md#historical-verification-record) |
| [`bucket/Embedded-Drivers-All.json`](../../bucket/Embedded-Drivers-All.json) | 1 | [Verification record](../packages/embedded-drivers-all.md#historical-verification-record) |
| [`bucket/FigCraft.json`](../../bucket/FigCraft.json) | 1 | [Verification record](../packages/figcraft.md#historical-verification-record) |
| [`bucket/FilmCraft.json`](../../bucket/FilmCraft.json) | 1 | [Verification record](../packages/filmcraft.md#historical-verification-record) |
| [`bucket/GridCraft.json`](../../bucket/GridCraft.json) | 1 | [Verification record](../packages/gridcraft.md#historical-verification-record) |
| [`bucket/LightCraft.json`](../../bucket/LightCraft.json) | 1 | [Verification record](../packages/lightcraft.md#historical-verification-record) |
| [`bucket/MATLAB-Experimental.json`](../../bucket/MATLAB-Experimental.json) | 3 | [Verification record](../packages/matlab-experimental.md#historical-verification-record) |
| [`bucket/MaterialCraft.json`](../../bucket/MaterialCraft.json) | 1 | [Verification record](../packages/materialcraft.md#historical-verification-record) |
| [`bucket/MeshApp-Unstable.json`](../../bucket/MeshApp-Unstable.json) | 1 | [Verification record](../packages/meshapp-unstable.md#historical-verification-record) |
| [`bucket/MeshApp.json`](../../bucket/MeshApp.json) | 1 | [Verification record](../packages/meshapp.md#historical-verification-record) |
| [`bucket/Meshtastic-Network-Management-Client-Pre.json`](../../bucket/Meshtastic-Network-Management-Client-Pre.json) | 1 | [Verification record](../packages/meshtastic-network-management-client-pre.md#historical-verification-record) |
| [`bucket/Meshtastic-Network-Management-Client.json`](../../bucket/Meshtastic-Network-Management-Client.json) | 1 | [Verification record](../packages/meshtastic-network-management-client.md#historical-verification-record) |
| [`bucket/PdfCraft.json`](../../bucket/PdfCraft.json) | 1 | [Verification record](../packages/pdfcraft.md#historical-verification-record) |
| [`bucket/PhotoCraft.json`](../../bucket/PhotoCraft.json) | 1 | [Verification record](../packages/photocraft.md#historical-verification-record) |
| [`bucket/SEGGER-J-Link.json`](../../bucket/SEGGER-J-Link.json) | 1 | [Verification record](../packages/segger-j-link.md#historical-verification-record) |
| [`bucket/SP-Flash-Tool-5.json`](../../bucket/SP-Flash-Tool-5.json) | 3 | [Verification record](../packages/sp-flash-tool-5.md#historical-verification-record) |
| [`bucket/SP-Flash-Tool-6.json`](../../bucket/SP-Flash-Tool-6.json) | 3 | [Verification record](../packages/sp-flash-tool-6.md#historical-verification-record) |
| [`bucket/ST-LINK-USB-Driver.json`](../../bucket/ST-LINK-USB-Driver.json) | 1 | [Verification record](../packages/st-link-usb-driver.md#historical-verification-record) |
| [`bucket/SenseCAP-Node-Configuration-Tool.json`](../../bucket/SenseCAP-Node-Configuration-Tool.json) | 2 | [Verification record](../packages/sensecap-node-configuration-tool.md#historical-verification-record) |
| [`bucket/SenseCAP-One-Configuration-Tool.json`](../../bucket/SenseCAP-One-Configuration-Tool.json) | 2 | [Verification record](../packages/sensecap-one-configuration-tool.md#historical-verification-record) |
| [`bucket/Sensor-Hub-Configuration-Tool-NG.json`](../../bucket/Sensor-Hub-Configuration-Tool-NG.json) | 2 | [Verification record](../packages/sensor-hub-configuration-tool-ng.md#historical-verification-record) |
| [`bucket/SiLabs-CP210x-Driver.json`](../../bucket/SiLabs-CP210x-Driver.json) | 1 | [Verification record](../packages/silabs-cp210x-driver.md#historical-verification-record) |
| [`bucket/SoundCraft.json`](../../bucket/SoundCraft.json) | 1 | [Verification record](../packages/soundcraft.md#historical-verification-record) |
| [`bucket/TextureCraft.json`](../../bucket/TextureCraft.json) | 1 | [Verification record](../packages/texturecraft.md#historical-verification-record) |
| [`bucket/USB-Debug-Drivers-All.json`](../../bucket/USB-Debug-Drivers-All.json) | 1 | [Verification record](../packages/usb-debug-drivers-all.md#historical-verification-record) |
| [`bucket/VectorCraft.json`](../../bucket/VectorCraft.json) | 1 | [Verification record](../packages/vectorcraft.md#historical-verification-record) |
| [`bucket/WordCraft.json`](../../bucket/WordCraft.json) | 1 | [Verification record](../packages/wordcraft.md#historical-verification-record) |
| [`bucket/bareiron.json`](../../bucket/bareiron.json) | 1 | [Verification record](../packages/bareiron.md#historical-verification-record) |
| [`bucket/cosmocc.json`](../../bucket/cosmocc.json) | 2 | [Verification record](../packages/cosmocc.md#historical-verification-record) |
| [`bucket/curl-impersonate.json`](../../bucket/curl-impersonate.json) | 1 | [Verification record](../packages/curl-impersonate.md#historical-verification-record) |
| [`deprecated/MATLAB.json`](../../deprecated/MATLAB.json) | 2 | [Verification record](../packages/matlab-experimental.md#historical-verification-record) |

## Completed checks

- [x] Parse all active/deprecated manifest JSON and validate changed manifests against Scoop's schema.
- [x] Confirm that only `notes` changed inside manifests and versions, URLs, hashes and installation behavior are identical.
- [x] Preserve each previous notes statement in the linked package record, including deprecated MATLAB's status.
- [x] Preserve concrete security and operational warnings; do not turn untested behavior into confirmed support.
- [x] Recheck all manifest notes for the audited status phrases and review remaining matches in context.
- [x] Check Markdown destinations and the patch for whitespace errors.

These are static content checks. This cleanup does not perform new Windows lifecycle, hardware or VirusTotal tests. Existing package research retains those outstanding checks; no duplicate validation checklist is introduced here.
