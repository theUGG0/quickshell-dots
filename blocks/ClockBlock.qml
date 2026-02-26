import Quickshell
import QtQuick
import QtQuick.Controls 
import "../services"
import ".."
Item {
    id: root
    implicitWidth: clockButton.implicitWidth
    implicitHeight: clockButton.implicitHeight

    Button {
        id: clockButton
        text: Time.time
        implicitWidth: Math.max(40, contentItem.implicitWidth + 16)
        implicitHeight: 20
        height: 20
        
        background: Rectangle {
            color: clockButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
            radius: 5
            border.width: 1
            border.color: Theme.buttonBorder
        }
        
        contentItem: Text {
            text: clockButton.text
            color: Theme.buttonText
            font.family: "JetBrainsMono Nerd Font Propo"
            font.pixelSize: 10
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
        
        onClicked: {
            Time.secondPrecision = !Time.secondPrecision
        }
    }
}