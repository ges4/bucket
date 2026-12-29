# AQtion

| | |
|---|---|
| Manifest | [`bucket/AQtion.json`](../../bucket/AQtion.json) |
| Upstream | [actionquake/distrib](https://github.com/actionquake/distrib) |
| Install | `scoop install gesu/AQtion` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=AQtion) (`unigetui://package?manager=scoop&source=gesu&id=AQtion`) |

The [standalone release](https://github.com/actionquake/distrib/releases/latest) includes the Windows x64 client, dedicated server and assets. It requires OpenGL 3. No existing Quake II installation or Steam account is required. The archive includes GPL v2. See the [upstream licensing notes](https://github.com/actionquake/distrib#license-considerations) for community content.

Use **AQtion** in Scoop Apps. The shortcut launches the documented `q2pro.exe` client with a writable `homedir` under `%USERPROFILE%\scoop\persist\AQtion\profile`. Launching the executable directly omits this option. Keep personal files in the profile. Changes under the versioned game directory may be lost on update. Ordinary removal keeps the profile. Purging removes it.

Steam and other copies remain independent. No data is imported and no protocol or file associations are registered.

## Verification

Checked the 1.3.8 ZIP, GitHub SHA-256, x64 executable headers and [Windows homedir support](https://github.com/actionquake/q2pro/blob/3976dc867dc7a4b94e12fcb51b158f009b595c20/src/windows/system.c). [Outstanding checks](../research/quake.md#remaining-tasks).
