import QtQuick
import qs.Commons
import "file:///usr/share/omarchy/shell/plugins/menu" as Omarchy

// Omarchy's own menu, as installed, plus the provider behind the Windows
// submenu declared in ~/.config/omarchy/extensions/omarchy-menu.jsonc.
// Omarchy has no setting to add a provider, so it is added to its map here.
Omarchy.Menu {
  readonly property string switcher: Util.shellQuote(Qt.resolvedUrl("bin/nsk-switcher").toString().replace(/^file:\/\//, ""))

  Component.onCompleted: {
    providers["nsk-windows"] = {
      script: switcher + " list",
      icon: "\u{F05B2}",
      volatile: true,
      actionFor: function(value) { return switcher + " go " + Util.shellQuote(value) }
    }
  }
}
