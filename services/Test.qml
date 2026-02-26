
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
        Component.onCompleted: console.log("Io imported OK")
    Process {
        id: proc
        command: ["/usr/bin/dunstify", "hello"]
        running: true
        
        onRunningChanged: console.log("running:", running)
        
        stdout: StdioCollector {
            onStreamFinished: console.log("output:", text)
        }
    }
}