# GLFW

| | |
|---|---|
| Manifest | [`bucket/GLFW.json`](../../bucket/GLFW.json) |
| Upstream | [glfw/glfw](https://github.com/glfw/glfw) (Zlib) |
| Install | `scoop install gesu/GLFW` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=GLFW) (`unigetui://package?manager=scoop&source=gesu&id=GLFW`) |

Also available under the search alias [Graphics-Library-Framework](graphics-library-framework.md).

Official GLFW library for OpenGL, OpenGL ES and Vulkan windowing and input. Official Windows binaries for x64 and x86.

The complete official binary archive is retained, including headers and compiler-specific libraries. The DLL built with the static UCRT is copied intact from `lib-static-ucrt\glfw3.dll` to the app root in `pre_install`. No separate Visual C++ redistributable is needed for that DLL. No native ARM64 archive is published for this release.

## Usage

Point the application's custom library path (for example Freesm Launcher's Native Libraries settings) at the architecture-matching file:

- Per-user: `%USERPROFILE%\scoop\apps\GLFW\current\glfw3.dll`
- Global: `%ProgramData%\scoop\apps\GLFW\current\glfw3.dll`

Custom Scoop roots use the corresponding apps directory instead. Scoop Apps contains a usage shortcut displaying the installed file path. No PATH entries, system DLLs, file associations or registry entries are changed. No user data is created or migrated by this library package; any settings belong to its consuming application.

## Updates and verification

The stable release tag is read from the GitHub API; autoupdate obtains the matching official asset digest. Every release ZIP was downloaded and checked against the GitHub SHA-256, size, ZIP integrity and DLL PE architecture. An independent mirror of these exact archives was not verified. Windows installation, update, uninstall, shortcut, consuming-application loading and VirusTotal results remain unverified.

Main and Deide offer the same official GLFW archives. This package provides a root DLL and usage shortcut, but does not set GLFW_ROOT as Main does. See [Compared with other buckets](../compared.md).

[All packages](../../README.md#packages) | [Validation](../research/game-development.md#remaining-tasks)
