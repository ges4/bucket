# KSP-Mod-Manager

| | |
|---|---|
| Manifest | [`bucket/KSP-Mod-Manager.json`](../../bucket/KSP-Mod-Manager.json) |
| Upstream | [MacTee/KSP-Mod-Admin-aOS](https://github.com/MacTee/KSP-Mod-Admin-aOS) (CC BY-NC-SA 3.0 DE), [forum thread](https://forum.kerbalspaceprogram.com/topic/24011-anyos-ksp-mod-admin-v2-mod-install-with-a-few-clicks/) |
| Install | `scoop install gesu/KSP-Mod-Manager` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=KSP-Mod-Manager) |

This search alias installs [KSP Mod Admin aOS](ksp-mod-admin.md) through `gesu/KSP-Mod-Admin`. It does not provide the historical KSP Mod Manager 0.9.0 executable.

The 0.9.0 source code lists a support address at `mactee.de`, and its README closely matches [MacTee's description of KSP Mod Admin](https://github.com/MacTee/KSP-Mod-Admin-aOS/blob/HEAD/KSPModAdmin/docs/ReadMe.txt). These clues suggest a connection. The exact release history remains unverified.

The alias downloads only the pinned bucket LICENSE. It stores no settings and imports no files. Removing the alias leaves KSP Mod Admin installed. To remove the application, run `scoop uninstall KSP-Mod-Admin`.

[All packages](../../README.md#packages)
