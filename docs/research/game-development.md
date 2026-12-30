# Game development tools

Planned work migrated from the [bucket TODO](../../TODO.md). This is a task inventory and does not imply completed research or validation.

## Remaining tasks

### Game development

Native libraries from the [BRUTAL](https://github.com/ahwootech/BRUTAL) framework's bindings (asked for on 8 Dec 2026; BRUTAL itself is in [NOT-PLANNED.md](../../NOT-PLANNED.md)). Libraries are not programs, so for each: what a package would give (prebuilt DLLs and headers for C/C++ developers, tools or sample executables in `bin`), whether the release has Windows binaries at all, and which buckets already have it.

- [x] **GLFW**: prepared [GLFW](../packages/glfw.md) 3.5.1 from official x64/x86 archives; verified hashes, ZIPs, PE architecture and static UCRT DLL.
- [ ] **GLFW validation**: run clean Scoop lifecycle and ForceUpdate checks, verify the DLL loads in a matching Freesm instance and retrieve VirusTotal reports.
- [ ] **SDL**: windowing, input, audio ([libsdl-org/SDL](https://github.com/libsdl-org/SDL), Zlib). SDL3 (3.2.x) and SDL2 (2.32.x) side by side: `SDL-3`, `SDL-2`, alias `SDL`; releases have `SDL3-<ver>-win32-x64.zip` (runtime DLL) and `SDL3-devel-<ver>-VC.zip` / `-mingw.zip`. Add-ons SDL_image, SDL_mixer, SDL_ttf (BRUTAL binds all three) as their own packages? Some old games want `SDL2.dll` next to the exe, so the runtime package is useful on its own.
- [ ] **Box2D**: 2D physics ([erincatto/box2d](https://github.com/erincatto/box2d), MIT), 3.1. No binaries in releases (source only): a package would build nothing; the samples app needs CMake. Probably `NOT-PLANNED` unless a prebuilt samples build exists.
- [ ] **wgpu**: WebGPU implementation in Rust over Vulkan, Metal, D3D12 and OpenGL ([gfx-rs/wgpu](https://github.com/gfx-rs/wgpu), MIT or Apache-2.0); a Rust crate, no binaries. The C library is [gfx-rs/wgpu-native](https://github.com/gfx-rs/wgpu-native), whose releases have Windows builds (`wgpu-windows-x86_64-msvc-release.zip`: `wgpu_native.dll`, headers): that is the possible package, with the `wgpu` repo only for reference. To check: asset names and architectures, versioning (wgpu-native follows wgpu's version with a fourth number?).
- [ ] **bgfx**: cross-platform rendering library ([bkaradzic/bgfx](https://github.com/bkaradzic/bgfx), BSD-2-Clause), no releases, built with GENie from master together with bx and bimg. Its tools (`shaderc`, `texturec`, `geometryc`, `texturev`) are what a package could give; to check: whether any official or trusted prebuilt tools exist (otherwise `NOT-PLANNED`), and a `-git` package built in CI would be a new thing for this bucket.
- [ ] **Slang**: shader language and compiler `slangc` ([shader-slang/slang](https://github.com/shader-slang/slang), Apache-2.0 with LLVM exception; BRUTAL binds it as `Brutal.Slang`). Releases have `slang-<ver>-windows-x86_64.zip` / `-aarch64.zip` (`bin\slangc.exe`, DLLs). To check: asset names, whether the Vulkan SDK already ships `slangc` (then note the overlap).
- [ ] **KTX-Software**: KTX/KTX2 texture tools `ktx`, `toktx`, `ktxinfo` ([KhronosGroup/KTX-Software](https://github.com/KhronosGroup/KTX-Software), Apache-2.0; BRUTAL's `Brutal.Ktx`). Releases have an NSIS installer `KTX-Software-<ver>-Windows-x64.exe` (unpack with 7-Zip?). To check: unpacking, PATH, arm64.
- [ ] **meshoptimizer**: `gltfpack` glTF optimiser ([zeux/meshoptimizer](https://github.com/zeux/meshoptimizer), MIT; BRUTAL's `Brutal.MeshOptimizer`). Releases have `gltfpack-windows.zip`. Console tool: micro-launcher.
- [ ] **Jolt Physics**: 3D physics ([jrouwe/JoltPhysics](https://github.com/jrouwe/JoltPhysics), MIT; BRUTAL's `Brutal.Jolt`). Source only, no binaries: probably `NOT-PLANNED`, unless the samples/viewer have a prebuilt release.
- [ ] **Tracy Profiler**: frame profiler for games ([wolfpld/tracy](https://github.com/wolfpld/tracy), BSD-3-Clause). Releases have `windows-<ver>.zip` with `tracy-profiler.exe`, `tracy-capture.exe`, `tracy-csvexport.exe` and others. Settings in `%APPDATA%\tracy`?
- [ ] **NVIDIA Nsight Graphics**: GPU frame debugger and profiler (proprietary, free; download needs an NVIDIA developer account), next to RenderDoc. Like `STM32CubeIDE`: the user downloads the MSI. To check: MSI unpacking, versions side by side.
- [ ] **AMD Radeon Developer Tool Suite**: Radeon GPU Profiler, Radeon Memory Visualizer, Radeon GPU Analyzer, Radeon Developer Panel ([GPUOpen-Tools](https://github.com/GPUOpen-Tools), MIT); GitHub releases with zips. One package per tool or the suite as one (AMD ships it as one zip `RadeonDeveloperToolSuite-<ver>.zip`)?
- [ ] **glslang** and **SPIRV-Tools**: GLSL/HLSL to SPIR-V compiler `glslangValidator` and the SPIR-V tools `spirv-opt`, `spirv-val`, `spirv-dis` ([KhronosGroup/glslang](https://github.com/KhronosGroup/glslang), BSD-3-Clause and others; [KhronosGroup/SPIRV-Tools](https://github.com/KhronosGroup/SPIRV-Tools), Apache-2.0), on their own without the whole Vulkan SDK. glslang has a `main-tot` rolling release with Windows zips; SPIRV-Tools publishes builds on Google Cloud Storage (`storage.googleapis.com/spirv-tools/...`). The Vulkan SDK ships both, so these are for a lighter install; conflict with `Vulkan-SDK` on the same commands.
- [ ] **ANGLE**: OpenGL ES 2.0–3.2 and EGL on top of D3D11, Vulkan or desktop GL ([google/angle](https://github.com/google/angle), BSD-3-Clause), `libEGL.dll` and `libGLESv2.dll`. Needed on Windows for the OpenGL ES part of [OpenTK](https://github.com/opentk/opentk) (`libGLESv2.dll`, `libEGL`; OpenTK 5's `OpenTK.Platform` has an ANGLE backend) and other ES programs. Upstream publishes no Windows binaries. To check: where to take trusted builds (Chromium and Chrome ship them, vcpkg's `angle` port builds them, NuGet `ANGLE.WindowsStore`/other packages?), whether a package of loose DLLs is useful at all (programs load them from their own folder), versioning (Chromium milestone or commit).
- [ ] **RakNet**: networking ([facebookarchive/RakNet](https://github.com/facebookarchive/RakNet), BSD-2-Clause + patents grant), archived since 2018, last 4.081, source only. BRUTAL uses its own fork? To check; probably `NOT-PLANNED` (no binaries, archived), or a fork that ships builds (SLikeNet: [SLikeSoft/SLikeNet](https://github.com/SLikeSoft/SLikeNet)).

- [ ] **Unity Hub** and **Unity Editor**: (Unity, proprietary, free Personal licence), Hub 3.18.3, Editor 6000.3.11f1. To check: Hub's electron-builder setup unpacked; editors are better installed by the Hub (one package per editor version is impractical).
- [ ] **J.A.C.K.**: level editor for GoldSrc and Source ([jack.hlfx.ru](https://jack.hlfx.ru/), freeware), 1.1. To check: the official download, Inno Setup to unpack, config and game profiles for `persist`.
- [ ] **X-Ray CoP SDK 0.7**: S.T.A.L.K.E.R.: Call of Pripyat SDK, released free by GSC Game World. To check: an official or authoritative download (GSC's site is gone), licence.
- [ ] **Autodesk FBX SDK**: Free download from Autodesk (licence accepted on the site). To check: a direct link, whether the licence allows unattended install by a package manager, versioned packages.
- [ ] **NVIDIA Cg Toolkit**: Cg compiler (last is 3.1, 2012), needed by old games and tools. To check: NVIDIA's download page, licence.

### Entropier and Source engine compression

Research snapshot, 2026-12-30. The description of izzywizard's
[ENTROPIER: The Source Engine Tool Nobody Remembers](https://www.youtube.com/watch?v=TQ9NU2hNOZw)
identifies the story as a fictional ARG. The credits at 10:14–10:36 list
Source SDK 2013 and a SourceMod plugin among the production tools.
Neither the credits nor the on-screen forum posts establish that a working
Entropier 0.7 compressor existed in 2011. No independently verifiable
prototype, Windows release or licence was located. Revisit Entropier only
if an attributable implementation or distribution surfaces.

The following tools cover distinct parts of the premise. No evidence
connects them to the production of the video.

| Candidate | Scope and packaging evidence |
|---|---|
| [CompactGUI](https://github.com/IridiumIO/CompactGUI) | Transparent Windows filesystem compression for game folders. Applications read the original bytes. [GPL v3](https://github.com/IridiumIO/CompactGUI/blob/HEAD/LICENSE). The [v4.0.0-beta.12 release](https://github.com/IridiumIO/CompactGUI/releases/tag/v4.0.0-beta.12) is marked as a regular GitHub release despite its beta tag. [v3.8.0](https://github.com/IridiumIO/CompactGUI/releases/tag/v3.8.0) is the most recent non-preview tag found in the release list. |
| [BSPZIP](https://gmod.facepunch.com/news/september-2026-update) | Facepunch enabled `-repack` compression in the September 2026 Garry's Mod update. Treat the game-supplied executable as a local prerequisite unless a separately licensed distribution is found. |
| [BspZipGUI](https://github.com/Moltard/BspZipGUI/releases/tag/v4.0.fix) | Windows front end for BSP map packing and repacking. The release provides `BspZipGUI_v4_0_fix.zip` and adds BSPZIP++ support. No licence file was visible in the repository root. |
| [Packer++](https://ficool2.github.io/HammerPlusPlus-Website/tools.html) | Multithreaded BSP compression with exclusions for audio, animation and shader files. The changelog warns against compression on SDK 2013 single-player engines. Its older GMod limitation predates the capability documented by Facepunch. Standalone distribution rights remain unverified. |

#### Open checks

- [ ] **CompactGUI** — filter preview tags explicitly in stable version checks. Verify architecture, runtime requirements and checksums for each selected asset. Compare allocated disk space and file hashes before compression, after compression and after decompression on a disposable game folder.
- [ ] **BspZipGUI and Packer++** — confirm licensing, archive contents, executable names and supported tool combinations. Test discovery of an existing game installation without modifying it. Repack a copy of a BSP and verify map loading, materials and audio in each supported engine branch.
- [ ] **Packaging** — compare existing Scoop manifests, verify publisher downloads and VirusTotal reports, and test unattended install, update and removal on Windows before promoting any candidate. Keep user game data outside the package lifecycle.
