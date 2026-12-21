# omarchy-switcher

Switch between your windows and get minimized ones back, without the dock.

## Why

In [Omarchy](https://omarchy.org), the dock is what brings a minimized window back. If
you don't want a dock, you are stuck:

- With **Disable Dock** in the menu, Omarchy no longer lets you minimize at all.
- With the dock's plugin disabled, windows still minimize, but nothing on screen shows
  them or brings them back.

This plugin was made to replace the dock for that. One list shows every window, open or
minimized, so you can switch between them and never lose one.

## What it does

It adds a **Windows** entry at the end of the Omarchy menu. It lists the windows of all
workspaces, minimized ones included. Pick one to go to it; a minimized window comes back
to the workspace it came from. As in any other submenu, you can go back without picking
anything.

**Desktop**, always last, minimizes every window of the current workspace. Pick it
again to bring back those still minimized. A window you pick in between comes back
alone.

<p>
  <img src="images/menu.png" width="278" align="top" alt="The Omarchy menu, with Windows as its last entry">
  <img src="images/windows.png" width="278" align="top" alt="The Windows submenu, listing the open windows and Desktop">
</p>

## Install

```bash
omarchy plugin add https://github.com/nsklaus/omarchy-switcher
omarchy plugin enable io.github.nsklaus.switcher
```

**Answer no when `add` offers to enable it**, then run the second command. Enabling it
from `add` also asks where to put the menu's icon in the bar, which moves it from its
usual place. The second command leaves it where it is.

It needs nothing else: Windows is then the last entry of the Omarchy menu. If you don't
see it, scroll down or type `win`.

### Super + Tab (optional)

Omarchy uses `Super + Tab` for the next workspace, so the plugin leaves it alone. To
go straight to the Windows submenu with it instead, add this to
`~/.config/hypr/bindings.lua`:

```lua
o.rebind("SUPER + TAB", "Windows", { menu = "omarchy-switcher" })
```

### Without the dock (optional)

The plugin works with or without the dock. To remove the dock and still be able to
minimize with `Super + M` or the "−" titlebar button:

```bash
omarchy dock visibility hidden
omarchy plugin disable omarchy.dock
```

Don't use **Disable Dock** in the menu for this: it turns those two off as well.

**Apps** in the Omarchy menu and `Super + Alt + Space` open the dock's app grid, so they
stop working without it. To list the apps in the menu instead, add this line inside the
braces of `~/.config/omarchy/extensions/omarchy-menu.jsonc`:

```jsonc
"apps": {"icon":"󰀻","label":"Apps","aliases":["app","applications"],"provider":"apps"}
```

And this one to `~/.config/hypr/bindings.lua`:

```lua
o.rebind("SUPER + ALT + SPACE", "Apps", { menu = "apps" })
```

### Apps by category (optional)

<img src="images/apps.png" width="278" alt="The Apps submenu, listing categories instead of applications">

The plugin can also sort **Apps** into submenus: Games, Internet, Office... To turn it on,
put this line inside the braces of `~/.config/omarchy/extensions/omarchy-menu.jsonc`, in
place of the `"apps"` line above if you added it:

```jsonc
"apps": {"icon":"󰀻","label":"Apps","aliases":["app","applications"],"provider":"app-categories"}
```

Each app goes where its desktop file says, and typing its name still finds it directly.
Without the plugin, Apps would be empty with this line: put `"provider":"apps"` back before
removing it.

## Update and remove

```bash
omarchy plugin update io.github.nsklaus.switcher
omarchy restart shell    # the running shell can keep the previous version

omarchy plugin remove io.github.nsklaus.switcher
```

Removing it puts Omarchy's menu back as it was. If you added the `Super + Tab` line,
remove it too. If you disabled the dock, `omarchy plugin enable omarchy.dock` brings it
back; remove the two Apps lines to get its app grid back as well.

## Good to know

- **It stands in for Omarchy's menu.** Omarchy has no setting to add a list like this
  one to its menu, so the plugin loads the installed menu and adds to it. Nothing is
  copied, so updates to the menu still reach you, but a big change to it could break
  the plugin. This brings the original menu back, from a terminal:
  `omarchy plugin disable io.github.nsklaus.switcher`
- Only one plugin at a time can stand in for the menu.
- Searching the Omarchy menu also finds open windows.
- It needs nothing beyond what Omarchy installs, and makes no network access.
- Tested with Omarchy 4.6.1 and Hyprland 0.57.2, on a single monitor.

## How it works

- `bin/omarchy-switcher`: all the logic. `list` prints the submenu's rows, `go` acts on
  the one picked.
- `Menu.qml`: Omarchy's menu, plus the Windows submenu.
- `BarWidget.qml`: Omarchy's menu icon, which would otherwise leave the bar along with
  the original menu.

## Credits

Based on [omarchy-window-switcher](https://github.com/xadacka/omarchy-window-switcher)
by xadacka. MIT license.
