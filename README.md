# Map vote for CS:GO and CS:S

Players vote for the next map near the end of the current one, or earlier with `!rtv`. For CS:GO and CS:S community servers run from the 5stack panel.

The vote is SourceMod's own: `mapchooser`, `rockthevote` and `nominations` 1.12.0-git7260 by [AlliedModders](https://github.com/alliedmodders/sourcemod). This repository only adapts it. GPLv3, see `LICENSE`.

## In the game

| Chat | What it does |
| --- | --- |
| `!rtv` or `rtv` | ask for a map vote now |
| `!nominate` or `nominate` | choose a map for the vote from a menu |
| `!nominate de_nuke` | put that map in the vote |
| `nextmap`, `timeleft` | next map, time left |

Admins: `sm_mapvote` starts a vote, `sm_setnextmap <map>` sets the next map, `sm_nominate_addmap <map>` puts any map in the vote.

The maps are the ones chosen for the server in the panel (`cfg/mapcycle.txt`).

## What is changed

- Settings come from `addons/sourcemod/configs/mapvote_settings.cfg`, the file the panel's form writes. No `cfg/sourcemod/*.cfg` is created.
- A short map list always keeps up to three maps in the vote, whatever the number of recent maps to leave out is.
- With only bots on the server no vote is held; it starts when a player is in, or the server goes to the next map in the list.
- CS:GO's own vote on the score screen is off, and the server changes the map when the match ends. With respawns on (Deathmatch) a round never ends by itself, so the settings plugin ends it as a draw when the time limit is over.

Do not run it together with Surf: that has a map vote of its own. On CS:GO, do not run it together with csgo-deathmatch v3.0.0-ea.2 either: with a real player on it that server can crash when the map changes.

## Build

`scripts/build-release.sh <SourceMod folder with scripting and translations> <version> <output folder>` writes one zip for CS:GO and one for CS:S. The two hold the same files.
