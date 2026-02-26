import Quickshell
import QtQuick
import QtQuick.Controls

import ".."
import "../services"

Item {
    implicitWidth: buttonRow.implicitWidth
    implicitHeight: buttonRow.implicitHeight
    
    Row {
        id: buttonRow
        spacing: 8
        anchors.centerIn: parent
        
        Button {
            id: shutdownButton
            width: 80
            height: 32
            background: Rectangle {
                color: shutdownButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
                radius: 6
                border.width: 1
                border.color: Theme.buttonBorder
            }
            
            contentItem: Text {
                text: "⏻"
                color: Theme.buttonText
                font.family: "JetBrainsMono Nerd Font Propo"
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            onClicked: {
                Power.shutdown()
            }
        }

        Button {
            id: rebootButton
            width: 80
            height: 32
            background: Rectangle {
                color: rebootButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
                radius: 6
                border.width: 1
                border.color: Theme.buttonBorder
            }
            
            contentItem: Text {
                text: "↻"
                color: Theme.buttonText
                font.family: "JetBrainsMono Nerd Font Propo"
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            onClicked: {
                Power.reboot()
            }
        }

        Button {
            id: suspendButton
            width: 80
            height: 32
            background: Rectangle {
                color: suspendButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
                radius: 6
                border.width: 1
                border.color: Theme.buttonBorder
            }

            contentItem: Text {
                text: "⏾"
                color: Theme.buttonText
                font.family: "JetBrainsMono Nerd Font Propo"
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            onClicked: {
                Power.suspend()
            }
        }

        Button {
            id: logoutButton
            width: 80
            height: 32
            background: Rectangle {
                color: logoutButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
                radius: 6
                border.width: 1
                border.color: Theme.buttonBorder
            }

            contentItem: Text {
                text: "󰍃"
                color: Theme.buttonText
                font.family: "JetBrainsMono Nerd Font Propo"
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            onClicked: {
                Power.logout()
            }
        }
    }
}