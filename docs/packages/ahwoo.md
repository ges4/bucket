# Ahwoo

| | |
|---|---|
| Manifest | [`bucket/Ahwoo.json`](../../bucket/Ahwoo.json) |
| Upstream | [neutrino.ahwoo.com](https://neutrino.ahwoo.com/) (Ahwoo Limited / RocketWerkz, proprietary) |
| Install | `scoop install gesu/Ahwoo` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Ahwoo` |

The Ahwoo desktop client, **Neutrino**, in beta: RocketWerkz's store and launcher, where the free pre-alpha [Kitten Space Agency](https://ahwoo.com/app/100000/kitten-space-agency/) is distributed. Neutrino is the first major release of the client; upstream calls it stable enough for daily use, with parts still changing before it ships.

## How it installs

The download (`AhwooInstaller.exe`, signed by AHWOO LIMITED) is Inno Setup 6.7, too new for innounp and innoextract to unpack, so the package runs it silently (`/VERYSILENT /CURRENTUSER`) and the client lives where its installer puts it, with its own Start menu shortcut. The package adds an *Ahwoo* shortcut to Scoop Apps: a micro-launcher written at install time that starts the client found through its Uninstall entry. The client updates itself; `scoop update Ahwoo` runs the newer installer over it, which upgrades in place, so a copy installed without Scoop is taken over the same way. `scoop uninstall Ahwoo` runs the client's own uninstaller silently; installed games stay where they are, as upstream says.

`checkver` reads the version from the download page, and the hash comes from the SHA-256 that page publishes (checked against the download on 8 Dec 2026). The download URL has no version in it, so a release between `checkver` and the download makes the hash check fail until Excavator catches up.

## Installation result and diagnostics

The package checks the installer exit code and requires an existing client executable resolved from its Uninstall entry before creating the Scoop Apps launcher. A missing executable fails installation instead of creating a launcher that points to an unverified `Ahwoo.exe` on PATH. The installer writes `install.log` in the Scoop version folder; the downloaded setup is retained if installation or verification fails.

The client may start its own updater after setup. An observed installation displayed **Ahwoo is updating** while Scoop had already returned. Setup completion and an existing executable do not prove that the client's separate self-update has finished. The package does not terminate the updater or wait indefinitely for the client process to exit. Full unattended installation, update and removal still require Windows validation.

On 18 Dec 2026, the official page still listed **2026.12.49.1885**. The download was a 60,800,216-byte Windows PE file; its SHA-256 matched both the manifest and the checksum published upstream. No version bump is needed for this packaging change.

## Settings and data

Kept by the client itself, outside Scoop (not checked yet: the installer could not be unpacked to look).

[All packages](../../README.md#packages)
