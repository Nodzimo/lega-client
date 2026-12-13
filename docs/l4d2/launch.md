# Left 4 Dead 2 launcher for Windows

Copy [launch.cmd](../../l4d2/game/launch.cmd) into the game's installation folder beside `left4dead2.exe`.
With Steam running, launch the game using that copy of the script or the [desktop shortcut](#desktop-shortcut).
The script uses its own directory (`%~dp0`) both to locate the executable and to set the game's working directory.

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

For the default installation under `%ProgramFiles(x86)%\Steam\steamapps\common\Left 4 Dead 2`,
copy [Left 4 Dead 2.lnk](../../l4d2/game/Left%204%20Dead%202.lnk) to the desktop.
The shortcut starts `launch.cmd` minimized and uses the icon from `left4dead2.exe`.
For another Steam library, create a shortcut to that library's copy of `launch.cmd`.
