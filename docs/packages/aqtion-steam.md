# AQtion-Steam

| | |
|---|---|
| Manifest | [`bucket/AQtion-Steam.json`](../../bucket/AQtion-Steam.json) |
| Upstream | [Steam app 1978800](https://store.steampowered.com/app/1978800/AQtion/) |
| Install | `scoop install gesu/AQtion-Steam` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=AQtion-Steam) (`unigetui://package?manager=scoop&source=gesu&id=AQtion-Steam`) |

Requires a registered Steam client. Scoop installs a launcher using the pinned bucket LICENSE as the manifest payload. Open **AQtion (Steam)** or run `AQtion-Steam` to invoke the store's `steam://run/1978800` link. Steam manages sign-in, library selection, game downloads and updates. No Scoop version checks are needed.

Steam owns the game and local data in its library. The package does not import [standalone](aqtion.md) settings, register protocols or persist Steam files. Uninstalling the launcher leaves the game in Steam. Use Steam to remove the game.

## Verification

Confirmed the free store listing, launch URI and pinned payload hash. [Outstanding checks](../research/steam-games.md#remaining-tasks).
