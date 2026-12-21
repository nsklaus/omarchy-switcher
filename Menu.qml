import QtQuick
import qs.Commons
import "file:///usr/share/omarchy/shell/plugins/menu" as Omarchy
import "file:///usr/share/omarchy/shell/plugins/menu/MenuModel.js" as MenuModel

// Omarchy's own menu, as installed, plus a Windows submenu at the end of it.
// Omarchy's menu files can only point at the providers its menu already has, so
// both the provider and the row that uses it are added here.
Omarchy.Menu {
  readonly property string switcher: Util.shellQuote(Qt.resolvedUrl("bin/nsk-switcher").toString().replace(/^file:\/\//, ""))
  readonly property var windowsRow: MenuModel.normalizeItem("nsk-switcher", { icon: "\u{F05B2}", label: "Windows", provider: "nsk-switcher" })

  // The user's menu file replaces this list each time it is read.
  function addWindowsRow() {
    if (userMenuItems.indexOf(windowsRow) === -1) userMenuItems = userMenuItems.concat([windowsRow])
  }
  onUserMenuItemsChanged: addWindowsRow()

  // A provider gives all its rows one icon. Ours sends each row's own in the
  // field meant for a search term; it is moved here, before the rows are drawn.
  onItemsChanged: {
    for (var id in items) {
      var row = items[id]
      if (row.parent !== windowsRow.id || row.searchTerms.length === 0) continue
      row.icon = row.searchTerms[0]
      row.searchTerms = []
    }
  }

  Component.onCompleted: {
    providers["nsk-switcher"] = {
      script: switcher + " list",
      icon: "\u{F05B2}",
      volatile: true,
      actionFor: function(value) { return switcher + " go " + Util.shellQuote(value) }
    }
    addWindowsRow()
  }
}
