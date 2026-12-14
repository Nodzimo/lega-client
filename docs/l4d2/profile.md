# Left 4 Dead 2 client profile

The [launcher](launch.md#launch-options) applies
[profile.cfg](../../l4d2/game/left4dead2/cfg/lega/profile.cfg) over the game's saved settings.
Reloading the same file applies edits without discarding unrelated changes.

## Reload and reset

Removing an override leaves its current value in memory. The game can save that value in
`config.cfg` across launches. To restore the settings covered by the snapshot,
run [default.cfg](../../l4d2/game/left4dead2/cfg/lega/default.cfg) before reloading the profile.

The reset uses [stock.cfg](../../l4d2/game/left4dead2/cfg/lega/stock.cfg), a clean first-launch
`config.cfg` captured with Steam Cloud disabled. It covers menu changes that reversing the
profile's overrides would miss. The bundled `config_default.cfg` mainly restores binds, and
[`reset_gameconvars`](https://convars.l4d2node.org/#:~:text=reset_gameconvars) requires cheats
and resets only a subset of variables.

The snapshot clears all binds with `unbindall`, restores stock bindings and disables the console.
`default.cfg` restores the reload shortcut afterward so the profile remains accessible.
Clearing binds leaves the [RCON password](launch.md#local-settings) in memory.

First launch records the detected speaker layout (`windows_speaker_config 7`) and omits
`fps_max` and `cl_showfps`. The reset uses the [engine defaults](../../l4d2/reference/engine-defaults.txt)
for these exceptions. The game [archives `net_graph`](https://convars.l4d2node.org/#:~:text=net_graph%20cl),
so the snapshot already covers it.

## Video settings

[video.txt](../../l4d2/game/left4dead2/cfg/video.txt) holds the active preset. It stays writable
so menu changes pass through the symbolic link and appear in `git diff` after the game exits.
The game generates [videodefaults.txt](../../l4d2/reference/videodefaults.txt) on first launch
for the detected hardware. Keep it as a comparison point only. Installing it would carry one
machine's device IDs and detected settings to another.

Borderless mode keeps Alt+Tab quick. Matching the desktop resolution fills the display.
The game saves MSAA Off as `mat_antialias 1` with `mat_aaquality 0` and shows automatic
`mat_queue_mode -1` as Multicore Rendering Enabled.

The reset leaves `video.txt` and launch options intact. It restores film grain in memory,
so the profile also sets `mat_grain_scale_override` to remove it on reload.

## Frame pacing

`engine_no_focus_sleep 0` removes the 50 ms idle delay to keep motion smooth while the game
remains visible after Alt+Tab. This increases background load and leaves audio behavior unchanged.
[Ultimate Config](https://github.com/theletterjwithadot/Ultimate-Config-for-L4D2/blob/master/cfg/ultimateconfig/core/core_video.cfg#L65-L78)
uses the same background setting, but importing its full preset would reinstate the 300 FPS cap.

The launcher keeps the Windows DX9 renderer and default thread scheduling. A
[community comparison](https://www.reddit.com/r/l4d2/comments/vmhq82/left_4_dead_2_performance_guide_2022/)
found higher average FPS but lower 1% lows when adding `-threads 8` and `-UseAllAvailableCores`
to `-high`. Compare both metrics on the
[same recorded demo](https://www.khronos.org/assets/uploads/developers/library/2012-siggraph-opengl-bof/Valve-Left-4-Dead-2-Linux-SIGGRAPH_Aug12.pdf#page=3)
before switching to `-vulkan` or changing scheduling.

`cl_forcepreload` stays off. A
[Valve engineer](https://www.reddit.com/r/GlobalOffensive/comments/adq2a4/never_install_csgo_on_an_old_hard_drive/edlbh3d/)
reported that forced preloading caused stalls in TF2.
Enabling it here would need evidence of a benefit in L4D2.

## Mouse input

[Raw input](https://learn.microsoft.com/en-us/windows/win32/api/winuser/ns-winuser-rawmouse#remarks)
bypasses Windows pointer speed. The game can still apply its own filtering and acceleration.

The game's `keyboardmouse.res` maps **Mouse Acceleration → Enabled** to
[`m_customaccel 3`](https://convars.l4d2node.org/#:~:text=m_customaccel) and exposes
`m_customaccel_exponent` from `1.00` to `1.40`. In
[Valve's Source SDK formula](https://github.com/ValveSoftware/source-sdk-2013/blob/80092f45d567dd680e798f1f9245e719f5fe2155/src/game/client/in_mouse.cpp#L415-L491),
`1.00` gives a constant multiplier even with acceleration enabled. Above `1.00`, a faster
swipe turns farther over the same distance.

## Audio and multiplayer

- Music gain combines both sliders (`0.05 × 0.50 = 2.5%`). `voice_scale` controls incoming
  speech. Microphone boost and transmit volume are separate input controls.
- [Gore Low](https://steamcommunity.com/sharedfiles/filedetails/?id=2871491680) disables client
  wounds. [`-lv` makes bodies disappear quickly](https://steamcommunity.com/app/550/discussions/0/3484123157251198756/).
  The menu reports only the wound setting.
- Reconnect after changing the download filter. Spray transfers also depend on server settings.
  Free look works where the game mode permits it.
