pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Controls
import "../blocks" as Blocks
import "../services" as Services
import ".."

Variants {
    id: root
    property var menu

    property var networkService: shellRoot.networkService

    model: Quickshell.screens;
    
    delegate: Scope {
        id: scope
        required property var modelData
        property bool notFocusMode: true // Hyprland.focusedWorkspace.toplevels.values.length > 0

        PanelWindow {
            screen: modelData

            anchors {
                top: true
                left: true
                right: true
            }
            implicitHeight: 28
            color: Theme.panelBackground

            Item {
                anchors.fill: parent
                anchors.verticalCenter: parent.verticalCenter
                
                anchors.topMargin: 8
                anchors.bottomMargin: 2


                Blocks.ClockBlock {
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 8
                }

                Row {
                    id: centeredWorkspaces
                    anchors.centerIn: parent
                    spacing: 6
                    visible: scope.notFocusMode

                    Blocks.WorkspaceBlock {}
                }

                Row {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.rightMargin: 8
                    spacing: 6

                    Blocks.BatteryBlock {
                        id: batteryBlock
                    }

                    
                    Blocks.NetworkIndicatorBlock {
                        id: networkIndicatorBlock
                        menu: root.menu
                        screen: modelData
                    }
                    /*
                    Blocks.AudioBlock {
                        id: audioBlock
                    }

                    Button {
                        id: menuButton
                        width: 24
                        height: 20

                        background: Rectangle {
                            color: menuButton.hovered ? Theme.buttonBackgroundHover : Theme.buttonBackground
                            radius: 3
                            border.width: 1
                            border.color: Theme.buttonBorder
                        }

                        contentItem: Text {
                            text: "󰍜"
                            color: Theme.buttonText
                            font.pixelSize: 12
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            rightPadding: 1.5
                        }
2
                        onClicked: {
                            if (!root.menu) return;
                            
                            if (root.menu.visible && root.menu.activeScreen !== modelData) {
                                root.menu.activeScreen = modelData;
                            } else {
                                root.menu.activeScreen = modelData;
                                root.menu.visible = !root.menu.visible;
                                root.menu.showNetworkManager = false;
                            }
                        }
                    }
                    */
                }
            }
        }
    }
}