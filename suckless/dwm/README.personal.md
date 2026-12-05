# dwm (personal, frozen)

Upstream dwm 6.8 with patches applied, vendored so the dotfiles are the single
source of truth. Not stowed: `./install.sh` builds it and installs to
`~/.local/bin/dwm` (no root needed), `~/.xinitrc` then runs it.

Rebuild after editing `config.h`:

    make -C ~/.dotfiles/suckless/dwm PREFIX=$HOME/.local install clean

then `Super+Shift+r` to restart dwm in place (windows stay open).

## Applied on top of upstream (`patches/`)
- `01-systray.diff`: [systray](https://dwm.suckless.org/patches/systray/) (6.8 version, 3 hunks fixed up by hand)
- `02-personal.diff`:
  - new windows attach to the bottom of the stack (attachbottom)
  - floating windows always open centered; rules can set a float size
    (fraction of the monitor or pixels); `togglefloating` centers too
  - click to focus (`sloppyfocus = 0` in config.h)
  - monocle layout removed (only tile + floating are used)
  - `_NET_ACTIVE_WINDOW` focuses the window (switches tag) instead of only marking it urgent
  - bar: no window title (middle is filled with the accent colour), min bar height (`barheight`)
  - status text split on `\x1f` into modules with padding (`statuspad`) and separator
    lines (`sepwidth`, `SchemeSep`), like waybar; systray gets the bar's background
  - `_GTK_FRAME_EXTENTS` support: CSD apps (Electron/Chromium, GTK) have their
    invisible shadow area placed outside the tile, so the visible part lines up
  - `restart` (Super+Shift+r) re-execs dwm without closing windows
  - `focusdir` / `movedir` (directional focus / swap, floating windows get nudged),
    `movestack`, `focuslast`, `togglefullscreen`, `moveresizekb`,
    `viewadjacent` (nearest tag with windows), `tagadjacent`

Upstream source: https://dl.suckless.org/dwm/dwm-6.8.tar.gz
