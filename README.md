# linemode-lsstyle.yazi

A [Yazi](https://github.com/sxyazi/yazi) plugin that adds an `ls -l` style linemode, showing file permissions, owner, modified time, and size — all in one line.

## Preview

```
-rw-r--r-- username   2025-03-01 14:32  1.2 MB
drwxr-xr-x username   2025-01-15 09:10       -
lrwxrwxrwx username   2024-11-20 08:45       -
```

## Requirements

- Yazi 26.x or later

## Installation

```bash
ya pkg add braindevices/linemode-lsstyle
```

Then add the following to your configuration files:

```lua
-- ~/.config/yazi/init.lua
require("linemode-lsstyle"):setup()
```

```toml
# ~/.config/yazi/keymap.toml
[[mgr.prepend_keymap]]
on   = [ "m", "l" ]
run  = "linemode ls_style"
desc = "Linemode: ls style"
```

## Usage

Press `ml` to activate the ls-style linemode. Press `mn`, `ms`, `mm` etc. to switch back to any of the built-in linemodes.

To activate it by default on startup, add to `yazi.toml`:

```toml
# ~/.config/yazi/yazi.toml
[mgr]
linemode = "ls_style"
```

## Sorting without resetting linemode

The default Yazi sort keybindings (`sm`, `ss`, etc.) reset the linemode as a side effect. To preserve your linemode while sorting, add these bindings to your `keymap.toml`:

```toml
# ~/.config/yazi/keymap.toml
[[mgr.prepend_keymap]]
on   = [ ",", "n" ]
run  = "sort natural --reverse=no"
desc = "Sort naturally"

[[mgr.prepend_keymap]]
on   = [ ",", "N" ]
run  = "sort natural --reverse=yes"
desc = "Sort naturally (reverse)"

[[mgr.prepend_keymap]]
on   = [ ",", "m" ]
run  = "sort mtime --reverse=no"
desc = "Sort by modified time"

[[mgr.prepend_keymap]]
on   = [ ",", "M" ]
run  = "sort mtime --reverse=yes"
desc = "Sort by modified time (reverse)"

[[mgr.prepend_keymap]]
on   = [ ",", "b" ]
run  = "sort btime --reverse=no"
desc = "Sort by birth time"

[[mgr.prepend_keymap]]
on   = [ ",", "B" ]
run  = "sort btime --reverse=yes"
desc = "Sort by birth time (reverse)"

[[mgr.prepend_keymap]]
on   = [ ",", "s" ]
run  = "sort size --reverse=no"
desc = "Sort by size"

[[mgr.prepend_keymap]]
on   = [ ",", "S" ]
run  = "sort size --reverse=yes"
desc = "Sort by size (reverse)"

[[mgr.prepend_keymap]]
on   = [ ",", "a" ]
run  = "sort alphabetical --reverse=no"
desc = "Sort alphabetically"

[[mgr.prepend_keymap]]
on   = [ ",", "A" ]
run  = "sort alphabetical --reverse=yes"
desc = "Sort alphabetically (reverse)"
```

## How it works

Yazi's `Linemode` class is a global that only exists in the sync context — the same context `init.lua` runs in. The plugin registers `Linemode:ls_style()` onto that global when `require`d, making it available as a named linemode. No functional plugin entry point is needed.

## License

linemode-lsstyle.yazi is MIT-licensed.
