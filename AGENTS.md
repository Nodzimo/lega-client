# Lega Client Agent Guide

Lega Client maintains portable game configurations, scripts and client-side modifications.

## Counter-Strike 2

Follow the [first-launch guide](docs/cs2/first-launch.md) to verify the build and refresh the
[references](cs2/reference/). Reserve `cs2/game/` for portable settings under the installation's
`game/` directory. Keep Steam account files and hardware-specific settings out of Git.

## Left 4 Dead 2

The [L4D2 game directory](l4d2/game/) mirrors the root of a Left 4 Dead 2 installation.

- [Windows launcher](docs/l4d2/launch.md) covers installation, symbolic links and startup order.
- [Client profile](docs/l4d2/profile.md) explains the settings and in-game reset.
- [Configuration recovery](docs/l4d2/recovery.md) covers a clean first launch and reference checks.

### Editing CFG files

- Keep launch options in `launch.cmd` and the display preset in `video.txt`. The game owns `config.cfg`.
- Group overrides by topic in [settings/](l4d2/game/left4dead2/cfg/lega/settings/). Use `general.cfg`
  when no existing topic fits. Put key bindings in [binds/](l4d2/game/left4dead2/cfg/lega/binds/).
- Keep [profile.cfg](l4d2/game/left4dead2/cfg/lega/profile.cfg) limited to `exec` commands.
  Resolve `exec` paths from `left4dead2/cfg/`, including the `lega/` prefix.
- Alphabetize independent variables and `exec` paths within each group. Keep prerequisites first
  and preserve the key groups in `keyboard.cfg`.
- Check engine defaults with `help <name>` in the client console and stock binds in
  [stock.cfg](l4d2/game/left4dead2/cfg/lega/stock.cfg). Keep that first-launch snapshot intact.
- Use `// <engine default> | <English menu label> = <selected value>` for menu settings and
  `// <stock binding> | <action>` for binds. For console-only settings, use `// <engine default>`
  or `// <engine default> | <note>`. Align `//` and `|` with spaces.
- Reserve notes for non-obvious behavior the documentation does not already explain.
  Use periods only between sentences.
- Check both reload and reset when changing an override or toggle. Add a correction to
  [default.cfg](l4d2/game/left4dead2/cfg/lega/default.cfg) only if `stock.cfg` omits the variable
  or differs from its [engine default](l4d2/reference/engine-defaults.txt).
- Define each custom binding once. Change the [profile reload](docs/l4d2/profile.md#reload-and-reset)
  shortcut in [binds/reload.cfg](l4d2/game/left4dead2/cfg/lega/binds/reload.cfg).
- Save CFG files as UTF-8 without a BOM. Use straight quotes and decimal points.

## Documentation

Leave key assignments and self-explanatory commands in CFG files. Explain non-obvious client behavior
in the relevant guide. Check the explanation against the configuration and its sources. Keep the
reason for each decision and any evidence or alternatives that explain its limits.
