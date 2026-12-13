# Left 4 Dead 2 launcher for Windows

With Steam open, run [launch.cmd](../../l4d2/game/launch.cmd) from the game folder or use the
[desktop shortcut](#desktop-shortcut). The script uses its own directory (`%~dp0`) to find
`left4dead2.exe` and set the game's working directory.

## Installation

For the default installation under `%ProgramFiles(x86)%\Steam\steamapps\common\Left 4 Dead 2`,
run [link.cmd](../../l4d2/link.cmd) once. It creates a symbolic link in the game folder pointing to
`launch.cmd` in the repository. Edits take effect on the next launch.

Rerun `link.cmd` after moving the repository. It skips correct links and keeps a stale link in place
until its replacement is ready. If Windows denies permission to create links, run `link.cmd` as administrator.
If the game folder already contains a regular `launch.cmd` file, move it aside before linking.

For a standalone installation or another Steam library, copy `launch.cmd` beside `left4dead2.exe` instead.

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

## Desktop shortcut

For the default installation, copy [Left 4 Dead 2.lnk](../../l4d2/game/Left%204%20Dead%202.lnk) to the desktop.
The shortcut starts `launch.cmd` minimized and uses the icon from `left4dead2.exe`.
For another Steam library, create a shortcut to that library's copy of `launch.cmd`.
