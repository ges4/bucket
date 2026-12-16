# Hardware tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Hardware tools

- [ ] **Attack-Shark-Software**: configuration software for Attack Shark mice and keyboards (Guangzhou Junxingcheng Electronic Technology, proprietary), 1.1 (Inno Setup, x86, `%ProgramFiles(x86)%\Attack Shark Software`), publisher site `freewolfgaming.com.cn`. To check: the official download (attackshark.com?) and whether it is one program for every device or one per model, whether the Inno Setup unpacks (`innosetup`), drivers or services it installs, where settings live; VirusTotal, since it is an unsigned vendor tool.
- [ ] **Hard Disk Sentinel**: HDD/SSD health monitor ([hdsentinel.com](https://www.hdsentinel.com/), proprietary). All editions, one package each: Standard, Pro, Pro Portable and Trial. To decide: names (`Hard-Disk-Sentinel`, `-Pro`, `-Pro-Portable`, `-Trial`?), which editions are installers and which are archives, where the licence key and settings live (`persist`), whether they can be installed side by side.
- [ ] **HD-Tune**: HD Tune 2.55 ([hdtune.com](https://www.hdtune.com/), EFD Software, freeware; Pro is paid). Inno Setup; *Hardware tools*.
- [ ] **balenaEtcher**: writes images to USB sticks and SD cards ([balena-io/etcher](https://github.com/balena-io/etcher), Apache-2.0), 2.1.4. To check: the portable build in releases, admin rights for raw disk writes.
- [ ] **Armoury Crate**: ASUS's hardware app (with services). Only on ASUS hardware, installs its own services and drivers. To check: ASUS's installer, uninstall tool, whether a package adds anything.

- [ ] **NVIDIA App** and the **NVIDIA graphics driver**: (proprietary) To check: driver from NVIDIA's servers unpacked and installed with `pnputil` (like the catalog drivers), or NVIDIA's installer with `-s`; NVIDIA App's installer.
