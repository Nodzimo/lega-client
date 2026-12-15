# Lega Client Agent Guide

Lega Client maintains portable game configurations, scripts and client-side modifications.
The [L4D2 game directory](l4d2/game/) mirrors the root of a Left 4 Dead 2 installation.

## Left 4 Dead 2

- [Windows launcher](docs/l4d2/launch.md) covers installation, symbolic links and startup order.
- [Client profile](docs/l4d2/profile.md) explains the settings and in-game reset.
- [Configuration recovery](docs/l4d2/recovery.md) covers a clean first launch and reference checks.

### Editing CFG files

- Keep launch options in `launch.cmd` and the display preset in `video.txt`. The game owns `config.cfg`.
- Group overrides by topic in [settings/](l4d2/game/left4dead2/cfg/lega/settings/). Use `general.cfg`
  when no existing topic fits. Put key bindings in [binds/](l4d2/game/left4dead2/cfg/lega/binds/).
- Keep [profile.cfg](l4d2/game/left4dead2/cfg/lega/profile.cfg) limited to `exec` commands.
  Resolve `exec` paths from `left4dead2/cfg/`, including the `lega/` prefix.
- Check engine defaults with `help <name>` in the client console and stock binds in
  [stock.cfg](l4d2/game/left4dead2/cfg/lega/stock.cfg). Keep that first-launch snapshot intact.
- Comment settings as `// def <engine default>, <menu label>, <selected value>`. Use the exact English
  label or a short description for console-only settings. Append a note only when it explains behavior.
  For binds, use `// def <stock binding>, <action>`. Align inline comments with spaces.
- Check both reload and reset when changing an override or toggle. Add a correction to
  [default.cfg](l4d2/game/left4dead2/cfg/lega/default.cfg) only if `stock.cfg` omits the variable
  or differs from its [engine default](l4d2/reference/engine-defaults.txt).
- Define each custom binding once. Change the [profile reload](docs/l4d2/profile.md#reload-and-reset)
  shortcut in [binds/reload.cfg](l4d2/game/left4dead2/cfg/lega/binds/reload.cfg).
- Save CFG files as UTF-8 without a BOM. Use straight quotes and decimal points.

## Documentation

- Preserve technical decisions, their constraints and rationale.
- Retain alternatives and evidence when they explain a decision or establish a limitation.
- Keep each fact in one authoritative place.
- Leave key assignments and self-explanatory commands in CFG files. Document non-obvious behavior.
- Verify documentation against the implementation and supporting sources.
