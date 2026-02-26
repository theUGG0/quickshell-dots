import Quickshell
import Quickshell.Hyprland
import QtQuick
import "./widgets" as Widgets
import "./services"

ShellRoot {
    id: shellRoot

    property alias menu: mainMenu

    Widgets.Bar {
        id: mainBar
        menu: mainMenu
    }
    Widgets.Menu {
        id: mainMenu
    }
}
