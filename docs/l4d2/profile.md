# Left 4 Dead 2 client profile

The [launcher](launch.md#launch-options) and **F8** both run
[profile.cfg](../../l4d2/game/left4dead2/cfg/lega/profile.cfg). Keeping **F9** separate
allows live edits without losing unrelated settings. Press **F9** then **F8** to reset
the saved binds and variables in the snapshot before reapplying the profile.

## Reload and reset

**F8** changes only the settings and binds in the profile. Removing a line leaves its value
in memory, and the game can save it in `config.cfg`. For example, the static green crosshair
inherits a saved `cl_crosshair_alpha 128`. F9 restores full opacity (`255`), which F8 preserves.

**F9** runs [default.cfg](../../l4d2/game/left4dead2/cfg/lega/default.cfg). It loads
[stock.cfg](../../l4d2/game/left4dead2/cfg/lega/stock.cfg), a clean first-launch `config.cfg`
captured with Steam Cloud disabled. Its `unbindall` clears every binding before restoring the
42 stock binds. The snapshot also disables the console. `default.cfg` restores the F8 shortcut.
Pressing it re-enables the console and restores all five profile binds. Running `stock.cfg`
directly loses F8.

Resetting only profile overrides would miss changes made through menus. The bundled
`config_default.cfg` mainly restores binds, and
[`reset_gameconvars`](https://convars.l4d2node.org/#:~:text=reset_gameconvars) requires cheats
and resets only a subset of variables.

The [engine reference](../../l4d2/reference/engine-defaults.txt) records built-in defaults for
all 286 snapshot variables plus two absent from the snapshot. Only the detected speaker layout
differs. `default.cfg` covers all three cases.

| Setting                  | First launch | F9    | Reason                                                    |
|--------------------------|--------------|-------|-----------------------------------------------------------|
| `windows_speaker_config` | `7` (7.1)    | `-1`  | Restore the engine default after the headphones override. |
| `fps_max`                | Absent       | `300` | Restore the engine cap after uncapped play.               |
| `cl_showfps`             | Absent       | `0`   | Hide the FPS counter after F10.                           |

**F10** toggles the FPS counter. **F11** cycles the
[network graph](https://convars.l4d2node.org/#:~:text=net_graph%20cl) through off, statistics,
packet graphs and legend. The game can save `net_graph` across launches. F8 preserves both
indicators. The snapshot already contains `net_graph 0`, so only the FPS counter needs a correction.

**F7** requests RCON status and then attempts to send `RCON test` to public chat regardless
of the status result. F9 removes the bind but leaves the
[local password](launch.md#local-settings) in memory.

## Video settings

[video.txt](../../l4d2/game/left4dead2/cfg/video.txt) holds the active preset. It stays writable
so menu changes pass through the symbolic link and appear in `git diff` after the game exits.
The game generates [videodefaults.txt](../../l4d2/reference/videodefaults.txt) on first launch
for the detected hardware. Keep it as a comparison point only. Installing it would carry one
machine's device IDs and detected settings to another.

Borderless mode keeps Alt+Tab quick. Match the desktop resolution (2560 × 1440 here) to fill the
display. The game saves MSAA Off as `mat_antialias 1` with `mat_aaquality 0` and shows automatic
`mat_queue_mode -1` as Multicore Rendering Enabled.

F9 leaves the video file and launch options alone. The snapshot sets `mat_grain_scale_override`
to `1` in memory, so the profile explicitly sets it to `0` to remove film grain on reload.

## Frame pacing

`fps_max 0` removes the engine cap and the video preset disables VSync.
`engine_no_focus_sleep 0` removes the 50 ms idle delay to keep motion smooth while the game
remains visible after Alt+Tab. This increases background load and leaves audio behavior unchanged.
[Ultimate Config](https://github.com/theletterjwithadot/Ultimate-Config-for-L4D2/blob/master/cfg/ultimateconfig/core/core_video.cfg#L65-L78)
uses the same background setting but reinstates the 300 FPS cap.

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
bypasses Windows pointer speed. The game still averages movement over two frames with `m_filter 1`
to smooth abrupt changes. F8 leaves acceleration untouched. F9 disables it.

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
