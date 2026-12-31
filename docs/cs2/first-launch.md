# Counter-Strike 2 first launch on Windows

A new Steam account can use an existing CS2 installation. The installation is shared, so a custom
`autoexec.cfg` can affect another account. Steam keeps each account's files under its own
[`userdata` directory](https://help.steampowered.com/en/faqs/view/68D2-35AB-09A9-7678).

## Before launch

1. Select the intended Steam account. In **Library → Counter-Strike 2 → Properties → General**,
   turn off [Steam Cloud](https://partner.steamgames.com/doc/features/cloud) for CS2 and leave
   **Launch Options** empty. Steam can sync files before the game starts.
2. With Steam running and CS2 closed, use the decimal `ActiveUser` value under
   `HKCU\Software\Valve\Steam\ActiveProcess` to identify `Steam\userdata\<account-id>\730`.
   Record its absence or back up its contents privately. If settings already exist, establish
   their origin before treating the next launch as clean. Leave other accounts untouched.
3. In the Steam library, record `buildid` and `InstalledDepots` from `steamapps\appmanifest_730.acf`.
   Under `steamapps\common\Counter-Strike Global Offensive\game`, save `csgo\steam.inf`,
   `csgo\gameinfo.gi` and the stock files in `csgo\cfg` and `core\cfg`. Compare paths and SHA-1
   hashes with the [depot manifests](https://partner.steamgames.com/doc/store/application/builds#manifests)
   in `Steam\depotcache`. Inventory extra files separately. Resolve any startup overrides first.
4. Save the [reference inputs](#reference-files) for that build. Leave the game unmodified.
   If Steam updates the game, repeat the build and file checks before launching.

## First session

Start CS2 from the Steam library. At the first menu, quit normally without changing settings,
opening the console or starting a match. If the game prompts you to import settings or resolve
a sync conflict, stop before choosing a copy. If training starts automatically, record where
you exited.

Once the game closes, keep Cloud off and save the entire account-specific `730` directory privately
before relaunching. Compare the build and installed files with the pre-launch snapshot.
If the build changed, keep the snapshots separate. Check `local\cfg` for `cs2_machine_convars.vcfg`,
`cs2_user_convars_*.vcfg` and `cs2_user_keys_*.vcfg`. Preserve any `remote` files too.
A missing entry in a saved file alone cannot establish the active value or binding.

The hardware-specific `local\cfg\cs2_video.txt` may be missing after the first session. If it
appears later, save a separate private copy before changing video settings.

On a later launch, use the [client console](https://raw.githubusercontent.com/SteamTracking/GameTracking-CS2/980913a311f4f425dc4fdd2f01571d135aa04472/DumpSource2/commands.txt)
to list active bindings with `key_listboundkeys` and variables that differ from their defaults
with `differences`. Keep these observations separate from the untouched first session.

After verifying the `730` backup and recording any other defaults you need, close CS2. You can
then turn Steam Cloud back on under **Counter-Strike 2 → Properties → General**. If Steam reports
a sync conflict, match the timestamps to the session you want to keep before choosing a copy.

## Reference files

The references cover [Steam build 27459479](https://github.com/SteamTracking/GameTracking-CS2/commit/980913a311f4f425dc4fdd2f01571d135aa04472)
for Windows. Match the installed [`steam.inf`](https://raw.githubusercontent.com/SteamTracking/GameTracking-CS2/980913a311f4f425dc4fdd2f01571d135aa04472/game/csgo/steam.inf)
to the same revision as the dump. Keep reference files outside the game's search paths.

- [Key bindings](../../cs2/reference/user_keys_default.vcfg) preserve both sections of
  `csgo\cfg\user_keys_default.vcfg` with LF line endings and trailing whitespace removed.
- [Console variables](../../cs2/reference/convars.tsv) include every variable marked `archive` in
  the [DumpSource2 list](https://raw.githubusercontent.com/SteamTracking/GameTracking-CS2/980913a311f4f425dc4fdd2f01571d135aa04472/DumpSource2/convars.txt)
  and every entry under `ConVars` in `csgo\gameinfo.gi`. Match by exact name. The `dump_*` columns
  retain the reported default and metadata. The `game_*` columns record each variable's default,
  limits and version independently. A dash marks an absent field. `""` is an empty string.
  For example, `fps_max` has different defaults in the two sources. Check the running client
  before using either as a reset value.
- [Video presets](../../cs2/reference/video-defaults.tsv) compare the four `cfg/video_defaults_*.txt`
  files in `csgo\pak01_dir.vpk` by setting name. The archive's `cfg/video_version.txt` identifies
  version 17.
