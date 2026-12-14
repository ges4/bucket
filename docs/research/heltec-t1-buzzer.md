# Heltec Mesh Node T1: unexpected beeping

Research date: 14 December 2026. Trigger: the maintainer reported that a Mesh Node T1 beeps. The installed firmware and version, sound pattern, battery state and circumstances were not supplied. No physical device was tested, and the root cause remains open.

## Hardware

[Heltec's product page](https://heltec.org/project/mesh-node-t1) and the [Meshtastic hardware guide](https://meshtastic.org/docs/hardware/devices/heltec-automation/mesh-node/) identify the T1 as an nRF52840/SX1262 device with an integrated buzzer, GNSS, IMU and TFT display. A beep alone is not evidence of a fault. Do not confuse the T1 with the T114, T096 or WiFi LoRa 32 V3.

## Meshtastic

The [External Notification module](https://meshtastic.org/docs/configuration/module/external-notification/) can sound alerts on incoming text messages or messages containing the ASCII bell character (0x07). `nag_timeout` controls the duration of repeated alerts; zero disables repetition. PWM notifications use the configured `device.buzzer_gpio`. The current documentation is for Meshtastic 2.8; check the installed version before assuming identical labels or defaults.

In the Android app, open **Settings > External Notification**; on Apple clients, open **Settings > Module Configuration > External Notification**. Turn off **Alert Message Buzzer** and **Alert Bell Buzzer** to test whether message alerts cause the sound. Leave other notification outputs alone initially.

Read settings with the Meshtastic Python CLI on the locally connected node:

```powershell
meshtastic --info
meshtastic --get external_notification
meshtastic --get device.buzzer_gpio
```

To disable only the two buzzer notification flags:

```powershell
meshtastic --set external_notification.alert_message_buzzer false --set external_notification.alert_bell_buzzer false
```

To test the whole module if the sound continues (this also disables other external alerts):

```powershell
meshtastic --set external_notification.enabled false
```

Record the original values and restore them after diagnosis if desired. Changes may reboot the node. These flags do not necessarily mute UI sounds, boot tones or other firmware features. Do not guess GPIO numbers or change polarity without the T1 schematic and the exact firmware variant.

## MeshCore

The [1.19.0 release notes](https://blog.meshcore.io/2026/12/03/release-1-19-0) (3 December 2026) list the companion buzzer command introduced by [PR #3603](https://github.com/meshcore-dev/MeshCore/pull/3603). The [official companion CLI](https://docs.meshcore.io/companion_cli/) documents the following commands for supported buzzer-equipped builds:

```text
ver
get buzzer
set buzzer off
get buzzer
```

Restore with `set buzzer on` if appropriate. This is a companion CLI, not an arbitrary chat message or a repeater command. It shares the device UI's buzzer setting; availability on the exact T1 build and actual muting behavior remain untested. Do not reflash merely to try this command without checking board support and backing up settings and keys.

## Heltec Find & Track

The [official system menu guide](https://wiki.heltec.org/docs/platform/f%26t/qs/system) documents a **Buzzer** toggle for supported hardware. From the home screen, double-press the navigation button, select **System**, hold the navigation button to enter the menu, then disable **Buzzer** if present. This applies to F&T, not Meshtastic.

## Diagnose before concluding

| Observation | Next check |
|---|---|
| Beeps coincide with incoming text | Compare message timestamps; test the two Meshtastic buzzer flags or the relevant firmware's notification setting. |
| Repeated bursts after a message | Check `nag_timeout` on Meshtastic; press the user button to see whether the alert stops. |
| Sound coincides with button use or startup | Check whether the installed firmware implements UI or startup sounds; these are hypotheses, not confirmed T1 behavior. |
| Repeated startup screen or Bluetooth reconnects | Check for reboot loops, power instability and serial logs where supported. |
| Sound only during charging | Compare behavior on battery and a known-good cable/charger if there is no abnormal heat, smell or swelling. |
| Continuous tone or sound after shutdown | Disconnect USB power, stop using the device if it is hot, swollen or smells unusual, and contact the vendor. A shut-down display alone does not prove the device is powered off. |

For the next occurrence, record the firmware family and full version, time and duration, whether the tone is continuous or patterned, screen state, recent messages or button presses, USB/battery state, and whether muting or a normal restart stops it. A short audio recording and sanitized serial logs would help. Never publish channel keys or private messages in a public issue or this repository.

## Status

Open: integrated buzzer and documented firmware controls are confirmed; the cause of the reported sound is not. No T1-specific firmware fix, defective component or successful mitigation has been established. No manifest or firmware changes were made.

[Back to research](README.md)
