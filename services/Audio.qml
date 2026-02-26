pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
 
    property bool muted: false
    property int volume: 50

    Timer {
        id: updateVolumeTimer
        running: true
        repeat: true
        interval: 1000
        onTriggered: {
            getVolumeProcess.running = true
            getMutedProcess.running = true
        }
    }

    Process {
        id: getVolumeProcess
        command: ["pactl", "get-sink-volume", "@DEFAULT_SINK@"]
        stdout: StdioCollector {
            onStreamFinished: {
                var output = this.text.trim()
                var match = output.match(/(\d+)%/)
                if (match) {
                    root.volume = parseInt(match[1])
                }
            }
        }
    }

    Process {
        id: getMutedProcess
        command: ["pactl", "get-sink-mute", "@DEFAULT_SINK@"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.muted = this.text.trim() === "Mute: yes"
            }
        }
    }

    Process {
        id: increaseVolumeProcess
        command: ["pactl", "set-sink-volume", "@DEFAULT_SINK@", "+5%"]
        stdout: StdioCollector {
            onStreamFinished: {
                getVolumeProcess.running = true
            }
        }
    }

    Process {
        id: decreaseVolumeProcess
        command: ["pactl", "set-sink-volume", "@DEFAULT_SINK@", "-5%"]
        stdout: StdioCollector {
            onStreamFinished: {
                getVolumeProcess.running = true
            }
        }
    }
        
    Process {
        id: muteProcess
        command: ["pactl", "set-sink-mute", "@DEFAULT_SINK@", "toggle"]
        stdout: StdioCollector {
            onStreamFinished: {
                getMutedProcess.running = true
            }
        }
    }

    Component.onCompleted: {
        updateVolumeTimer.start()
    }

    function increaseVolume() {
        increaseVolumeProcess.running = true
    }

    function decreaseVolume() {
        decreaseVolumeProcess.running = true
    }

    function mute() {
        muteProcess.running = true
    }
}