# omarchy-switcher

A window switcher for [Omarchy](https://omarchy.org), inside its own menu.

A community plugin, not part of Omarchy itself.

It adds a **Windows** entry at the end of the Omarchy menu. It lists every open
window, from any workspace, minimized ones included. Pick one to go to it; a
minimized window comes back to the workspace it came from. As in any other
submenu, you can go back without picking anything.

**Desktop**, always last, minimizes every window of the current workspace. Pick it
again to bring back those still minimized. A window you pick in between comes back
alone.

<p>
  <img src="images/menu.png" width="280" align="top" alt="The Omarchy menu, with Windows as its last entry">
  <img src="images/windows.png" width="280" align="top" alt="The Windows submenu, listing the open windows and Desktop">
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

## Update and remove

```bash
omarchy plugin update io.github.nsklaus.switcher
omarchy restart shell    # the running shell can keep the previous version

omarchy plugin remove io.github.nsklaus.switcher
```

Removing it puts Omarchy's menu back as it was. If you added the `Super + Tab` line,
remove it too.

## Good to know

- **It stands in for Omarchy's menu.** Omarchy has no setting to add a list like this
  one to its menu, so the plugin loads the installed menu and adds to it. Nothing is
  copied, so updates to the menu still reach you, but a big change to it could break
  the plugin. This brings the original menu back, from a terminal:
  `omarchy plugin disable io.github.nsklaus.switcher`
- Only one plugin at a time can stand in for the menu.
- `Super + M` and the "−" titlebar button are Omarchy's own way to minimize, and the
  switcher lists those windows too. They do nothing when the dock's visibility is
  `off`.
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
