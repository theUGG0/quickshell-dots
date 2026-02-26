pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
    id: root

    Process {
        id: shutdownProcess
        command: ["systemctl", "poweroff"]
    }

    Process {
        id: rebootProcess
        command: ["systemctl", "reboot"]
    }
    
    Process {
        id: suspendProcess
        command: ["systemctl", "suspend"]
    }
    
    Process {
        id: logoutProcess
        command: ["logout"]
    }
    
    Process {
        id: lockProcess
        command: ["loginctl", "lock-session"]
    }

    function shutdown() {
        shutdownProcess.running = true
    }

    function reboot() {
        rebootProcess.running = true
    }
    
    function suspend() {
        suspendProcess.running = true
    }
    
    function logout() {
        logoutProcess.running = true
    }
    
    function lock() {
        lockProcess.running = true
    }
}