# Remote access and out-of-band management

Research date: 16 December 2026. Scope: Windows Scoop candidates, related
server infrastructure, remote-support protocols, firmware management and
external KVM appliances. This is a preliminary source-based inventory,
not a binary audit or approval to add packages.

Tracking: [TODO — Remote access and out-of-band management](../../TODO.md#remote-access-and-out-of-band-management).
Related: [AnyDesk release history](anydesk.md), [package inventory](../../README.md#remote-desktop),
[NOT-PLANNED](../../NOT-PLANNED.md).

## Origin and evidence

A [public comment thread](https://youtube.com/shorts/UO1EFvAw9cU?lc=UgzSJkcqltQJDpTOyvV4AaABAg)
mentions IPMI, Intel AMT, PRO32, Chrome Remote Desktop, VNC, Puppet,
TeamViewer, AnyDesk, RuDesktop, RustDesk and LM-Viewer. The supplied
screenshots are evidence of the comments, not evidence that the products
are blocked, reliable, compatible or secure. The live thread and its
claims about regional restrictions were not independently reproduced.
The additional projects below are comparison candidates.

## Technology boundaries

| Class | Requires functioning target OS | Typical use | Scoop scope |
| --- | --- | --- | --- |
| Remote desktop/support (RDP, VNC, RustDesk, etc.) | Yes, for ordinary operation | Interactive desktop, support | Viewer, host, relay, gateway |
| Fleet configuration/RMM (Puppet, Salt, etc.) | Usually yes | Policy, inventory, configuration | Agent, controller or supported deployment |
| Intel AMT / AMD DASH | No for supported out-of-band functions | Power, inventory, recovery; KVM where supported | Management CLI/GUI and provisioning tools |
| Server BMC (IPMI, Redfish, vendor interfaces) | No | Health, power, firmware management; optional KVM/virtual media | CLI/GUI and SDK tools |
| Network KVM appliance | No, if video/input hardware and management path work | BIOS/UEFI, console, OS recovery | Actual desktop client or maintenance utility, if one exists |
| USB KVM capture/input appliance | No, on the target | Local service console from another host | Host application; network access requires a separate path |

Out-of-band operation still requires compatible equipment, management
power, a working management path, authorization and appropriate firmware
configuration. Neither IPMI nor Redfish implies a graphical console on
every device. KVM, virtual media and power control must be checked
separately. A USB KVM does not become an independent network KVM merely
because its host can run remote desktop software.

## Existing bucket decisions

The README at the research base lists RustDesk, RustDesk-Service,
RustDesk-Server, RustDesk-Server-Service, TeamViewer,
TeamViewer-QuickSupport, TeamViewer-Host, TigerVNC-Viewer,
UltraVNC-Viewer, UltraVNC-Server and UltraVNC-Repeater. Use their existing
package documentation and validation tasks, rather than duplicate
manifests. MobaXterm is also present as a multiprotocol client; Radmin-VPN
is not Radmin remote desktop.

AnyDesk, TeamViewer-Portable, TigerVNC-Server, UltraVNC-Launcher,
Apache Guacamole and Remotely already have TODO entries. The TigerVNC
Windows server maintenance warning and the UltraVNC Launcher licensing
and credential-handling questions remain unresolved. Guacamole and
Remotely require supported deployment models; a Docker deployment is
not a native Windows executable.

MeshCentral remains excluded under NOT-PLANNED: the documented 1.3.2
dependency audit, runtime dependency installation and unresolved
Windows dependency issues are not superseded by this comparison.
MeshCentral's association with AMT does not override that decision.

## Remote desktop and support

### Candidates with selected source checks

| Candidate | Components / source evidence | Packaging questions |
| --- | --- | --- |
| [Aspia](https://aspia.org/download) | Official downloads distinguish Client, Host, Router and Relay; [changelog](https://aspia.org/changelog) also describes portable Quick Support. [Source](https://github.com/dchapyshev/aspia). | Separate components; check release architectures, licence, MSI extraction/silent installation, service ACLs and enrollment. |
| [LiteManager](https://www.litemanager.com/download/) | Official downloads list portable ROMViewer.exe and LMNoIpServer.exe. [Documentation](https://litemanager.com/support/help_en/How_to_use_LiteManager/) distinguishes Viewer, Server and ID router. | Viewer, Server, NoIPServer and QuickSupport candidates; verify exact editions and rights. LM-Viewer in the thread is consistent with LiteManager Viewer. |
| [PRO32 Connect / Joint](https://pro32connect.ru/ru/download/) | [Vendor rebranding announcement](https://blog.pro32connect.ru/connect-stanovitsya-joint/); [Dashboard](https://pro32connect.ru/ru/download/dashboard/). | Identify current product names, agent vs operator dashboard, release metadata and signed installers; investigate migration from Connect. |
| [RuDesktop](https://rudesktop.ru/) | A [developer account](https://ermak.dev/blog/rudesktop-agpl-drama/) and [source overview](https://ermak.dev/open-source/) identify RustDesk client ancestry and a separate server implementation. | Match released client to corresponding source and licence; verify server licensing, deployment and protocol compatibility separately. No independent proof of compliance or RustDesk server interoperability. |
| [HopToDesk](https://www.hoptodesk.com/) | Candidate for open-source/self-hosted comparison. | Verify actual source coverage, independent relay availability, Windows variants, update channels and licences. |
| [DWService](https://www.dwservice.net/) | Browser-operated remote access with agent; agent and hosted infrastructure must be assessed separately. | Verify agent source, service installer, account enrollment, cloud reliance and update control. |
| [Remote Utilities](https://www.remoteutilities.com/) | Viewer, Host, Agent and RU Server are distinct candidate roles. | Verify supported silent installation, licensing, credential storage, service lifecycle and self-hosted server. |
| [Chrome Remote Desktop](https://remotedesktop.google.com/) | Browser-based operator interface and target-side host. | Consider host only where supported, with account prerequisites and consent; no dummy browser-client package. |

Aspia's [Host documentation](https://aspia.org/docs/host.html) identifies
ProgramData configuration and router key configuration. Its
[Router documentation](https://aspia.org/docs/router.html) documents a
Windows MSI and key material; these are leads for packaging, not evidence
that unattended installation, secure defaults or safe removal work.

### Broader candidate inventory

The following entries are discovery leads; exact release availability,
licensing, platform support, cloud dependence and maintenance have not
been individually verified in this pass.

| Group | Projects |
| --- | --- |
| Additional open-source leads | [HelpBuoy](https://github.com/HelpBuoy/HelpBuoy), [Tether](https://github.com/fnpanic/tether), [OpenDesk](https://github.com/treeot/opendesk); distinguish similarly named projects and verify release and licence status. |
| Direct/hosted remote desktop | [NoMachine](https://www.nomachine.com/), [Radmin](https://www.radmin.com/), [AeroAdmin](https://www.aeroadmin.com/), [Ammyy Admin](https://www.ammyy.com/), [TrustViewer](https://trustviewer.com/), [AnyViewer](https://www.anyviewer.com/), [HelpWire](https://www.helpwire.app/), [Supremo](https://www.supremocontrol.com/), [Getscreen.me](https://getscreen.me/) |
| Commercial support and administration | [Splashtop](https://www.splashtop.com/), [ISL Online](https://www.islonline.com/), [Zoho Assist](https://www.zoho.com/assist/), [ScreenConnect](https://screenconnect.com/), RemotePC, GoToMyPC, LogMeIn, BeyondTrust Remote Support, TSplus, Iperius Remote, UltraViewer |
| Additional regional candidates | ToDesk, Sunlogin, Assist (Assistent), Kontur Access, Remotik, TrueConf, 1C-Connect; confirm exact product identity and remote access component. |
| VNC | TightVNC, RealVNC, [noVNC](https://github.com/novnc/noVNC); compare with existing TigerVNC and UltraVNC. Browser-based viewers may not merit a separate Windows package. |
| RDP and multiprotocol | [FreeRDP](https://github.com/FreeRDP/FreeRDP), Windows App, X2Go, Remmina, mRemoteNG, Royal TS, Devolutions Remote Desktop Manager, Apache Guacamole. Verify native Windows builds (in particular Remmina), and do not redistribute Windows inbox RDP/Quick Assist as ordinary standalone binaries. |
| Low-latency streaming | [Sunshine](https://github.com/LizardByte/Sunshine), [Moonlight](https://moonlight-stream.org/), Parsec. Compare desktop, input and latency behavior separately from administrative recovery. |
| Fleet management | [Puppet](https://www.puppet.com/), Salt, Ansible, Tactical RMM, Fleet. Check Windows agent/controller separation, supported server deployment, subscription/licence and privileged enrollment. |

Regional availability and cloud-service continuity need independent
testing under applicable terms; the comment thread does not establish a
restriction in any particular country. Legacy remote-support software
requires an explicit maintenance and security check before admission.

## Intel AMT and AMD DASH

### Intel AMT / vPro

Intel AMT is a firmware/platform capability, not a feature supplied by
every Intel processor with integrated graphics. See Intel's
[getting-started guide](https://www.intel.com/content/www/us/en/developer/articles/guide/getting-started-with-active-management-technology.html)
and [KVM guide](https://www.intel.com/content/www/us/en/docs/active-management-technology/developer-guide/2021/kvm.html).
An operator's computer need not itself support vPro. The target needs
the appropriate hardware, firmware and provisioning.

The claim that a monitor is always required is too broad:
[Intel's headless display support article](https://www.intel.com/content/www/us/en/support/articles/000102051/technologies.html)
explains that an additional display-emulation device may be necessary
if the BIOS lacks KVM-without-video support. Check individual systems,
firmware generation and graphics routing; power/management support is
not the same as KVM support.

| Candidate | Purpose and open questions |
| --- | --- |
| [MeshCommander](https://meshcommander.com/) | AMT management UI; verify maintenance, Windows artifacts and authentication/TLS support. |
| Intel Manageability Commander | Vendor management UI; check current support and replacement status. |
| Intel Endpoint Management Assistant (EMA) | Vendor management server/console; check prerequisites, database and supported server deployment. |
| [Device Management Toolkit](https://github.com/device-management-toolkit) | Former Open AMT Cloud Toolkit; open-source integration components. |
| [RPC / rpc-go](https://github.com/device-management-toolkit/rpc-go) | Target-side provisioning/maintenance client; verify Windows release artifacts, native dependencies and explicit authorization. |
| [RPS](https://github.com/device-management-toolkit/rps), [MPS](https://github.com/device-management-toolkit/mps) | Provisioning and management services; historical split. |
| [Console and deployment](https://github.com/device-management-toolkit/deployment) | Deployment documentation now describes a v3 replacement for the older MPS/RPS split; establish supported current architecture before proposing component packages. |

Do not provision AMT, change firmware, set credentials, disable consent
or enroll endpoints from an ordinary installation. Provisioning is a
separate authorized administrative operation.

### AMD DASH / AMD PRO

AMD's [manageability tools page](https://www.amd.com/en/support/downloads/manageability-tools.html)
documents the Windows AMD Management Console (AMC), cross-platform
DASH CLI and management plugin. Candidate inventory also includes
DASHConfig/DASHConfigRT, AMD Management Plugin, AMD Device Management
Portal, AMD Provisioning Console and the Manageability API. Verify
which are current standalone artifacts versus bundled or legacy tools.
DASH is an out-of-band alternative for compatible AMD PRO platforms;
exact hardware, KVM, BIOS support and provisioning differ from AMT.

**Security gate:** [AMD-SB-9031](https://www.amd.com/en/resources/product-security/bulletin/amd-sb-9031.html),
initially published 9 November 2026, reports two issues affecting
manageability software: CVE-2026-70519 (AMC service authentication,
CVSS 4.0 score 8.3) and CVE-2026-70518 (KVM-related embedded credentials,
score 5.3). AMD specifies these mitigation releases:

| Product | Vendor mitigation version | Release date |
| --- | --- | --- |
| AMD Management Console | 15.0.0.1578 | 2026-10-29 |
| DASH | 9.0.0.838 | 2026-10-29 |
| AMD Manageability API | 9.0.0.839 | 2026-11-06 |

These are vendor-stated mitigation versions, not independently verified
latest releases. Before packaging, check current advisories, official
download metadata, version mapping, signatures, hashes, local service
access controls and regression results. Do not select an affected
older release merely because it is easier to extract.

## IPMI, Redfish and BMC tools

IPMI is a management interface commonly used by server BMCs.
[DMTF Redfish](https://redfish.dmtf.org/about) provides a standardized
web API for management. They may coexist on the same controller.
Redfish is not automatically a replacement for every IPMI function or
a graphical KVM implementation.

| Candidate | Research scope |
| --- | --- |
| [ipmitool](https://github.com/ipmitool/ipmitool), [ipmiutil](https://ipmiutil.sourceforge.net/) | Remote IPMI clients, native Windows builds, remote vs local driver-dependent operation, maintenance. |
| FreeIPMI, OpenIPMI | Linux-oriented tool/library candidates; establish supported Windows paths before creating packages. |
| [Redfishtool](https://github.com/DMTF/Redfishtool), [Python Redfish Utility](https://github.com/DMTF/python-redfish-utility), DMTF Redfish Python library and validators | Python/CLI packaging, pinned dependencies, TLS and credentials; test supported endpoints with read-only requests first. |
| Supermicro IPMIView, IPMICFG, SMCIPMITool, SUM | Vendor GUI/CLI and update tooling; establish Java/native dependencies, OS support and licence gates. |
| Dell iDRAC RACADM and OpenManage | Vendor management clients; verify supported Windows distributions. |
| HPE iLOrest and iLO utilities | Redfish-based CLI and vendor tooling; check Windows distributions and supported generations. |
| Lenovo XClarity OneCLI | Inventory and maintenance CLI; distinguish firmware payloads and tool. |
| ASUS ASMB, ASRock Rack BMC | Identify actual Windows-compatible vendor tools rather than packaging hardware names. |
| [OpenBMC](https://github.com/openbmc/openbmc) | Embedded management firmware project; ecosystem research only, not a Windows desktop package. |

Use an authorized isolated management network, trusted TLS, individual
credentials and least privilege. Inventory queries precede destructive
or state-changing tests. Firmware images, virtual media, power
operations and BMC resets require separate explicit authorization.

## External KVM appliances

| Appliance / project | Class | Windows packaging lead |
| --- | --- | --- |
| [PiKVM](https://pikvm.org/) | Network KVM | Browser management; investigate actual maintenance tools. |
| [JetKVM](https://jetkvm.com/) | Network KVM | Browser management; verify client and updater availability. |
| [Sipeed NanoKVM](https://wiki.sipeed.com/hardware/en/kvm/NanoKVM/introduction.html) | Network KVM | Check model-specific software, firmware and security advisories. |
| [BliKVM](https://blikvm.com/) | Network KVM | Check supported host tooling. |
| [TinyPilot](https://tinypilotkvm.com/) | Network KVM | Check current project and support status. |
| [GL.iNet Comet](https://www.gl-inet.com/products/gl-rm1/) | Network KVM | Check model-specific client, browser access and update tooling. |
| Luckfox PicoKVM, LeafKVM, Pi-Cast | Network KVM discovery leads | Confirm exact product, source, OS support and lifecycle. |
| Raritan Dominion KX, ATEN, Lantronix Spider | Enterprise network KVM | Identify supported clients and hardware generations, including legacy Java dependencies. |
| [Openterface Mini-KVM / KVM-GO](https://openterface.com/) | USB KVM | Native Windows host application available; see below. |
| DezKVM | USB KVM discovery lead | Confirm exact product identity and host software before packaging. |

The distinction is the management path, not whether the appliance is
marketed as a remote desktop device. Check whether each model supports
ATX power control, virtual media, EDID/headless display, network
authentication, TLS, local-only operation and supported updates;
none of those features is assumed universal.

### Openterface_QT

The [vendor app documentation](https://docs.openterface.com/app/kvm/)
lists a cross-platform Qt host app covering Mini-KVM, KVM-Go and
uConsole. The [source](https://github.com/TechxArtisanStudio/Openterface_QT)
and [releases](https://github.com/TechxArtisanStudio/Openterface_QT/releases)
describe Windows AMD64 installers. The [build guide](https://github.com/TechxArtisanStudio/Openterface_QT/blob/main/docs/BUILD.md)
also documents ARM64 installer and portable CI artifacts. CI artifacts
are not necessarily stable public release assets; verify availability,
retention and checksums before relying on them.

This is a promising actual Windows software package, distinct from
the physical KVM. Inspect Qt/runtime dependencies, installer payload,
architecture-specific availability, video capture and USB/HID access,
driver requirements, settings and supported firmware tools. A portable
variant is justified only by an actual supported portable artifact or
verified independent extraction. Firmware flashing must remain an
explicit separate maintenance action.

## Packaging and validation plan

1. Inventory all existing manifests and other Scoop buckets; distinguish
   real packages, aliases, open TODOs and exclusions.
2. For each candidate capture upstream identity, edition, licence
   (including source/relay/server differences), supported architectures,
   artifact URL, release/version metadata and maintenance status. Check
   official hashes, Authenticode, extracted binaries and VirusTotal;
   do not reuse historical hashes for new artifacts.
3. Prefer a versioned direct payload, safe extraction, dependencies and
   automatic preparation in pre_install. Use explicit package variants
   for portable/client/host/server/service components when justified,
   not mandatory custom environment-variable selectors.
4. Distinguish unattended **installation** from unattended remote access.
   Never auto-enroll a device, authorize an operator, expose a listener,
   create default credentials or bypass required consent. For services,
   use the repository's global-install rule, inspect ACLs and ownership,
   preserve unrelated services and use only supported silent switches.
5. Check updater ownership, settings persistence, log and credential
   handling, firewall policy, conflicts with external installations,
   update/uninstall behavior, and preservation of foreign data.
6. Test clean Windows installs with no interactive input and bounded
   timeouts, then test authenticated operation only in isolated
   environments. Test x86/x64/ARM64 where upstream supports them,
   disconnected/failed downloads, service lifecycle, restart, upgrades
   and safe removal. Test hardware capability only on authorized devices.
7. For Linux-only server components or browser-only appliances, document
   supported Docker/WSL deployment or client prerequisites instead of
   claiming a native Windows manifest exists. Do not create dummy
   hardware or standard packages.

### Proposed order

- First inspect Aspia, LiteManager, Openterface_QT, ipmiutil, FreeRDP and
  Redfish CLI artifacts as concrete client/utility candidates.
- Compare AMD DASH and Intel AMT tooling after establishing security
  mitigation, provisioning boundaries and supported platform versions.
- Investigate PRO32/Joint, RuDesktop, HopToDesk, DWService and Remote
  Utilities editions, licensing and infrastructure.
- Expand to remaining desktop/RMM and KVM leads as evidence warrants.

This order is a research proposal, not a manifest approval.

## Status and limitations

Completed: source-thread inventory, current bucket comparison, candidate
classification, selected official-source checks for Aspia, LiteManager,
PRO32/Joint, Intel AMT, AMD manageability, Redfish and Openterface,
developer-reported RuDesktop ancestry, and AMD advisory review.

Not completed: exhaustive per-project release and licence verification,
all-bucket package comparison, binary retrieval, signature/hash/VT
checks, Windows execution, account or region tests, hardware tests and
unattended lifecycle validation. Unverified candidate names and proposed
package roles are not confirmed availability claims. No new manifest,
service, firmware or deployment configuration was created.

## Remaining tasks

- [ ] **UltraVNC-Server Windows validation**: verify the [`UltraVNC-Server`](../packages/ultravnc-server.md) package in a test VM: fresh INI disables listeners; authentication/encryption UI, persist across update, global ACLs (including all parent directories and junction targets), manually registered service ownership, stop/update/uninstall without restarting, no foreign service changes. Independently inspect ZIP binaries/signatures and VirusTotal. Do not use in production service mode before validation.
- [ ] **UltraVNC-Repeater Windows validation**: verify [`UltraVNC-Repeater`](../packages/ultravnc-repeater.md) in an isolated VM: fresh launch creates settings2.txt and random password, listener/firewall restrictions, closed-process snapshot and restore during update/uninstall/reinstall, purge, conflict checks, independent binary dependencies/signatures and VirusTotal. No production service mode.
- [ ] **UltraVNC-Launcher**: legacy connection-profile manager (UVNC Console), shipped as UVNC_Launch.exe in UltraVNC's 1.8.3.2 installers, not in the combined portable ZIP. Both supplied original Inno Setup 6.6.1 installers were independently hashed and matched [Winget](https://github.com/microsoft/winget-pkgs/blob/master/manifests/u/uvncbvba/UltraVNC/1.8.3.2/uvncbvba.UltraVNC.installer.yaml): [x64](https://uvnc.eu/download/1800/UltraVNC_1832_x64_Setup.exe), 6,256,464 bytes, SHA-256 `ae1bb545c59e082620997d98589e3aef871e71494cb100144c95608c8323b4f7`; [x86](https://uvnc.eu/download/1800/UltraVNC_1832_x86_Setup.exe), 5,457,808 bytes, SHA-256 `dd35493b09a3c158d1d7dcd5a423c509b0b55610a93358309c757c4b55d592fa`. Installer signer Open Source Developer Rudi De Vos, Certum, timestamped 4 Nov 2026. Recovered both embedded Launcher PE files from the solid LZMA streams and reversed Inno's executable filter; their internal signed PE digests match. Both are **UVNC Console 1.0.0.5**, signed by uvnc bvba on **19 Oct 2016**, not new 1.8.3.2 builds: x64 1,026,864 bytes, SHA-256 `949bbf1ed78f16d1fa6ecd5801a30325a1e05376b0fd186076115a3a0e58f226`; x86 938,800 bytes, SHA-256 `068dab7ab44d1c7551d05ac66528cb077dbeff9f6ab8e8aa65b2489676cea66b`. Offline Authenticode PE digests, CMS content digests, RSA signatures and RFC 3161 timestamp signatures/imprints verified for all four; certificate trust/revocation, VirusTotal and runtime behavior not verified. Imports are Windows system DLLs (kernel32, user32, gdi32, advapi32, shell32, comctl32, ws2_32, winhttp). Strings and [historical manual](https://www.uvnc.eu/download/1210/UVNC_Launch.pdf) indicate adjacent `uvnc` directory, `uvnclaunch.ini`, connection profiles, configurable viewer path and password storage; `-password` string merits review of command-line credential exposure. No corresponding Launcher source located in the pinned upstream tree or public search; historical GNU/GPL download label is not sufficient to establish exact current binary license. Hold packaging until licensing/source and credential handling are resolved; do not mark as FLOSS or as malware without evidence. If accepted later, use a separate user-mode package depending on gesu/UltraVNC-Viewer, persist the uvnc directory, track installer releases separately from the actual launcher version, and test extraction using current Main innounp (2.72.0), which is not available in the analysis environment. No installer or recovered executable was run. Independent downloads from uvnc.eu remain blocked by DNS.

- [ ] **TeamViewer Windows validation**: Full Client 15.84.8 MSI package added for x86/x64/ARM64. Test clean installation in disposable Windows VM, signature validation, ProductCode ownership, service startup and ACLs, MSI driver/autostart/Outlook switches, firewall rules, updater and update/uninstall with settings retained. Test a conflict with an externally installed copy and a product code changed by an external updater. No real install, uninstall, VT results, live checkver, PowerShell lint or hash workflow tests performed in analysis environment. Earlier research: [NSIS and MSI discovery](https://github.com/ges4/bucket/blob/91cdb78124ba756a2bed29f60c8628eef3504e63/TODO.md).
- [ ] **TeamViewer-Host Windows validation**: added Host 15.84.8 official MSI for x86/x64/ARM64. Verify fresh install, signature, service and firewall, optional driver properties, no account assignment, edition conflicts, retention of settings and update/uninstall in disposable Windows VMs. Check ownership record, native ARM64 behavior and live checkver/autoupdate. VT results, PowerShell lint, bucket wrappers and runtime checks remain pending. [Previous research](https://github.com/ges4/bucket/blob/37ce50d352952e64687a17a3a80a15d89e6cf91a/TODO.md).
- [ ] **TeamViewer-Portable**: official ZIP requires Premium, Corporate or Tensor licence; separate package after actual archive verification, no freeware claim.
- [ ] **TeamViewer-QuickSupport Windows validation**: verify install, launch, exit, update/uninstall, coexistence with installed Full Client, current QuickSupport architecture availability (ARM64 unverified), version detection and upstream updater behavior. VT and icon remain unchecked.
- [ ] **TigerVNC-Server**: Windows WinVNC server, separate from `TigerVNC-Viewer`. Upstream's [1.16.2 installer script](https://github.com/TigerVNC/tigervnc/blob/v1.16.2/release/winvnc.iss.in) explicitly warns that the Windows server is unmaintained and may not function correctly. Do not register or start the service by default. Supplied Inno Setup 5.5.6 installers: x64 `tigervnc64-winvnc-1.16.2.exe`, SHA-256 `32070fb778f602cf990439d9bd791b097884c0eb556115112835d714ecb27c16`; x86 `tigervnc-winvnc-1.16.2.exe`, SHA-256 `e17672c63e114a76b98b1528b033146892ac214ac7b9565960df03383d1fa073`. Both offline Authenticode digests, signatures and timestamp signatures verified (Brian Hinz, 26 Mar 2026); trust/revocation not checked. Upstream installer can register/start `winvnc4` and modifies the machine SoftwareSASGeneration policy. Reconsider packaging until maintenance and security are assessed; verify actual extraction, safe authenticated configuration, service ownership and global-only installation if service mode is offered. No installer execution or unpacking performed.
- [ ] **Apache Guacamole**: self-hosted clientless RDP/VNC/SSH gateway ([guacamole.apache.org](https://guacamole.apache.org/), Apache-2.0; requested 12 Dec 2026). [Official deployment](https://guacamole.apache.org/doc/gug/installing-guacamole) uses a servlet container and native `guacd`, or Docker images. Investigate whether a supported native Windows deployment exists; otherwise consider a separately managed Docker/WSL deployment recipe rather than pretending it is a standalone Windows executable. Check database, configuration, TLS, updates and persistence.
- [ ] **Remotely**: self-hosted remote control and scripting ([immense/Remotely](https://github.com/immense/Remotely), GPL-3.0; requested 12 Dec 2026). Upstream documents Docker deployment ([immybot/remotely](https://hub.docker.com/r/immybot/remotely)) and server-specific Windows agent installation. Repository API shows last push on 17 Dec 2024 as of 12 Dec 2026; check current maintenance, supported releases and security fixes before packaging. Investigate a supported native Windows server or deployment recipe, agent enrollment, HTTPS, persistent data, updates and service conflicts.

### Remote access and out-of-band management

- [ ] **Remote access and out-of-band management inventory**: investigate the tools mentioned in [this discussion](https://youtube.com/shorts/UO1EFvAw9cU?lc=UgzSJkcqltQJDpTOyvV4AaABAg) (16 Dec 2026) and related alternatives. Inventory existing manifests, TODO, DONE and NOT-PLANNED before proposing packages. RustDesk (portable, service, server and server-service), TeamViewer (Full Client, Host, QuickSupport), TigerVNC Viewer and UltraVNC Viewer/Server/Repeater are already packaged; retain existing validation and candidate entries for AnyDesk, TeamViewer Portable, UltraVNC Launcher, TigerVNC Server, Apache Guacamole and Remotely. MeshCentral remains excluded under the existing NOT-PLANNED decision; this inventory does not reverse it. Compare in-band remote desktop, remote support, connection managers, fleet configuration, out-of-band hardware management, KVM-over-IP and KVM-over-USB rather than treating them as interchangeable. All new names below are research candidates, not approved manifests. See [research inventory and packaging gates](remote-access-and-out-of-band-management.md).

    - [ ] **PRO32 Connect / Joint**: [official agent](https://pro32connect.ru/ru/download/) and [Dashboard](https://pro32connect.ru/ru/download/dashboard/); investigate reported Joint rebranding, product continuity, attended agent versus persistent host and operator client, licence and current signed downloads.
    - [ ] **RuDesktop**: [upstream](https://rudesktop.ru/); [developer's account of RustDesk client ancestry](https://ermak.dev/blog/rudesktop-agpl-drama/) and [source overview](https://ermak.dev/open-source/). Verify corresponding source and exact client/server licensing independently, server interoperability, redistribution, editions, unattended installation and service ownership; do not assume the server is RustDesk-compatible or FLOSS.
    - [ ] **LiteManager (LM-Viewer)**: [official downloads](https://www.litemanager.com/download/) and [documentation](https://www.litemanager.com/support/help_en/How_to_use_LiteManager/). Investigate separate Viewer, Server, NoIPServer and QuickSupport/portable variants, Free versus Pro licence, authentication, own relay and service/update lifecycle.
    - [ ] **Open-source and self-hosted remote access candidates**: [Aspia](https://aspia.org/) ([source](https://github.com/dchapyshev/aspia)), [HopToDesk](https://www.hoptodesk.com/), [DWService](https://www.dwservice.net/) (agent source, distinguish hosted service), [HelpBuoy](https://github.com/HelpBuoy/HelpBuoy), [Tether](https://github.com/fnpanic/tether), [OpenDesk](https://github.com/treeot/opendesk). Check exact source/licence coverage, signed Windows binaries, actual maintenance, independent relay availability, client/host/server components and safe defaults. Include existing RustDesk/Guacamole/Remotely entries in the comparison without duplicate manifests.
    - [ ] **Other remote desktop and support candidates**: [Chrome Remote Desktop](https://remotedesktop.google.com/), [Remote Utilities](https://www.remoteutilities.com/) (Viewer, Host, Agent, RU Server), [NoMachine](https://www.nomachine.com/), [Radmin](https://www.radmin.com/) (not Radmin VPN), [AeroAdmin](https://www.aeroadmin.com/), [Ammyy Admin](https://www.ammyy.com/), [TrustViewer](https://trustviewer.com/), [AnyViewer](https://www.anyviewer.com/), [HelpWire](https://www.helpwire.app/), [Supremo](https://www.supremocontrol.com/), [Getscreen.me](https://getscreen.me/), [Splashtop](https://www.splashtop.com/), [ISL Online](https://www.islonline.com/), [Zoho Assist](https://www.zoho.com/assist/), [ScreenConnect](https://screenconnect.com/), RemotePC, GoToMyPC, LogMeIn, BeyondTrust Remote Support, TSplus, Iperius Remote, UltraViewer, ToDesk, Sunlogin, Assist (Assistent), Kontur Access, Remotik, TrueConf and 1C-Connect. Verify official sources and current product names before packaging; assess free/paid terms, account-bound installers, region availability, cloud dependence, signing and unattended support. Legacy products require maintenance and security review.
    - [ ] **Remote desktop protocols and connection managers**: VNC family (TightVNC, RealVNC, noVNC, existing TigerVNC/UltraVNC), RDP (Windows inbox client and Quick Assist are not automatically standalone packages; Windows App, FreeRDP), X2Go, Remmina, mRemoteNG, Royal TS, Devolutions Remote Desktop Manager, Apache Guacamole (existing TODO). Consider Sunshine/Moonlight and Parsec separately as low-latency streaming/remote desktop candidates. Check native Windows availability, client/server separation, protocol interoperability and licensing.
    - [ ] **Fleet administration and configuration**: [Puppet](https://www.puppet.com/) agent/CLI and server deployment requirements; compare Salt, Ansible, Tactical RMM, Fleet and other supported RMM tools. Distinguish configuration management from remote desktop and hardware management. Review agent enrollment, privileged services, authentication, update ownership, safe removal and whether native Windows or Docker/WSL deployment is supported.
    - [ ] **Intel AMT/vPro**: [MeshCommander](https://meshcommander.com/), Intel Manageability Commander, Intel EMA, [Device Management Toolkit](https://github.com/device-management-toolkit) (formerly Open AMT Cloud Toolkit; RPC, RPS, MPS, UI components). Check supported hardware, firmware and provisioning requirements, maintenance/discontinuation, native Windows builds, KVM/SOL/redirection, headless display behavior, consent and TLS. Do not equate integrated graphics with AMT support; do not automatically provision firmware or enroll devices. MeshCentral exclusion remains in force.
    - [ ] **AMD DASH / AMD PRO manageability**: [official AMD tools](https://www.amd.com/en/support/downloads/manageability-tools.html), AMD Management Console, DASH CLI, DASHConfig/DASHConfigRT, AMD Management Plugin and AMD Device Management Portal. Compare with Intel AMT; verify supported Windows downloads and hardware requirements, capabilities, licences and safe unattended installation without automatic enrollment.
    - [ ] **IPMI and Redfish utilities**: [ipmitool](https://github.com/ipmitool/ipmitool), [ipmiutil](https://ipmiutil.sourceforge.net/), FreeIPMI, OpenIPMI, [DMTF Redfishtool](https://github.com/DMTF/Redfishtool), [Python Redfish Utility](https://github.com/DMTF/python-redfish-utility), DMTF Redfish Python library and validators. Review native Windows builds versus Linux-only tools, remote versus local driver-dependent operation, maintenance, licensing, credential handling, TLS, supported BMCs and read-only testing. Treat IPMI and Redfish as standards, not installable applications.
    - [ ] **Vendor BMC tooling**: Supermicro IPMIView, IPMICFG, SMCIPMITool and SUM; Dell iDRAC RACADM and OpenManage tools; HPE iLOrest and iLO utilities; Lenovo XClarity OneCLI; ASUS ASMB management utilities; ASRock Rack BMC and OpenBMC ecosystem. Investigate Windows CLI/GUI artifacts, licensing, firmware dependencies, supported devices, read-only inventory tests and separate firmware workflows. OpenBMC and embedded BMC firmware are not Windows applications.
    - [ ] **External KVM-over-IP and KVM-over-USB**: [PiKVM](https://pikvm.org/), [JetKVM](https://jetkvm.com/), [Sipeed NanoKVM](https://wiki.sipeed.com/hardware/en/kvm/NanoKVM/introduction.html), [BliKVM](https://blikvm.com/), [TinyPilot](https://tinypilotkvm.com/), [GL.iNet Comet](https://www.gl-inet.com/products/gl-rm1/), Luckfox PicoKVM, LeafKVM, Pi-Cast, DezKVM, [Openterface Mini-KVM and KVM-GO](https://openterface.com/), Raritan Dominion KX, ATEN and Lantronix Spider. Research [Openterface_QT](https://github.com/TechxArtisanStudio/Openterface_QT) as a native Windows host app and find other actual Windows clients, CLIs, configuration or firmware utilities. Distinguish browser-only appliances, USB-attached host applications, hardware and embedded firmware. Do not create dummy hardware packages; do not flash firmware automatically. Check security advisories, update support, authentication, management-network isolation, virtual media and optional power-control capabilities.
    - [ ] **Packaging and comparison deliverables**: document upstream, edition, licence, Windows architectures, portable/installer/service/server variants, self-hosting and cloud requirements, update metadata, signatures and hashes, VirusTotal, persistent settings, credentials, firewall and service ownership, conflict handling and existing Scoop manifests. Prefer named variants and automatic safe preparation in pre_install for full unattended installation; distinguish installation from authorized remote access/enrollment. No default credentials, automatic remote exposure, unapproved firewall changes, unattended access activation or security/consent bypass. Validate in isolated Windows environments; record unavailable evidence and unsupported deployment targets. Prepare a research matrix before selecting actual manifests.
