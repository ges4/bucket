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
