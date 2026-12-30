# SCMD Workshop Downloader 2

| | |
|---|---|
| Manifest | [`bucket/SCMD-Workshop-Downloader.json`](../../bucket/SCMD-Workshop-Downloader.json) |
| Upstream | [BerdyAlexei/SCMD-Workshop-Downloader-2](https://github.com/BerdyAlexei/SCMD-Workshop-Downloader-2) (MIT) |
| Install | `scoop install gesu/SCMD-Workshop-Downloader` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=SCMD-Workshop-Downloader) (`unigetui://package?manager=scoop&source=gesu&id=SCMD-Workshop-Downloader`) |

Open **SCMD Workshop Downloader 2** from Scoop Apps. The working directory matters for resources and the bundled SCMD List Manager. A new profile points to [SteamCMD](steamcmd.md) through its Scoop `current` directory. SteamCMD updates itself on first use. Close both SCMD programs before updating or uninstalling.

**Prefer anonymous access where the game permits it.** The GUI writes the SteamCMD command to `data/download.json` before launching the helper. Even with account saving disabled, credentials and Steam Guard codes can appear there, in process arguments and in generated batch files. Remembering an account also stores the password in `data/data.json`. Avoid sharing these files or using a shared profile.

## Data

Scoop preserves `data`, `download lists` and `generated scripts` under `%USERPROFILE%\scoop\persist\SCMD-Workshop-Downloader`. The default content location is `steamapps\workshop\content` under SteamCMD. Purging SCMD removes its persisted files, including scripts. It leaves SteamCMD and external downloads in place.

Standalone portable copies keep their own profiles. Setup imports nothing. To migrate saved lists, copy the desired `.scmdwddl` files into `download lists` and open them from the GUI.

## Verification

The [Windows ZIP](https://github.com/BerdyAlexei/SCMD-Workshop-Downloader-2/releases/download/SCMDWorkshopDownloader2v1.1.1-beta/SCMD.Workshop.Downloader.2.v1.1.1.zip) contains two x64 executables. The release tag includes the beta suffix while the ZIP name and top directory use the numeric version. The version check follows this beta naming pattern. Windows install, launch, download, update and removal and the VirusTotal result remain unverified.
