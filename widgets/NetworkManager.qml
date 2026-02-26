import Quickshell
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../services"
import ".."
Column {
    id: root
    
    width: 300
    spacing: 12
    
    // Header
    Row {
        width: parent.width
        
        Text {
            text: "Network Manager"
            color: Theme.textPrimary
            font.pixelSize: 14
            font.weight: Font.Medium
            anchors.verticalCenter: parent.verticalCenter
        }
        
        Item { width: parent.width - refreshButton.width - wifiToggleButton.width - 160 }
        
        Button {
            id: refreshButton
            text: Network.scanning ? "..." : "Refresh"
            width: 60
            height: 24
            
            background: Rectangle {
                color: refreshButton.hovered ? Theme.cardBackgroundHover : Theme.cardBackground
                radius: 3
                border.width: 1
                border.color: Theme.borderLight
            }
            
            contentItem: Text {
                text: refreshButton.text
                color: Theme.textPrimary
                font.pixelSize: 10
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            
            onClicked: {
                Network.refreshAvailableNetworks()
                Network.refreshNetworkStatus()
            }
            
            ToolTip.visible: refreshButton.hovered
            ToolTip.text: "Refresh networks"
        }
        
        Button {
            id: wifiToggleButton
            text: Network.wifiEnabled ? "WiFi On" : "WiFi Off"
            width: 60
            height: 24
            
            background: Rectangle {
                color: wifiToggleButton.hovered ? Theme.cardBackgroundHover : Theme.cardBackground
                radius: 3
                border.width: 1
                border.color: Network.wifiEnabled ? Theme.borderInactive : Theme.borderLight
            }
            
            contentItem: Text {
                text: wifiToggleButton.text
                color: Theme.textPrimary
                font.pixelSize: 10
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            
            onClicked: Network.toggleWifi()
            
            ToolTip.visible: wifiToggleButton.hovered
            ToolTip.text: Network.wifiEnabled ? "Disable WiFi" : "Enable WiFi"
        }
    }
    
    // Current connection status
    Rectangle {
        width: parent.width
        height: statusColumn.implicitHeight + 16
        color: Theme.cardBackground
        radius: 4
        border.width: 1
        border.color: Theme.borderDefault
        
        Column {
            id: statusColumn
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: 8
            spacing: 4
            
            // Primary connection
            Row {
                width: parent.width
                visible: Network.connected
                spacing: 8
                
                Rectangle {
                    width: 6
                    height: 6
                    radius: 3
                    color: getNetworkColor()
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 2
                    
                    Text {
                        text: Network.connectionName
                        color: Theme.textPrimary
                        font.pixelSize: 12
                        font.weight: Font.Medium
                    }
                    
                    Text {
                        text: Network.connectionType.toUpperCase() + " - Connected"
                        color: Theme.textMuted
                        font.pixelSize: 10
                    }
                }
                
                Item { 
                    width: parent.width - disconnectButton.width - 22
                }
                
                Button {
                    id: disconnectButton
                    text: "Disconnect"
                    height: 22
                    anchors.verticalCenter: parent.verticalCenter
                    
                    background: Rectangle {
                        color: disconnectButton.hovered ? Theme.statusConnectedDark : Theme.statusConnected
                        radius: 3
                    }
                    
                    contentItem: Text {
                        text: disconnectButton.text
                        color: Theme.textPrimary
                        font.pixelSize: 9
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    
                    onClicked: Network.disconnectNetwork()
                }
            }
            
            // VPN status
            Row {
                width: parent.width
                visible: Network.vpnConnected
                spacing: 8
                
                Rectangle {
                    width: 6
                    height: 6
                    radius: 3
                    color: Theme.textSubtle
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 2
                    
                    Text {
                        text: Network.vpnName
                        color: Theme.textPrimary
                        font.pixelSize: 12
                        font.weight: Font.Medium
                    }
                    
                    Text {
                        text: "VPN - Connected"
                        color: Theme.textMuted
                        font.pixelSize: 10
                    }
                }
            }
            
            // No connection state
            Row {
                width: parent.width
                visible: !Network.connected
                spacing: 8
                
                Rectangle {
                    width: 6
                    height: 6
                    radius: 3
                    color: Theme.textDisabled
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                Text {
                    text: "Not connected to any network"
                    color: Theme.textSecondary
                    font.pixelSize: 11
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
    
    // Error message
    Rectangle {
        width: parent.width
        height: errorText.implicitHeight + 8
        color: Theme.cardBackground
        radius: 3
        border.width: 1
        border.color: Theme.borderInactive
        visible: Network.lastError !== ""
        
        Text {
            id: errorText
            anchors.centerIn: parent
            text: Network.lastError
            color: Theme.textSecondary
            font.pixelSize: 10
            wrapMode: Text.WordWrap
            width: parent.width - 8
        }
    }
    
    // Available networks section
    Column {
        width: parent.width
        spacing: 6
        visible: Network.wifiEnabled
        
        Text {
            text: "Available Networks"
            color: Theme.textPrimary
            font.pixelSize: 13
            font.weight: Font.Medium
        }
        
        Rectangle {
            width: parent.width
            height: {
                if (!Network.wifiEnabled || Network.availableNetworks.length === 0) {
                    return 60  // Small height when empty
                } else {
                    // Fit content up to maximum of 250px
                    return Math.min(250, Math.max(100, networksColumn.implicitHeight + 16))
                }
            }
            color: Theme.transparent
            border.width: 1
            border.color: Theme.borderDefault
            radius: 4
            clip: true
            
            Behavior on height {
                NumberAnimation {
                    duration: 200
                    easing.type: Easing.OutQuart
                }
            }
            
            // Empty state placeholder
            Text {
                anchors.centerIn: parent
                text: {
                    if (!Network.wifiEnabled) {
                        return "WiFi is disabled"
                    } else if (Network.scanning) {
                        return "Scanning for networks..."
                    } else if (Network.availableNetworks.length === 0) {
                        return "No networks found\nTry refreshing"
                    } else {
                        return ""
                    }
                }
                color: Theme.textMuted
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
                visible: Network.availableNetworks.length === 0 || !Network.wifiEnabled
            }
            
            Flickable {
                id: networksFlickable
                anchors.fill: parent
                anchors.margins: 4
                contentHeight: networksColumn.implicitHeight
                boundsBehavior: Flickable.StopAtBounds
                visible: Network.wifiEnabled && Network.availableNetworks.length > 0
                
                // scrollbar
                ScrollBar.vertical.policy: ScrollBar.AsNeeded
                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                
                Column {
                    id: networksColumn
                    width: networksFlickable.width
                    spacing: 4
                    
                    Repeater {
                        model: Network.availableNetworks
                        
                        Rectangle {
                            required property var modelData
                            
                            width: networksColumn.width
                            height: networkItemColumn.implicitHeight + 8
                            color: networkMouseArea.containsMouse ? Theme.cardBackgroundHover : Theme.cardBackground
                            radius: 3
                            border.width: 1
                            border.color: modelData.inUse ? Theme.borderInactive : Theme.borderDefault
                            
                            Column {
                                id: networkItemColumn
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.margins: 6
                                spacing: 4
                                
                                // Network info row (clickable)
                                Rectangle {
                                    width: parent.width
                                    height: networkInfoRow.implicitHeight
                                    color: Theme.transparent
                                    
                                    Row {
                                        id: networkInfoRow
                                        width: parent.width
                                        spacing: 6
                                        
                                        Rectangle {
                                            width: 4
                                            height: 4
                                            radius: 2
                                            color: modelData.inUse ? Theme.textSubtle : Theme.textDisabled
                                            anchors.verticalCenter: parent.verticalCenter
                                        }
                                        
                                        Column {
                                            anchors.verticalCenter: parent.verticalCenter
                                            spacing: 1
                                            
                                            Text {
                                                text: modelData.ssid
                                                color: Theme.textPrimary
                                                font.pixelSize: 11
                                                font.weight: modelData.inUse ? Font.Medium : Font.Normal
                                            }
                                            
                                            Row {
                                                spacing: 4
                                                
                                                Text {
                                                    text: {
                                                        var statusText = modelData.secured ? "Secured" : "Open"
                                                        
                                                        // Check if network is saved
                                                        for (var i = 0; i < Network.savedConnections.length; i++) {
                                                            if (Network.savedConnections[i].name === modelData.ssid) {
                                                                statusText += " - Saved"
                                                                break
                                                            }
                                                        }
                                                        return statusText
                                                    }
                                                    color: Theme.textMuted
                                                    font.pixelSize: 9
                                                }
                                                
                                                Text {
                                                    text: modelData.signal + "%"
                                                    color: Theme.textMuted
                                                    font.pixelSize: 9
                                                }
                                                
                                                Text {
                                                    text: "- Connected"
                                                    color: Theme.textMuted
                                                    font.pixelSize: 9
                                                    visible: modelData.inUse
                                                }
                                            }
                                        }
                                    }
                                    
                                    MouseArea {
                                        id: networkMouseArea
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        
                                        onClicked: {
                                            if (modelData.inUse) return
                                            
                                            // Connect to network - system will handle password prompts
                                            Network.connectToNetwork(modelData.ssid, "")
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                
                // Scroll indicator
                Rectangle {
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: 4
                    color: Theme.borderDefault
                    radius: 2
                    visible: networksFlickable.contentHeight > networksFlickable.height
                    
                    Rectangle {
                        width: parent.width
                        height: Math.max(20, (networksFlickable.height / networksFlickable.contentHeight) * parent.height)
                        y: (networksFlickable.contentY / networksFlickable.contentHeight) * parent.height
                        color: Theme.textMuted
                        radius: 2
                    }
                }
            }
        }
    }
    
    // Helper functions
    function getNetworkColor() {
        if (Network.connected) {
            return "#888888"
        }
        if (Network.wifiEnabled || Network.ethernetConnected) {
            return "#666666"
        }
        return "#666666"
    }
}