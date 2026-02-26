import Quickshell
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../services"
import "../widgets" as Widgets
import ".."
Item {
    id: root
    
    width: networkButton.width
    height: networkButton.height

    // Network status button
    Button {
        id: networkButton
        
        background: Rectangle {
            color: networkButton.hovered ? Theme.cardBackgroundHover : Theme.transparent
            radius: 3
            border.width: 1
            border.color: networkButton.hovered ? Theme.borderLight : Theme.transparent
        }
        
        contentItem: Row {
            spacing: 4
            
            // Main connection indicator
            Rectangle {
                width: 6
                height: 6
                radius: 3
                color: Network.connected ? Theme.networkConnectedDark : Theme.statusInactive
                anchors.verticalCenter: parent.verticalCenter
            }
            
            // VPN indicator
            Rectangle {
                width: 4
                height: 4
                radius: 2
                color: Theme.networkConnectedDark
                anchors.verticalCenter: parent.verticalCenter
                visible: Network.vpnConnected
            }
            
            // Connection name
            Text {
                text: getNetworkText()
                color: Theme.textPrimary
                font.pixelSize: 10
                anchors.verticalCenter: parent.verticalCenter
                visible: Network.connected && text !== ""
                elide: Text.ElideRight
                maximumLineCount: 1
            }
        }
        
        onClicked: {
            // Network management is now handled in the menu
            // This button just shows current status
        }
        
        ToolTip.visible: networkButton.hovered
        ToolTip.text: getTooltipText()
        ToolTip.delay: 500
    }
    
    // Helper functions - now using Theme colors
    // Note: getNetworkColor() is now replaced by Theme.getNetworkStatusColor()
    
    function getNetworkText() {
        if (Network.connected) {
            return Network.connectionName
        }
        return ""
    }
    
    function getTooltipText() {
        var tooltip = ""
        
        if (Network.connected) {
            tooltip += `Connected: ${Network.connectionName} (${Network.connectionType})`
        } else {
            tooltip += "Not connected"
        }
        
        if (Network.vpnConnected) {
            tooltip += `\nVPN: ${Network.vpnName}`
        }
        
        if (!Network.wifiEnabled && !Network.ethernetConnected) {
            tooltip += "\nNo network available"
        }
        
        return tooltip
    }
    
    Component.onCompleted: {
        Network.refreshNetworkStatus()
    }
}