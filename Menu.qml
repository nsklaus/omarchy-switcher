import QtQuick
import qs.Commons as Commons
import "file:///usr/share/omarchy/shell/plugins/menu" as Omarchy
import "file:///usr/share/omarchy/shell/plugins/menu/MenuModel.js" as MenuModel

// Omarchy's own menu, as installed, plus a Windows submenu at the end of it.
// Omarchy's menu files can only point at the providers its menu already has, so
// both the provider and the row that uses it are added here.
Omarchy.Menu {
  readonly property string switcher: Commons.Util.shellQuote(Qt.resolvedUrl("bin/omarchy-switcher").toString().replace(/^file:\/\//, ""))
  readonly property var windowsRow: MenuModel.normalizeItem("omarchy-switcher", { icon: "\u{F05B2}", label: "Windows", provider: "omarchy-switcher" })

  // The user's menu file replaces this list each time it is read.
  function addWindowsRow() {
    if (userMenuItems.indexOf(windowsRow) === -1) userMenuItems = userMenuItems.concat([windowsRow])
  }
  onUserMenuItemsChanged: addWindowsRow()

  // A provider gives all its rows one icon. Ours sends each row's own in the
  // field meant for a search term; it is moved here, before the rows are drawn.
  onItemsChanged: {
    for (const id in items) {
      const row = items[id]
      if (row.parent !== windowsRow.id || row.searchTerms.length === 0) continue
      row.icon = row.searchTerms[0]
      row.searchTerms = []
    }
  }

  // The menu caps its height at that of the submenu it opened on. Going back
  // from Windows opened directly (Super + Tab), the main menu would stay as
  // short, so it gets its own size again.
  onActiveMenuChanged: {
    if (activeMenu !== "root") return
    for (let i = 0; i < data.length; i++) {
      if (data[i].maxRowsHeight === undefined) continue
      data[i].cardTop = -1
      data[i].maxRowsHeight = -1
    }
  }

  Component.onCompleted: {
    providers["omarchy-switcher"] = {
      script: switcher + " list",
      icon: "\u{F05B2}",
      volatile: true,
      actionFor: function(value) { return switcher + " go " + Commons.Util.shellQuote(value) }
    }
    addWindowsRow()
  }
}
