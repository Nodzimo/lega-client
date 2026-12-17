# Left 4 Dead 2 client profile

The [launcher](launch.md#launch-options) applies
[profile.cfg](../../l4d2/game/left4dead2/cfg/lega/profile.cfg) over the game's saved settings.
Reloading the same file applies edits without discarding unrelated changes.

## Reload and reset

Removing an override leaves its current value in memory. The game can save that value in
`config.cfg` across launches. To restore the settings covered by the snapshot,
run [default.cfg](../../l4d2/game/left4dead2/cfg/lega/default.cfg) before reloading the profile.
Use [configuration recovery](recovery.md) to regenerate the files themselves.

The reset uses [stock.cfg](../../l4d2/game/left4dead2/cfg/lega/stock.cfg), a clean first-launch
`config.cfg` captured with Steam Cloud disabled. It covers menu changes that reversing the
profile's overrides would miss. The bundled `config_default.cfg` mainly restores binds, and
[`reset_gameconvars`](https://convars.l4d2node.org/#:~:text=reset_gameconvars) requires cheats
and resets only a subset of variables.

The snapshot clears all binds with `unbindall`, restores stock bindings and disables the console.
`default.cfg` then loads the same [reload binding](../../l4d2/game/left4dead2/cfg/lega/binds/reload.cfg)
as `profile.cfg` so the shortcut still works with the console disabled.
Clearing binds leaves the [RCON password](launch.md#local-settings) in memory.

First launch records the detected speaker layout (`windows_speaker_config 7`) and omits
`fps_max` and `cl_showfps`. The reset uses the [engine defaults](../../l4d2/reference/engine-defaults.txt)
for these exceptions. It also clears the position overlay because the snapshot omits
[`cl_showpos`](https://convars.l4d2node.org/#:~:text=cl_showpos%20cl).

The game [archives `net_graph`](https://convars.l4d2node.org/#:~:text=net_graph%20cl),
so the snapshot already restores `0` (hidden). Use `1` to monitor FPS and ping.
Mode `2` adds a graph of packet payloads, and `3` adds a legend for the color-coded data types.
[`net_graphpos`](https://steamcommunity.com/sharedfiles/filedetails/?id=945332738#:~:text=net_graphpos)
positions the graph along the bottom edge. Use `1` for right, `2` for center and `3` for left.

## Key bindings

Keep the number row bound to `slot1` through `slot10`. In paginated
[SourceMod radio menus](https://wiki.alliedmods.net/Menu_API_(SourceMod)#Menus),
`6` and `7` can select items. [Rebinding `8`, `9` or `0`](https://left4vendetta.com/help/#bind-fix)
can disable **Previous**, **Next** or **Exit**, respectively.

`bind` accepts one key. For a
[held modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=2703909082#8397223),
keep the target key bound to one alias. Use the modifier's `+` alias to
[switch the action](https://steamcommunity.com/app/550/discussions/0/3367027831303946919/#c3367027831303953367)
on press. Restore the base action on release (`-`) and on profile load.
This keeps temporary bindings out of `config.cfg`.

### Survivor slots

The
map's [survivor set](https://github.com/SilvDev/Left4DHooks/blob/main/sourcemod/scripting/include/left4dhooks.inc#L622-L636)
determines which character occupies each [slot](https://steamcommunity.com/app/550/discussions/0/3819659084195141213/).
The HUD shows the local player separately, so portrait order is unreliable for identifying slots.

| Slot ID | L4D1    | L4D2     |
|---------|---------|----------|
| 0       | Bill    | Nick     |
| 1       | Zoey    | Rochelle |
| 2       | Louis   | Coach    |
| 3       | Francis | Ellis    |

In [`jointeam 2 <name>`](https://steamcommunity.com/app/550/discussions/0/1729827777340637922/),
`2` selects the Survivor team. [Go idle](https://steamcommunity.com/sharedfiles/filedetails/?id=2681204023)
before requesting an available bot by name.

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
so [settings/video.cfg](../../l4d2/game/left4dead2/cfg/lega/settings/video.cfg) sets
`mat_grain_scale_override` to remove it on reload.

## Frame pacing

`engine_no_focus_sleep 0` removes the 50 ms idle delay to keep motion smooth while the game
remains visible after Alt+Tab. This increases background load.
[Ultimate Config](https://github.com/theletterjwithadot/Ultimate-Config-for-L4D2/blob/master/cfg/ultimateconfig/core/core_video.cfg#L65-L78)
uses the same background setting, but importing its full preset would reinstate the 300 FPS cap.

[`fps_max 0`](https://steamcommunity.com/sharedfiles/filedetails/?id=2871590291) disables the
engine's frame rate limit. If FPS stays capped, check VSync and the driver's **Max Frame Rate**.
NVIDIA has a separate
[Background Application Max Frame Rate](https://www.nvidia.com/content/Control-Panel-Help/vLatest/en-us/mergedProjects/nv3d/Manage_3D_Settings_%28reference%29.htm)
that can still throttle an unfocused game. On hybrid systems, check
[GPU Engine in Task Manager](https://www.dell.com/support/kbdoc/en-us/000190229/how-to-set-nvidia-video-as-the-default-with-computers-that-have-integrated-and-discrete-video-cards)
for `left4dead2.exe` before comparing renderers.

The profile keeps DX9 on Windows. A [Radeon RX 6800 comparison](https://www.youtube.com/watch?v=6zTk2qQX_ME)
favored DX9 in quiet scenes and a modified DXVK setup during hordes. That result cannot predict
the effect of [
`-vulkan` with the bundled renderer](https://steamcommunity.com/games/L4D2/announcements/detail/4625740823862061052).
A [GeForce report](https://github.com/doitsujin/dxvk/issues/5705) describes intermittent stutter
with DXVK on Windows. Its cause remains unclear.

Thread scheduling stays with the game and Windows. A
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

**Mouse Acceleration** switches [`m_customaccel`](https://convars.l4d2node.org/#:~:text=m_customaccel)
between `0` (off) and `3` (on). In `keyboardmouse.res`, **Acceleration Amount** adjusts
`m_customaccel_exponent` from `1.00` to `1.40` in steps of `0.01`.
In [Valve's Source SDK formula](https://github.com/ValveSoftware/source-sdk-2013/blob/80092f45d567dd680e798f1f9245e719f5fe2155/src/game/client/in_mouse.cpp#L415-L491),
mode `3` at `1.00` gives a constant multiplier even with acceleration enabled. Above `1.00`,
a faster swipe turns farther over the same distance.

The console also exposes modes `1` and `2`. Mode `1` adds a movement-dependent amount to base
sensitivity. `m_customaccel_scale` controls the gain and `m_customaccel_max` caps the result (`0` leaves it uncapped).
Mode `2` also scales the horizontal and vertical axes by `m_yaw` and `m_pitch`.

## Audio

Music gain combines both sliders (`0.05 × 0.50 = 2.5%`). `voice_scale` controls incoming speech. **Microphone
Sensitivity** sets the Open Mic activation threshold (`voice_threshold`).
The audio menu
handles [transmit volume and microphone boost](https://github.com/ValveSoftware/source-sdk-2013/blob/80092f45d567dd680e798f1f9245e719f5fe2155/src/public/ivoicetweak.h#L15-L23)
separately from received voice volume.

The binding toggles [`closecaption`](https://convars.l4d2node.org/#:~:text=closecaption%20eng)
to show or hide captions. It preserves the [`cc_subtitles`](https://convars.l4d2node.org/#:~:text=cc_subtitles%20cl)
setting for **Subtitles Only** (`1`, dialogue) or **Full Captions** (`0`, dialogue and sound effects).

If [audio distorts after a map change](https://steamcommunity.com/app/550/discussions/0/4891437254537121357/),
[`snd_restart`](https://convars.l4d2node.org/#:~:text=snd_restart%20eng) restarts the client's
audio system without disconnecting. The game may pause briefly.

`engine_no_focus_sleep` does not keep audio playing after Alt+Tab. The stock L4D2 client
lacks the [`snd_mute_losefocus` switch](https://github.com/ValveSoftware/Source-1-Games/issues/7374)
available in other Source games.

### Voice chat

[`voice_spatialize`](https://convars.l4d2node.org/#:~:text=voice_spatialize%20cl) requests
directional voice chat. Compare `0` and `1` in stereo. With a teammate speaking on your left,
turn 180° and listen for their voice to shift to the right.

Run `voice_show_mute` in the client console to see player numbers and mute status.
Use the current number for `N` in `voice_mute N` or `voice_unmute N`. Numbers can change
as players join or leave.

In Windows build `26770911`, `matchmaking.dll` stores mutes in memory by
[player ID](https://github.com/alliedmodders/hl2sdk/blob/l4d2/public/matchmaking/imatchvoice.h#L14-L32).
[Mutes persist across maps in the same lobby](https://steamcommunity.com/sharedfiles/filedetails/?id=609108162#:~:text=This%20will%20persist).
The [client voice ban manager](https://github.com/ValveSoftware/source-sdk-2013/blob/master/src/game/shared/voice_banmgr.cpp#L14-L16)
writes `voice_ban.dt` separately. After restarting the game, check `voice_show_mute` again.

`voice_unmute all` unmutes everyone currently connected.
[`voice_reset_mutelist`](https://convars.l4d2node.org/#:~:text=voice_reset_mutelist) clears
the entire mute list, including players who have left.

## Crosshair and color blindness

Keep [`cl_colorblind`](https://convars.l4d2node.org/#:~:text=cl_colorblind) at `0` for custom RGB. **Crosshair Only**
(`1`) gives Survivors a high-contrast black-and-white crosshair. **Enabled** (`2`) also changes the health bar palette
and
[player outlines](https://media.gdcvault.com/gdc2019/presentations/Solving%20An%20Invisible%20Problem-Colour-Blindness.pdf#page=49).

## Multiplayer

- **Spectating Free Look** (`spec_allowroaming`) adds a free camera to the views available
  while dead or
  spectating. [Jump cycles the views](https://steamcommunity.com/app/550/discussions/0/3728450372144988440/).
  The server can restrict camera modes for dead players through
  [`mp_forcecamera`](https://convars.l4d2node.org/#:~:text=mp_forcecamera).
- [Gore Low](https://steamcommunity.com/sharedfiles/filedetails/?id=2871491680) disables client
  wounds. [`-lv` makes bodies disappear quickly](https://steamcommunity.com/app/550/discussions/0/3484123157251198756/).
  The menu reports only the wound setting.
- Reconnect after changing the download filter. Spray transfers also depend on server settings.
