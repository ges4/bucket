# lessmsi

| | |
|---|---|
| Manifest | [`bucket/lessmsi.json`](../../bucket/lessmsi.json) |
| Upstream | [activescott/lessmsi](https://github.com/activescott/lessmsi) ([lessmsi.activescott.com](https://lessmsi.activescott.com), MIT) |
| Install | `scoop install gesu/lessmsi` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=lessmsi) (`unigetui://package?manager=scoop&source=gesu&id=lessmsi`) |

Less MSIérables views and extracts MSI packages without running their installers. The official portable ZIP includes the graphical application, CLI and native libraries. The upstream x86 build targets .NET Framework 4.8; current Windows installations normally include it. No separate native x64 or ARM64 archive is published.

## Commands and shortcuts

```powershell
lessmsi h
lessmsi v
lessmsi l -t Property package.msi
lessmsi l -t Directory package.msi
lessmsi x package.msi output
scoop config use_lessmsi true
```

The last command makes Scoop use lessmsi for MSI extraction. Scoop Apps gets **Less MSIerables** and **Less MSIerables Help**.

## Explorer integration

Optional entries add Explore and Extract commands for MSI files without changing Windows Installer's default action. Import the generated registry template only if wanted:

```cmd
reg import "%USERPROFILE%\scoop\apps\lessmsi\current\install-associations.reg"
```

```powershell
reg import "$env:USERPROFILE\scoop\apps\lessmsi\current\install-associations.reg"
```

For a global installation use the corresponding path under ProgramData. The templates use the current junction and separate Scoop-specific verb names; uninstall removes these entries only. Avoid the upstream Preferences option for Explorer integration, which writes version-specific executable paths and is not managed by this package.

## Settings and conflicts

GUI recent files and window position use .NET user-scoped settings under %LOCALAPPDATA%; no files next to the executable are known to require persist. The exact generated settings directory and whether settings survive a version change have not been tested on Windows. The package does not copy standalone settings.

Scoop treats Main's and gesu's lessmsi as the same app. Uninstall the other package before switching. Other commands on PATH are warned about, and another Scoop app owning the lessmsi shim blocks a fresh installation.

## Verification

Version 2.12.10: the maintainer downloaded the official ZIP (742,702 bytes according to GitHub), confirmed its SHA-256 matches GitHub's release digest and listed the archive with tar. Both executables are at the archive root. The [VirusTotal report](https://www.virustotal.com/gui/file/b4848a10ddd66ef34310d1266b69a4cc96b77aba7c35297c490a34ea52b17016) has not yet been verified. Windows installation, registry integration and runtime behavior remain to be tested.

[All packages](../../README.md#packages)
