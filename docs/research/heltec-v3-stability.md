# Heltec WiFi LoRa 32 V3: long-running firmware stability

Research date: 14 December 2026. Trigger: the maintainer's V3 used to become unresponsive every few days. Its firmware version, hardware revision, power source, operating role and the interfaces affected at the time of failure were not recorded. No physical board was tested for this research.

## Meshtastic

| Source | Observation | Resolution |
|---|---|---|
| [Discussion #4179](https://github.com/meshtastic/firmware/discussions/4179) | Network reachability problems on multiple boards; a V3 owner reported similar symptoms on 2.5.15. | Mixed Wi-Fi, MQTT and relay symptoms; no single root cause established. |
| [Issue #8066](https://github.com/meshtastic/firmware/issues/8066) | V3 freezes/reboots on 2.6.11. A project member reported heap-exhaustion fixes in 2.7.9 on 21 September 2025. | The reporter reached three days of uptime on 2.7.10 and closed the issue as completed on 27 September 2025. Another V3 owner still experienced reboots after a full erase and installation of 2.7.10. |
| [Issue #7706](https://github.com/meshtastic/firmware/issues/7706) | V3.2 crashed with an active TCP client on 2.6/2.7; the display and buttons sometimes remained responsive while TCP was unavailable. | Reporter observed three days of uptime on 2.7.10 and closed as completed on 1 October 2025. This supports a fix for that reported configuration, not every V3 lockup. |
| [Issue #8783](https://github.com/meshtastic/firmware/issues/8783) | Primarily a missed-button-press issue; a V3 owner also reported message-triggered freezes on 2.7.18 in February 2026. | Automatically closed as not planned on 20 November 2026; a later commit reference concerns button responsiveness, not proof of a fix for message-triggered freezes. |

As checked on 14 December 2026, the [official flasher](https://flasher.meshtastic.org/) offers 2.7.26.54e0d8d Beta; 2.8.3 is the newer alpha release (see [upstream releases](https://github.com/meshtastic/firmware/releases) and [release index](https://nodakmesh.org/meshtastic/releases)). A nightly 2.8.4 build also exists, but is not a suitable initial reliability baseline. The 2.7.9 heap fixes and the successful 2.7.10 follow-up tests are evidence of improvement. No release note or long-duration test found in this review establishes that all V3 lockups have been eliminated in 2.7.26 or 2.8.3.

## MeshCore

[Issue #1785](https://github.com/meshcore-dev/MeshCore/issues/1785) describes a Heltec V3 repeater on 1.13 that worked in an isolated test mesh but stopped answering direct pings and missed traffic in a large live mesh. Other V3 repeaters on 1.10 reportedly worked in the same mesh; a RAK4631 on 1.12 showed similar trouble. Mesh traffic and a firmware regression were suggested, but neither was established as the cause. The issue was closed as not planned by the stale bot on 18 August 2026, not after a verified fix.

The current [MeshCore 1.19.0 release notes](https://blog.meshcore.io/2026/12/03/release-1-19-0) are dated 3 December 2026. This review found no explicit confirmation in those notes that the #1785 failure was fixed. Test the correct V3 firmware variant and intended role; do not assume companion and repeater behaviour is interchangeable.

## Distinguish the symptoms before diagnosing

| Observation | What to investigate |
|---|---|
| TCP/Wi-Fi or Bluetooth stops responding, but OLED/button and LoRa still work | Transport/client failure, connection handling, sleep configuration; not necessarily a full MCU lockup. |
| Uptime returns to zero or serial shows a new boot | Reset reason, panic/backtrace, watchdog, heap exhaustion or power instability. |
| All interfaces and button stop responding until manual reset | Possible firmware deadlock, hardware/power fault or other system-wide failure; record serial output before resetting. |
| Failure only in the live mesh | Traffic load, node count, MQTT/client usage and radio activity; compare with an isolated baseline. |
| USB COM port remains present while firmware is unresponsive | The separate CP210x bridge can remain enumerated even when ESP32 firmware is not responding. See [USB serial research](heltec-v3-usb.md). |

## Proposed verification on the maintainer's board

1. Record the board revision, exact firmware build, role, power supply, battery, configuration (including MQTT, Wi-Fi, BLE and power saving), and typical interval between failures. Back up configuration, channel keys and identity as applicable; keep secrets out of public logs.
2. Start with Meshtastic 2.7.26 Beta from the official flasher or MeshCore 1.19.0 for the intended role. A clean flash is a useful controlled test only after a verified backup; erase operations can remove settings and keys. Use the correct V3 target and locally permitted radio settings.
3. Run for at least 7–14 days on a known-good power supply under the normal mesh load. Record uptime, unexpected resets, available heap if exposed, periodic LoRa reachability, and client availability separately. Save timestamped serial logs and reset reason where possible. Do not equate an enumerated COM port or a lit OLED with a responsive node.
4. If it fails, vary one factor at a time (power source, Wi-Fi/TCP client, MQTT, BLE, role, traffic level or firmware build). Compare equal observation periods; avoid scheduled reboot workarounds during the diagnostic run because they can hide the failure.
5. Record the exact observed failure and recovery method, redact credentials and private channel data, and attach logs to a relevant upstream issue if reproducible.

A successful 14-day test would support stability for that unit and configuration, not a universal fix. The historical symptom remains unresolved for the maintainer's specific hardware until it is reproduced or tested under comparable conditions.

[Back to research](README.md)
