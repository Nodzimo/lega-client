# Left 4 Dead 2 configuration recovery

Use the [in-game reset](profile.md#reload-and-reset) for routine changes. Rebuild the local
configuration to recover from unwanted saved settings or capture a clean baseline for a new build.
This leaves Workshop subscriptions and remote Cloud data intact.

## Isolate the previous configuration

1. If L4D2 is running, disable **Sync With Steam Cloud** in the game and quit.
   In Steam's L4D2 properties, disable [Steam Cloud](https://partner.steamgames.com/doc/features/cloud)
   and clear **Launch Options**. Exit Steam before moving files.
2. Rename the installed `left4dead2\cfg` directory in place to an unused backup name.
   This takes the `lega` and `video.txt` links out of the game's search path together.
   They still point into the repository. Editing their targets would change the working copy.
3. If present, move the account's [
   `Steam\userdata\<account-id>\550`](https://help.steampowered.com/en/faqs/view/68D2-35AB-09A9-7678)
   folder outside Steam. Keep each account's backup separate. It can contain both a saved
   `remote\cfg\config.cfg` and sprays under `remote\materials`.

## Capture a clean first launch

1. Restart Steam and [verify the installed files](https://help.steampowered.com/en/faqs/view/0C48-FCBD-DA71-93EB).
   Before launching, save a copy of the restored `cfg`. Expect `config_default.cfg` here.
   If `config.cfg`, `autoexec.cfg`, `video.txt` or `videodefaults.txt` is already present,
   resolve its source before treating the next launch as clean.
2. Keep Cloud off and exclude add-ons that load custom settings. Use Steam's **Play** button
   to bypass the [profile launcher](launch.md#launch-options). Reach the main menu, quit without
   changing settings and save a second copy of `cfg`.

## Verify the references

- **Steam files.** Use `InstalledDepots` in `steamapps\appmanifest_550.acf` to identify the build's
  [depot manifests](https://partner.steamgames.com/doc/store/application/builds#manifests) in
  `Steam\depotcache`. In both copies, check the paths and SHA-1 hashes of all files Steam
  ships under `left4dead2\cfg` against those manifests.
- **Generated files.** The first launch adds `config.cfg`, `video.txt` and `videodefaults.txt`.
  [stock.cfg](../../l4d2/game/left4dead2/cfg/lega/stock.cfg) preserves the first `config.cfg`
  byte for byte. Compare [video defaults](profile.md#video-settings) on matching hardware,
  allowing for Git line endings.
- **Engine defaults.** After saving both snapshots, relaunch without the profile and run
  `help <name>` in the [developer console](https://help.steampowered.com/en/faqs/view/4700-D10E-26BE-DDDD).
  Use `def.` when shown and the current value otherwise. Compare numbers by value. Pin the
  [reference](../../l4d2/reference/engine-defaults.txt) to `PatchVersion` in `left4dead2\steam.inf`
  and `buildid` in `appmanifest_550.acf`.

To resume the profile, close the game and follow the [installation steps](launch.md#installation).
Restoring the old account folder wholesale can bring back the previous `config.cfg`.
