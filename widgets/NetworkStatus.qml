import Quickshell
import QtQuick
import QtQuick.Controls
import "../services"
import ".."
Column {
    id: root
    width: parent.width
    spacing: 8
    
    signal networkClicked()
    
    Text {
        text: "Network"
        color: Theme.textPrimary
        font.pixelSize: 13
        font.weight: Font.Medium
    }
    
    // Network status cards in a uniform row
    Row {
        width: parent.width
        spacing: 6
        visible: Network.connected
        
        // Combined network and WiFi card
        Rectangle {
            width: (parent.width - 6) * 0.73
            height: 48
            color: Theme.cardBackground
            radius: 6
            border.width: 1
            border.color: Network.connected ? Theme.statusConnected : Theme.borderDefault
            
            Row {
                anchors.fill: parent
                anchors.margins: 2
                spacing: 0
                
                // Primary connection section
                Rectangle {
                    width: parent.width * 0.75
                    height: parent.height
                    color: networkMouseArea.containsMouse ? Theme.cardBackgroundHover : Theme.cardBackground
                    radius: 6
                    
                    Row {
                        id: primaryRow
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.margins: 8
                        spacing: 8
                        
                        Rectangle {
                            width: 8
                            height: 8
                            radius: 4
                            color: Network.connected ? Theme.statusConnected : Theme.statusInactive
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.width - 40
                            spacing: 2
                            
                            Text {
                                text: Network.connectionName
                                color: Theme.textPrimary
                                font.pixelSize: 12
                                font.weight: Font.Medium
                                elide: Text.ElideRight
                                width: parent.width
                            }
                            
                            Text {
                                text: Network.connectionType.toUpperCase()
                                color: Theme.textMuted
                                font.pixelSize: 10
                            }
                        }
                        
                        Item { width: 8 }
                        
                        Text {
                            text: "›"
                            color: Theme.textDisabled
                            font.pixelSize: 14
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                    
                    MouseArea {
                        id: networkMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: root.networkClicked()
                    }
                }
                
                // Separator line
                Rectangle {
                    width: 1
                    height: parent.height - 12
                    color: Theme.borderLight
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                // WiFi toggle section
                Rectangle {
                    width: parent.width * 0.26 -3 
                    height: parent.height
                    color: wifiMouseArea.containsMouse ? Theme.cardBackgroundHover : Theme.cardBackground
                    radius: 6
                    
                    Row {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.margins: 6
                        spacing: 6
                        
                        Rectangle {
                            width: 6
                            height: 6
                            radius: 3
                            color: Network.wifiEnabled ? Theme.statusConnected : Theme.statusInactive
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 1
                            
                            Text {
                                text: "WiFi"
                                color: Theme.textPrimary
                                font.pixelSize: 11
                                font.weight: Font.Medium
                            }
                            
                            Text {
                                text: Network.wifiEnabled ? "On" : "Off"
                                color: Theme.textMuted
                                font.pixelSize: 9
                            }
                        }
                    }
                    
                    MouseArea {
                        id: wifiMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: Network.toggleWifi()
                    }
                }
            }
        }
        
        // VPN status card
        Rectangle {
            width: (parent.width - 6) * 0.27
            height: 48
            color: vpnMouseArea.containsMouse ? Theme.cardBackgroundHover : Theme.cardBackground
            radius: 6
            border.width: 1
            border.color: Network.vpnConnected ? Theme.statusConnected : Theme.borderDefault
            visible: true
            
            Row {
                id: vpnRow
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.margins: 6
                spacing: 6
                
                Rectangle {
                    width: 6
                    height: 6
                    radius: 3
                    color: Network.vpnConnected ? Theme.statusConnected : Theme.statusInactive
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width - 18
                    spacing: 1
                    
                    Text {
                        text: Network.vpnConnected ? Network.vpnName : "Unprotected"
                        color: Theme.textPrimary
                        font.pixelSize: 11
                        font.weight: Font.Medium
                        elide: Text.ElideRight
                        width: parent.width
                    }
                    
                    Text {
                        text: "VPN"
                        color: Theme.textMuted
                        font.pixelSize: 9
                    }
                }
            }
            MouseArea {
                    id: vpnMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: Network.toggleVpn()
            }
        }
    }
    
    // No connection state with uniform cards
    Row {
        width: parent.width
        spacing: 6
        visible: !Network.connected
        
        // Combined no connection and WiFi card
        Rectangle {
            width: parent.width
            height: 48
            color: Theme.cardBackground
            radius: 6
            border.width: 1
            border.color: Theme.borderInactive
            
            Row {
                anchors.margins: 1
                anchors.fill: parent
                spacing: 0
                
                // No connection section
                Rectangle {
                    width: parent.width * 0.74
                    height: parent.height
                    color: networkMouseArea2.containsMouse ? Theme.cardBackgroundHover : Theme.cardBackground
                    radius: 6
                    
                    Row {
                        id: noConnectionRow
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.margins: 8
                        spacing: 8
                        
                        Rectangle {
                            width: 8
                            height: 8
                            radius: 4
                            color: Theme.statusInactive
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 2
                            
                            Text {
                                text: "Not connected"
                                color: Theme.textSecondary
                                font.pixelSize: 12
                                font.weight: Font.Medium
                            }
                            
                            Text {
                                text: "OFFLINE"
                                color: Theme.textMuted
                                font.pixelSize: 10
                            }
                        }
                        
                        Item { width: 8 }
                        
                        Text {
                            text: "›"
                            color: Theme.textDisabled
                            font.pixelSize: 14
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                    
                    MouseArea {
                        id: networkMouseArea2
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: root.networkClicked()
                    }
                }
                
                // Separator line
                Rectangle {
                    width: 1
                    height: parent.height - 12
                    color: Theme.borderLight
                    anchors.verticalCenter: parent.verticalCenter
                }
                
                // WiFi toggle section
                Rectangle {
                    width: parent.width * 0.26 - 1
                    height: parent.height
                    color: wifiMouseArea2.containsMouse ? Theme.cardBackgroundHover : Theme.cardBackground
                    radius: 6
                    
                    Row {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.margins: 6
                        spacing: 6
                        
                        Rectangle {
                            width: 6
                            height: 6
                            radius: 3
                            color: Network.wifiEnabled ? Theme.statusConnected : Theme.statusInactive
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        
                        Column {
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 1
                            
                            Text {
                                text: "WiFi"
                                color: Theme.textPrimary
                                font.pixelSize: 11
                                font.weight: Font.Medium
                            }
                            
                            Text {
                                text: Network.wifiEnabled ? "On" : "Off"
                                color: Theme.textMuted
                                font.pixelSize: 9
                            }
                        }
                    }
                    
                    MouseArea {
                        id: wifiMouseArea2
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: Network.toggleWifi()
                    }
                }
            }
        }
    }
    
    // Helper functions - now using Theme colors
    // Note: getNetworkColor() is now replaced by Theme.getNetworkStatusColor()
}

