import Quickshell
import Quickshell.Hyprland
import QtQuick
import ".."
Repeater {
    id: workspaceBlock

    readonly property var workspaces: Hyprland.workspaces.values

    model: {
        if (workspaces && workspaces.length > 0) {
            // Find the maximum workspace ID to ensure we show all workspaces from 1 to max
            let maxId = 1;
            for (let i = 0; i < workspaces.length; i++) {
                if (workspaces[i].id > maxId) {
                    maxId = workspaces[i].id;
                }
            }
            return maxId;
        }
        return 1;
    }

        Column {
            spacing: 0

            readonly property var currentWorkspace: {
                // modelData is 0-based, workspace IDs are 1-based
                const workspaceId = modelData + 1;
                for (let i = 0; i < workspaceBlock.workspaces.length; i++) {
                    if (workspaceBlock.workspaces[i].id === workspaceId) {
                        return workspaceBlock.workspaces[i];
                    }
                }
                return null;
            }

            Rectangle {
                width: 20
                height: 12
                radius: 6
                color: getWorkspaceColor()
                border.width: 1
                border.color: {
                    if (currentWorkspace && currentWorkspace.focused) return Theme.workspaceFocusedBorder
                    if (currentWorkspace && currentWorkspace.toplevels && currentWorkspace.toplevels.values && currentWorkspace.toplevels.values.length > 0) return Theme.workspaceActiveBorder
                    return Theme.workspaceEmptyBorder
                }

                function getWorkspaceColor() {
                    if (!currentWorkspace) return Theme.workspaceEmpty
                    if (currentWorkspace.urgent) return Theme.statusWarning
                    if (currentWorkspace.focused) return Theme.workspaceFocused
                    if (currentWorkspace.toplevels && currentWorkspace.toplevels.values && currentWorkspace.toplevels.values.length > 0) return Theme.workspaceUnfocused
                    return Theme.workspaceEmpty
                }
            }

/*             Row {
                visible: false
                spacing: 2
                
                Repeater {
                    id: windownamerepeater
                    model: hyprlandWorkspaces[modelData].toplevels.values

                    Text {
                        text: {
                            if (modelData && modelData.title) {
                                var lastWord = modelData.title.split(" ").pop();
                                return lastWord ? lastWord[0] : "";
                            }
                            return ""
                        }
                        font.pixelSize: 8
                    }
                }
            } */
    }
}