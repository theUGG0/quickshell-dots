import Quickshell
import QtQuick
import QtQuick.Controls
import "../services"
import "../widgets"
import ".."

Item {
    width: childButton.width
    height: childButton.height
    
    property var menu
    property var screen

    Button {
        id: childButton
        implicitWidth: 20
        implicitHeight: 20
        height: 20
        background: Rectangle {
            anchors.fill: parent
            color: childButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
            radius: 5
            border.width: 1
            border.color: Theme.buttonBorder
        }

        contentItem: Text {
            text: Network.connected ? Network.signalStrength ? getSignalStrengthIcon() : "" : "󰤭"
            color: Theme.buttonText
            font.family: "JetBrainsMono Nerd Font Propo"
            font.pixelSize: 10
            anchors.centerIn: parent

        }

    onClicked: {
        if (!menu) return;
        
        if (menu.visible && menu.activeScreen !== screen) {
            menu.activeScreen = screen;
        } else {
            menu.activeScreen = screen;
            menu.visible = !menu.visible;
            menu.showNetworkManager = true;
        }
    }

    }
    function getSignalStrengthIcon() {
        if (Network.signalStrength >= 75) return "󰤨"
        if (Network.signalStrength >= 50) return "󰤥"
        if (Network.signalStrength >= 25) return "󰤢"
        return "󰤟"
    }

}