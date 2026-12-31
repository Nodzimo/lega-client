# Left 4 Dead 2 launcher for Windows

With Steam open, run [launch.cmd](../../l4d2/game/launch.cmd) from the game folder or use the
[desktop shortcut](#desktop-shortcut). The script uses its own directory (`%~dp0`) to find
`left4dead2.exe` and set the game's working directory.

## Installation

Close the game. Before the first run of `link.cmd`, move the game's existing `left4dead2\cfg\video.txt`
aside. The script stops at a regular file or directory and leaves it in place.
For the default installation under `%ProgramFiles(x86)%\Steam\steamapps\common\Left 4 Dead 2`,
run [link.cmd](../../l4d2/link.cmd) once. It links three paths in the game folder to their
counterparts in [l4d2/game](../../l4d2/game/).

- `launch.cmd` runs beside `left4dead2.exe`.
- `left4dead2\cfg\lega` keeps the entire profile together. New CFG files need no additional links.
- `left4dead2\cfg\video.txt` stays at the [path the game reads and writes](profile.md#video-settings).

Rerun `link.cmd` after moving the repository. It skips correct links and keeps each stale link
in place until its replacement is ready. If Windows denies permission to create links, run
`link.cmd` as administrator.

For a standalone copy or another Steam library, copy the same three paths into the game folder,
preserving the directory structure. Copies need updating when the repository changes.

## Local settings

The profile runs `exec lega/private.cfg` on every load. Keep local settings such as the RCON password
in `l4d2/game/left4dead2/cfg/lega/private.cfg`. [Git ignores this file](../../.gitignore).
With a standalone copy, create it in the installed `lega` directory.

You can leave [Steam Cloud](https://partner.steamgames.com/doc/features/cloud) enabled for normal play.
When you use `launch.cmd` or its shortcut, the [profile](profile.md) reapplies its settings and
bindings even if Steam restores an older `config.cfg`. Disable Cloud in both Steam and L4D2
when [rebuilding a clean configuration](recovery.md#isolate-the-previous-configuration).

## Why launch the game directly?

Direct launch avoids starting a second `steam.exe` process. On one Windows system,
`steam.exe -applaunch 550` added a 15-second pause even with Steam running.
Both direct launch and Steam's **Play** button avoided the pause.

A [Steam Community report](https://steamcommunity.com/discussions/forum/1/3761103203680566322/)
describes a similar delay with external shortcuts.

## Launch options

The flags travel with `launch.cmd`, so Steam's **Launch Options** field can stay empty.
The script preserves `-steam` from the game's [Windows launch configuration](https://steamdb.info/app/550/config/)
and adds [`-novid` and `-lv`](https://help.steampowered.com/en/faqs/view/7D01-D2DD-D75E-2955)
to skip the intro video and enable low violence mode.

`+exec lega/profile.cfg` loads the [client profile](profile.md) without taking over `cfg/autoexec.cfg`.
The game's `cfg/valve.rc` runs `autoexec.cfg` before `stuffcmds` queues the `+` commands.
Steam's **Play** button bypasses `launch.cmd`, so it does not pass `+exec` when Steam's launch
options are empty.

Saved binds can survive a restart even when the profile never ran. To check startup, query
`fps_max` in the console before reloading the profile and compare it with the value in
[settings/video.cfg](../../l4d2/game/left4dead2/cfg/lega/settings/video.cfg).

## Desktop shortcut

For the default installation, copy [Left 4 Dead 2.lnk](../../l4d2/game/Left%204%20Dead%202.lnk) to the desktop.
The shortcut starts `launch.cmd` minimized and uses the icon from `left4dead2.exe`.
For another Steam library, create a shortcut to that library's copy of `launch.cmd`.
