import Quickshell
import QtQuick
import Quickshell.Services.UPower
import "../services"
import ".."
Item {
    id: root
    width: batteryButton.width
    height: batteryButton.height

    property var battery: UPower.displayDevice
    property bool blinkState: false

    Tooltip { 
        id: batteryTooltip 
        contentComponent: Component {
            Text {
                text: {
                    if (root.battery.timeToEmpty && root.battery.timeToEmpty > 0) {
                        var hours = Math.floor(root.battery.timeToEmpty / 3600)
                        var minutes = Math.floor((root.battery.timeToEmpty % 3600) / 60)
                        return "Time remaining: " + hours + "h " + minutes + "m"
                    } else if (root.battery.timeToFull && root.battery.timeToFull > 0) {
                        var hours = Math.floor(root.battery.timeToFull / 3600)
                        var minutes = Math.floor((root.battery.timeToFull % 3600) / 60)
                        return "Time to full: " + hours + "h " + minutes + "m"
                    } else {
                        return "Battery: " + Math.round(root.battery.percentage * 100) + "%"
                    }
                }
                color: Theme.buttonText
                font.family: "JetBrainsMono Nerd Font Propo"
                font.pixelSize: 10
                padding: 3
            }
        }
    }

    Timer {
        id: blinkTimer
        interval: 500
        running: root.battery.percentage <= 0.15
        repeat: true
        onTriggered: root.blinkState = !root.blinkState
    }

    Rectangle {
        id: batteryButton
        width: batteryText.implicitWidth + 16
        height: 20
        implicitHeight: 20
        
        color: getBatteryColor()
        radius: 5
        border.width: 1
        border.color: Theme.buttonBorder

        Text {
            id: batteryText
            anchors.centerIn: parent
            text: Math.round(root.battery.percentage * 100) + "%"
            color: Theme.buttonText
            font.family: "JetBrainsMono Nerd Font Propo"
            font.pixelSize: 10
        }
        
        MouseArea {
            id: batteryMouseArea
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.NoButton
            onEntered: {
                batteryTooltip.target = batteryButton
                batteryTooltip.positionAbove = false
                batteryTooltip.show()
            }
            onContainsMouseChanged: {
                batteryTooltip.targetHovering = containsMouse
            }
        }

        function getBatteryColor() {
            if (root.battery.percentage <= 0.15 && root.battery.timeToEmpty > 0) {
                return root.blinkState ? Theme.statusError : Theme.buttonBackground;
            }
            else if (batteryMouseArea.containsMouse) {
                return Theme.buttonBackgroundHover;
            }
            else {
                return Theme.buttonBackground;
            }
        }

    }
}
