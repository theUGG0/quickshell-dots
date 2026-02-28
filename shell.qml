import Quickshell
import Quickshell.Hyprland
import QtQuick
import "./widgets" as Widgets
import "./services" as Services

ShellRoot {
    id: shellRoot

    property alias menu: mainMenu
    property var networkService: Services.NetworkService

    Widgets.Bar {
        id: mainBar
        menu: mainMenu
    }
    Widgets.Menu {
        id: mainMenu
    }

    
}
