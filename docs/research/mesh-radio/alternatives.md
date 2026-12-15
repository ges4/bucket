# Alternatives to Meshtastic

Research inventory, 15 December 2026. Meshtastic is the baseline ([source](https://github.com/meshtastic/firmware), [documentation](https://meshtastic.org/docs/)). The following projects were raised in the discussion. Descriptions are screening notes; maintenance status, licences, releases and interoperability must be checked at the time of testing. Entries without a linked upstream require identification before use.

## Direct alternatives

| Project | Transport / scope | Research lead |
| --- | --- | --- |
| [MeshCore](https://github.com/meshcore-dev/MeshCore) ([site](https://meshcore.io/), [flasher](https://flasher.meshcore.io/)) | LoRa messaging | Dedicated repeaters, room servers and companion clients; evaluate firmware and client licences independently. |
| [Reticulum (RNS)](https://github.com/markqvist/Reticulum) ([site](https://reticulum.network/)) | Transport-independent network stack | LoRa via RNode, packet radio and IP links; messaging, files and services via higher layers. |
| [MeshCom 4.0](https://github.com/icssw-org/MeshCom-Firmware) | LoRa / amateur radio | Messages, positions, telemetry, APRS and HAMNET integration; commonly used around 70 cm. |
| [Må:rse](https://github.com/trixxor/maarse) | LoRa / IP | Candidate new routing protocol, web/Android UI, small files and acknowledgments; [comparison](https://github.com/trixxor/maarse/blob/main/compare.md). Verify real network scale and V4 build. |
| [LoRaptor](https://github.com/smegg99/LoRaptor) | LoRa | Experimental hardware, firmware and app; investigate LoRaMesher dependency. |
| [OSHI Mesh](https://oshi-messenger.com/lora/) ([source](https://github.com/Lastoneparis/OSHI), [flasher](https://oshi-messenger.com/lora/flash/)) | LoRa, Bluetooth, Wi-Fi | Investigate OMP messaging and Meshtastic/MeshCore integration; bridge support is not identical to native over-air compatibility. |
| [Ripple](https://github.com/spleenware/ripple) | LoRa | Historical firmware family including autonomous QWERTY pager, GPS and repeaters; see [development](development.md). |
| [Disaster Radio](https://github.com/sudomesh/disaster-radio) | LoRa, Wi-Fi | Historical experimental disaster communications; current maintenance unverified. |
| [ArmaChat](https://github.com/bobricius/armachat) | LoRa | DIY standalone keyboard communicator, 30/40-key designs; mesh capability and interoperability not established. |
| [RippleCore (R2)](https://github.com/ripplebiz/RippleCore) | LoRa packet-routing library | MIT C++ engine with Heltec V3 examples, not a finished consumer messenger. |

## Other experimental projects

| Project | Lead to investigate |
| --- | --- |
| [MeshStar](https://github.com/MaliosDark/MeshStar) | Claimed cross-network integration with Meshtastic/MeshCore. Verify what is bridged and supported. |
| [MeshTRX](https://github.com/StanislavButkovsky/meshtrx) | LoRa text and Codec2 voice candidate; verify target and legal airtime. |
| [LoRaChat](https://github.com/Jaimi5/LoRaChat) | ESP32/C++, LoRaMesher, network monitoring. |
| [QMesh](https://github.com/faydr/QMesh) | Experimental packetized voice mesh. |
| [MeshCom (dankpool)](https://github.com/dankpool/MeshCom) | Separate ESP32 project, not MeshCom 4.0; investigate AES-256 claim. |
| [ESP-NOW-LoRa-Messenger](https://github.com/Marusko/ESP-NOW-LoRa-Messenger) | Hybrid ESP-NOW/LoRa. |
| [LoRa Mesh](https://github.com/nootropicdesign/lora-mesh) | RadioHead-based network. |
| [Pycom Pymesh](https://github.com/pycom) | Historical Pycom LoRa mesh; exact archived repository and status to locate. |
| [Mesh-NOW](https://github.com/NellowTCS/Mesh-NOW) | ESP-NOW messaging without LoRa. |

## MeshCore ecosystem

The [MeshCore Ninja device catalogue](https://meshcore.ninja/devices/) and [matrix](https://meshcore.ninja/matrix/) provide a starting point for build selection. They do not measure independent protocol diversity. Entries previously discussed (including alternative UIs, roles, launchers and ports):

- MeshCore Reference; MeshCoreNG; MeshCore-Evo; ZephCore; MeshCoreTel; LusoFW; InkCore; Meck; Meshcomod; FieldMesh; MeshCoreTerm; MeshCore Solo; MCLite; Mesh Loader; Offband Mesh; EasySkyMesh; EastMesh; Aurora; BlackJackOS; Fennek; LunarCore; MeshPunk; Saitama; SigurdOS T-Deck; Trail Mate; Wadamesh; MeshCoreGRID; TapTap Firmware; MeshCore PaperUI; MeshCore Low-Power; chiyocore.
- Additional entries visible in the reopened matrix include CubeCell MeshCore, MeshCore mishmesh, Heltec V4.2 Multi-Boot, Meck-P4, multiple Cardputer ADV builds, MeshCore T-Beam 1W and a Wio Tracker L1 Pro port. Check each entry for actual support versus partial or untested status.
- [openHop](https://github.com/openhop-dev): Python-side implementation for Linux/host and gateway experiments; investigate [openhop_core](https://github.com/openhop-dev/openhop_core), Docker and Home Assistant integration.
- [meshmesh](https://github.com/IKrasnodymov/meshmesh): candidate ESP32 UI, offline map and signal radar. Verify protocol and board targets independently.

## Reticulum ecosystem

See the [official software catalogue](https://reticulum.network/manual/software.html). Review exact licensing of each component: the Reticulum License should not automatically be classified as an OSI-approved open-source licence. See the [bucket's pending Reticulum research](../../../TODO.md) for Windows packaging leads.

| Component | Role / verification lead |
| --- | --- |
| RNS, LXMF | Network stack and messaging layer |
| [RNode Firmware](https://github.com/markqvist/RNode_Firmware), RNode Firmware CE | Radio interface firmware; CE/community fork to identify and compare |
| microReticulum | Microcontroller implementation; verify scope and protocol coverage |
| [RetiMesh](https://www.retimesh.net/), [ScotMesh](https://github.com/ScotMesh/microReticulum_Firmware), RTNode-HeltecV4 | Candidate autonomous transport / embedded nodes |
| Ratspeak, Leviculum | Alternative implementations; exact sources and compatibility to verify |
| Ratdeck, Ratcom, Ratspeak Handheld | Autonomous clients / handheld candidates |
| [Sideband](https://github.com/markqvist/Sideband), [MeshChat](https://github.com/liamcottle/reticulum-meshchat), [MeshChatX](https://github.com/Quad4-Software/MeshChatX) | Graphical clients; MeshChatX maintenance/EOL details already tracked in TODO |
| Nomad Network | Terminal client and network services |
| [MeshSat](https://github.com/meshsat/meshsat) | Multi-system gateway candidate; confirm exact supported integrations |

## Amateur-radio systems

Not all are mesh networks. Local licensing, frequency, power, duty-cycle and encryption restrictions must be reviewed; amateur-radio privileges do not permit arbitrary private encrypted traffic.

| System | Use |
| --- | --- |
| [LoRa APRS](https://lora-aprs.org/), [CA2RXU Tracker](https://github.com/richonguzman/LoRa_APRS_Tracker), [CA2RXU iGate](https://github.com/richonguzman/LoRa_APRS_iGate) | Position, messages, telemetry, gateways and digipeaters |
| APRS, AX.25, NET/ROM, ROSE | Packet radio and routing; APRS is not general mesh routing |
| [AREDN](https://www.arednmesh.org/), HAMNET, AMPRNet | Amateur IP / broadband infrastructure; AMPRNet is not a physical radio mesh |
| [Winlink](https://winlink.org/), JS8Call, VARA | Email, HF text and software modem; not direct mesh equivalents |
| M17, FreeDV | Digital voice modes |
| [CATS](https://cats.radio/) | Amateur packet telemetry / protocol |

## Phone-based and local-network messengers

| Project | Transport / caveat |
| --- | --- |
| [Bitchat](https://github.com/permissionlesstech/bitchat) | BLE, Nostr; optional Meshtastic/RNode integration was discussed, but exact client/version support remains open |
| [Briar](https://briarproject.org/) | Bluetooth, Wi-Fi, Tor; offline sync, not universal multihop broadcast |
| [Berty](https://berty.tech/) | Bluetooth/IP candidate |
| [Bridgefy](https://bridgefy.me/) | Bluetooth; review licence and current security design |
| [Airhop](https://airhop.1mindlabs.org/), [Yapmesh](https://yapmesh.com/), [MeshXi](https://meshxi.in/), [Radar](https://www.radar-chat.app/) | Short-range/offline chat candidates; precise routing and transport need validation |
| [Lifeline candidate](https://github.com/Matrix-Share/matrix) | Experimental hybrid network; verify identity of project before classification |
| [Manyverse](https://www.manyver.se/) | Secure Scuttlebutt / local synchronization |
| Meshenger | Local IP communications |
| Serval Mesh, FireChat | Historical Wi-Fi/Bluetooth approaches; FireChat discontinued, current Serval status to check |

## Network infrastructure and building blocks

[LibreMesh](https://libremesh.org/), [B.A.T.M.A.N. Advanced](https://www.open-mesh.org/), OLSR/OLSRv2, Babel and IEEE 802.11s are Wi-Fi/IP or link-layer networking approaches. [Yggdrasil](https://yggdrasil-network.github.io/) and [cjdns](https://github.com/cjdelisle/cjdns) are overlays requiring an underlying link. Zigbee, Thread, Bluetooth Mesh, ESP-WIFI-MESH, painlessMesh and ESP-NOW are additional IoT / local-radio building blocks, not drop-in LoRa messaging firmware. See [development tools](development.md) for libraries.

## Commercial systems

| System | Scope |
| --- | --- |
| goTenna Mesh; goTenna Pro / Pro X2 | Consumer historical product and professional mesh radio |
| Beartooth MK II / Plus | Off-grid communication |
| Silvus StreamCaster; Doodle Labs Mesh Rider; Persistent Systems Wave Relay | Broadband professional MANET |
| Rajant BreadCrumb | Industrial mesh |
| Motorola MOTOTRBO | Professional digital radio; not a direct general-purpose mesh alternative |

Availability, region, licensing and prices were not rechecked during consolidation.

## Investigation order

MeshCore and Reticulum for practical independent networks; MeshStar for interoperability; MeshTRX and QMesh for voice research; Må:rse for a new routing approach; OSHI for phone/LoRa integration; openHop for host-based nodes; MeshCom 4.0 for amateur-radio integration. Preserve the remaining entries as leads rather than implying they are production-ready.

[Back to mesh radio research](README.md)
