import Quickshell
import QtQuick
import QtQuick.Controls
import "../services"
import "../blocks"
import ".."
PanelWindow {
    id: menu
    visible: true
    property var activeScreen: null

    screen: activeScreen || (Quickshell.screens.length > 0 ? Quickshell.screens[0] : null)
    color: "transparent"

    // Cover the entire screen
    implicitHeight: Screen.desktopAvailableHeight
    implicitWidth: Screen.desktopAvailableWidth
    
    property bool showNetworkManager: false

    // Full screen mouse area to detect clicks outside the menu
    MouseArea {
        anchors.fill: parent
        onClicked: {
            menu.visible = false
        }
    }

    // The actual menu content positioned in the top-right
    Rectangle {
        id: menuContainer
        width: 400
        height: Math.min(600, menuContent.implicitHeight + 40)
        
        anchors {
            top: parent.top
            right: parent.right
            topMargin: 20
            rightMargin: 10
        }
        
        color: Theme.menuPanelBackground
        border.color: Theme.menuSeparator
        border.width: 1
        radius: 12
        
        // Prevent clicks on the menu from closing it
        MouseArea {
            anchors.fill: parent
            onClicked: {
                // Do nothing - this prevents the click from reaching the parent MouseArea
            }
        }

        FocusScope {
            anchors.fill: parent
            focus: true
        
        ScrollView {
            id: menuScrollView
            anchors.fill: parent
            anchors.margins: 16
            
            Column {
                id: menuContent
                width: menuScrollView ? menuScrollView.width : 400
                spacing: 16
            
            // Static Header section (always visible)
            Column {
                width: parent.width
                spacing: 8
                
                // Date header - always visible
                Text {
                    text: Qt.formatDateTime(Time.clockDateTime, "ddd - dd/MM")
                    color: Theme.menuTitleText
                    font.pixelSize: 16
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                // Back button and title (only when in network manager)
                Row {
                    width: parent.width
                    visible: showNetworkManager
                    
                    Button {
                        id: backButton
                        text: "← Back"
                        height: 32
                        
                        background: Rectangle {
                            color: backButton.hovered ? Theme.cardBackgroundHover : Theme.transparent
                            radius: 6
                        }
                        
                        contentItem: Text {
                            text: backButton.text
                            color: Theme.textPrimary
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                        
                        onClicked: {
                            showNetworkManager = false
                        }
                    }
                    
                    Item { width: parent.width - backButton.width - menuTitle.width }
                    
                    Text {
                        id: menuTitle
                        text: "Network Manager"
                        color: Theme.menuTitleText
                        font.pixelSize: 16
                        font.bold: true
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
                
                Rectangle {
                    width: parent.width
                    height: 1
                    color: Theme.menuSeparator
                }
            }
            
            // Content area with sliding swoop animation
            Item {
                width: parent.width
                height: 120  // Fixed height to prevent menu growing/shrinking
                clip: true
                
                // Main menu content
                NetworkStatus {
                    id: networkStatus
                    width: parent.width
                    x: showNetworkManager ? -parent.width : 0
                    
                    Behavior on x {
                        NumberAnimation { 
                            duration: 300
                            easing.type: Easing.OutQuart
                        }
                    }
                    
                    onNetworkClicked: {
                        showNetworkManager = true
                        Network.refreshAvailableNetworks()
                        Network.refreshSavedConnections()
                    }
                }

                
                // Network management section
                NetworkManager {
                    id: networkManager
                    width: parent.width
                    x: showNetworkManager ? 0 : parent.width
                    
                    Behavior on x {
                        NumberAnimation { 
                            duration: 300
                            easing.type: Easing.OutQuart
                        }
                    }
                }
            }
            
            // Power buttons section
            Rectangle {
                width: parent.width
                height: 1
                color: Theme.menuSeparator
            }
            
            PowerButtonsBlock {
                id: powerButtons
                width: parent.width
            }
        }
        }
    }
}}