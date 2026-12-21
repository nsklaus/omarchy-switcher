import QtQuick
import Quickshell
import qs.Commons as Commons
import "file:///usr/share/omarchy/shell/plugins/menu" as Omarchy
import "file:///usr/share/omarchy/shell/plugins/menu/MenuModel.js" as MenuModel

// Omarchy's own menu, as installed, plus a Windows submenu at the end of it, and Apps
// sorted into categories.
// Omarchy's menu files can only point at the providers its menu already has, so
// both the provider and the row that uses it are added here.
Omarchy.Menu {
  readonly property string switcher: Commons.Util.shellQuote(Qt.resolvedUrl("bin/omarchy-switcher").toString().replace(/^file:\/\//, ""))
  readonly property var windowsRow: MenuModel.normalizeItem("omarchy-switcher", { icon: "\u{F05B2}", label: "Windows", provider: "omarchy-switcher" })

  // Apps opens on these submenus rather than the dock's app grid, unless the user's
  // menu file has its own Apps row. The menu hides the submenus left empty.
  property bool appCategories: false
  readonly property var categoryRows: [
    ["Game", "Games", "\u{F0297}"],
    ["AudioVideo", "Sound & Video", "\u{F075A}"],
    ["Development", "Development", "\u{F0174}"],
    ["Education", "Education", "\u{F0474}"],
    ["Graphics", "Graphics", "\u{F02E9}"],
    ["Network", "Internet", "\u{F059F}"],
    ["Office", "Office", "\u{F00D6}"],
    ["Settings", "Settings", "\u{F0493}"],
    ["System", "System", "\u{F0379}"],
    ["Utility", "Utilities", "\u{F05B7}"],
    ["Other", "Other", "\u{F01D8}"]
  ].map(([id, label, icon]) => MenuModel.normalizeItem("app-category." + id.toLowerCase(), { parent: "apps", label: label, icon: icon }))

  // The categories an app declares, in its own order, except that a game is one
  // even when it says something else first (Steam).
  function categoryRowId(appId) {
    const entry = DesktopEntries.byId(appId)
    const declared = entry ? Array.from(entry.categories) : []
    if (declared.includes("Game")) declared.unshift("Game")
    const row = declared.map(name => categoryRows.find(row => row.id === "app-category." + name.toLowerCase())).find(row => row)
    return row ? row.id : "app-category.other"
  }

  // The user's menu file replaces this list each time it is read.
  function addRows() {
    if (userMenuItems.indexOf(windowsRow) !== -1) return
    appCategories = userMenuItems.every(row => row.id !== "apps")
    userMenuItems = userMenuItems.concat(appCategories ? categoryRows : [], [windowsRow])
  }
  onUserMenuItemsChanged: addRows()

  // A provider gives all its rows one icon. Ours sends each row's own in the
  // field meant for a search term; it is moved here, before the rows are drawn.
  // Apps move to their category here too: the menu puts them all under Apps.
  onItemsChanged: {
    if (appCategories && items.apps) {
      items.apps.kind = "menu"
      items.apps.action = ""
    }
    for (const id in items) {
      const row = items[id]
      if (appCategories && row.kind === "app") row.parent = categoryRowId(row.appId)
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
    addRows()
  }
}
