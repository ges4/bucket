# Android USB drivers

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Android drivers

More drivers for [`Android-Drivers-All`](../packages/android-drivers-all.md), waiting because no official, signed source was found yet:

- [ ] **Unisoc (Spreadtrum) download driver** (SPRD/SCI USB, for ResearchDownload and Unisoc flashing): not in the Microsoft Update Catalog; only copies on firmware sites. To find: an official Unisoc or phone-vendor download.
- [ ] **Sony Xperia ADB and fastboot drivers**: the catalog has them per model (`Sony sa0115 ADB Interface Driver` and others); Sony's developer site had a fastboot driver zip. To decide: which ones, or a merged list of catalog cabs.
- [ ] **Huawei** (HiSuite's USB drivers) and **Oppo/Realme/OnePlus**: no catalog entries found; HiSuite bundles them. To check: standalone driver downloads from the vendors.
- [ ] **Xiaomi `android_winusb.inf`**: installed by MiFlash and Mi Unlock; a standalone package only if a device needs it without those tools.
