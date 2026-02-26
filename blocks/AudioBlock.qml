import Quickshell
import QtQuick
import QtQuick.Controls
import ".."
import "../services"

Item {
    implicitWidth: childButton.implicitWidth
    implicitHeight: childButton.implicitHeight
    
    Button {
        id: childButton
        implicitWidth: 20
        height: 20
        background: Rectangle {
            color: childButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
            radius: 5
            border.width: 1
            border.color: Theme.buttonBorder
        }

        contentItem: Text {
            text: Audio.muted ? "󰸈" : "󰕾"
            color: Theme.buttonText
            font.family: "JetBrainsMono Nerd Font Propo"
            font.pixelSize: 12
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        onClicked: {
            Audio.mute()
        }
    }
}