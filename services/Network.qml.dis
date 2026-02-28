pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    // Network status properties
    property bool connected: false
    property string connectionName: ""
    property string connectionType: ""
    property bool wifiEnabled: false
    property bool ethernetConnected: false
    property bool vpnConnected: false
    property string vpnName: ""
    property int signalStrength: 0
    
    // Available networks
    property var availableNetworks: []
    property var savedConnections: []
    property bool scanning: false
    property string lastError: " "

    // Network management functions
    function refreshNetworkStatus() {
        console.log("Network: refreshNetworkStatus() called")
        statusProcess.running = true
    }
    
    function refreshAvailableNetworks() {
        scanning = true
        wifiScanProcess.running = true
    }
    
    function refreshSavedConnections() {
        savedConnectionsProcess.running = true
    }
    
    function refreshSignalStrength() {
        if (connected && connectionType === "wifi") {
            signalStrengthProcess.running = true
        }
    }
    
    function connectToNetwork(ssid, password) {
        if (password && password !== "") {
            connectWithPasswordProcess.ssid = ssid
            connectWithPasswordProcess.password = password
            connectWithPasswordProcess.running = true
        } else {
            connectOpenProcess.ssid = ssid
            connectOpenProcess.running = true
        }
    }
    
    function disconnectNetwork() {
        if (connectionName !== "") {
            disconnectProcess.connectionName = connectionName
            disconnectProcess.running = true
        }
    }
    
    function toggleWifi() {
        if (wifiEnabled) {
            wifiDisableProcess.running = true
        } else {
            wifiEnableProcess.running = true
        }
    }

    function toggleVpn() {
        if (vpnConnected) {
            vpnDisableProcess.running = true
        } else {
            vpnEnableProcess.running = true
        }
    }

    Component.onCompleted: {
        console.log("Network: Service started")
        console.log("Network: statusProcess is:", statusProcess)
        statusProcess.running = true
        // Check WiFi status first, then network status
        wifiStatusProcess.running = true
        refreshNetworkStatus()
        refreshVpnStatus()
    }

    // Get network status - based on noctalia-shell implementation
    Process {
        id: statusProcess
        //command: ["/usr/bin/nmcli", "-t", "-f", "NAME,TYPE,DEVICE,STATE", "connection", "show", "--active"]
        command: ["/usr/bin/echo", "hello"] 
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: Got output:", text)
                parseNetworkStatus(text)
            }
        }
        
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim() !== "") {
                    console.log("Network: Error:", text)
                }
            }
        }
        
        onRunningChanged: {
            console.log("Network: statusProcess running changed to:", running)

            if (running) {
                console.log("Network: Process started")
            } else {
                console.log("Network: Process finished")
            }
        }
    }


    // Get VPN status
    function refreshVpnStatus() {
        vpnStatusProcess.running = true
    }

    Process {
        id: vpnStatusProcess
        command: ["mullvad", "status"]

        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: VPN status output:", text)
                parseVpnStatus(text)
            }
        }

        stderr: StdioCollector {
            onStreamFinished: {
                console.log("Network: VPN status error:", text)
            }
        }
    }

    // Parse VPN status from mullvad status command
    function parseVpnStatus(output) {
        if (!output || output === "") {
            root.vpnConnected = false
            root.vpnName = ""
            return
        }
        
        var lines = output.trim().split('\n')
        var firstLine = lines[0].trim()
        
        if (firstLine === "Connected") {
            root.vpnConnected = true
            
            // Extract relay name from the second line
            if (lines.length > 1) {
                var relayLine = lines[1].trim()
                // Look for "Relay:" followed by server name
                if (relayLine.startsWith("Relay:")) {
                    var relayParts = relayLine.replace("Relay:", "").trim().split(" via ")
                    if (relayParts.length > 0) {
                        root.vpnName = relayParts[0].trim()
                    } else {
                        root.vpnName = "Mullvad"
                    }
                } else {
                    root.vpnName = "Mullvad"
                }
            } else {
                root.vpnName = "Mullvad"
            }
            console.log("Network: VPN connected to:", root.vpnName)
        } else {
            root.vpnConnected = false
            root.vpnName = ""
            console.log("Network: VPN disconnected")
        }
    }

    // Parsing function
    function parseNetworkStatus(output) {
        console.log("Network: Parsing output:", output)
        
        if (!output || output === "") {
            console.log("Network: No output to parse")
            root.connected = false
            root.connectionName = ""
            root.connectionType = ""
            root.ethernetConnected = false
            return
        }

        // Reset all connection states (except VPN which is handled separately)
        root.connected = false
        root.connectionName = ""
        root.connectionType = ""
        root.ethernetConnected = false
        // Don't reset VPN status here - it's handled by dedicated VPN status check
        
        // Split lines and process all active connections
        var lines = output.split('\n')
        console.log("Network: Found", lines.length, "lines")
        
        var primaryConnection = null
        
        for (var i = 0; i < lines.length; i++) {
            var line = lines[i].trim()
            if (!line || line === "") continue
            
            console.log("Network: Processing line:", line)
            var parts = line.split(':')
            
            if (parts.length >= 4) {
                var name = parts[0]
                var type = parts[1]
                var device = parts[2]
                var state = parts[3]
                
                console.log("Network: Parsed - name:", name, "type:", type, "state:", state)
                
                // Skip loopback connections
                if (type === "loopback") {
                    console.log("Network: Skipping loopback")
                    continue
                }
                
                if (state === "activated") {
                    if (type.includes("wireguard") || type.includes("vpn") || type.includes("openvpn")) {
                        // VPN connection - skip, handled by dedicated VPN status check
                        console.log("Network: Skipping VPN connection (handled separately):", name)
                    } else if (type.includes("802-11-wireless")) {
                        // WiFi connection - use as primary if no primary set
                        if (!primaryConnection) {
                            primaryConnection = {
                                name: name,
                                type: "wifi"
                            }
                        }
                    } else if (type.includes("802-3-ethernet")) {
                        // Ethernet connection - use as primary if no primary set
                        root.ethernetConnected = true
                        if (!primaryConnection) {
                            primaryConnection = {
                                name: name,
                                type: "ethernet"
                            }
                        }
                    }
                }
            }
        }
        
        // Set primary connection info
        if (primaryConnection) {
            root.connected = true
            root.connectionName = primaryConnection.name
            root.connectionType = primaryConnection.type
            console.log("Network: Primary connection - name:", primaryConnection.name, "type:", primaryConnection.type)
            
            // Get signal strength for WiFi connections
            if (primaryConnection.type === "wifi") {
                refreshSignalStrength()
            } else {
                root.signalStrength = 0
            }
        } else {
            root.signalStrength = 0
        }

    }

    // WiFi scan process
    Process {
        id: wifiScanProcess
        command: ["nmcli", "-t", "-f", "SSID,SIGNAL,SECURITY,IN-USE", "device", "wifi", "list"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: WiFi scan output:", text)
                parseAvailableNetworks(text)
                root.scanning = false
            }
        }
        
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim() !== "") {
                    console.log("Network: WiFi scan error:", text)
                    root.scanning = false
                }
            }
        }
    }
    
    // Saved connections process
    Process {
        id: savedConnectionsProcess
        command: ["nmcli", "-t", "-f", "NAME,TYPE", "connection", "show"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: Saved connections output:", text)
                parseSavedConnections(text)
            }
        }
    }
    
    // Connect to open network
    Process {
        id: connectOpenProcess
        property string ssid: ""
        command: ["nmcli", "device", "wifi", "connect", ssid]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: Connected to", connectOpenProcess.ssid)
                root.lastError = ""
                refreshNetworkStatus()
            }
        }
        
        stderr: StdioCollector {
            onStreamFinished: {
                console.log("Network: Connection error:", text)
                root.lastError = text
            }
        }
    }
    
    // Connect to secured network
    Process {
        id: connectWithPasswordProcess
        property string ssid: ""
        property string password: ""
        command: ["nmcli", "device", "wifi", "connect", ssid, "password", password]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: Connected to", connectWithPasswordProcess.ssid)
                root.lastError = ""
                refreshNetworkStatus()
            }
        }
        
        stderr: StdioCollector {
            onStreamFinished: {
                console.log("Network: Connection error:", text)
                root.lastError = text
            }
        }
    }
    
    // Disconnect process
    Process {
        id: disconnectProcess
        property string connectionName: ""
        command: ["nmcli", "connection", "down", connectionName]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: Disconnected from", disconnectProcess.connectionName)
                refreshNetworkStatus()
            }
        }
    }
    
    // WiFi enable/disable processes
    Process {
        id: wifiEnableProcess
        command: ["nmcli", "radio", "wifi", "on"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                root.wifiEnabled = true
                refreshNetworkStatus()
            }
        }
    }
    
    Process {
        id: wifiDisableProcess
        command: ["nmcli", "radio", "wifi", "off"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                root.wifiEnabled = false
                root.availableNetworks = []
                refreshNetworkStatus()
            }
        }
    }

    // VPN enable/disable processes
    Process {
        id: vpnEnableProcess
        command: ["mullvad", "connect"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: VPN connect output:", text)
                // Refresh status after a short delay to allow connection to establish
                refreshVpnStatus()
            }
        }
    }

    Process {
        id: vpnDisableProcess
        command: ["mullvad", "disconnect"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: VPN disconnect output:", text)
                // Refresh status immediately after disconnect
                refreshVpnStatus()
            }
        }
    }

    // Parsing functions
    function parseAvailableNetworks(output) {
        if (!output || output === "") {
            root.availableNetworks = []
            return
        }
        
        var lines = output.split('\n')
        var networks = []
        
        for (var i = 0; i < lines.length; i++) {
            var line = lines[i].trim()
            if (!line || line === "") continue
            
            var parts = line.split(':')
            if (parts.length >= 4 && parts[0] !== '') {
                networks.push({
                    ssid: parts[0],
                    
                    signal: parseInt(parts[1]) || 0,
                    security: parts[2],
                    inUse: parts[3] === '*',
                    secured: parts[2] !== ''
                })
            }
        }
        
        // Sort by signal strength and remove duplicates
        var uniqueNetworks = []
        var seenSSIDs = new Set()
        
        networks.sort(function(a, b) { return b.signal - a.signal }).forEach(function(network) {
            if (!seenSSIDs.has(network.ssid)) {
                seenSSIDs.add(network.ssid)
                uniqueNetworks.push(network)
            }
        })
        
        root.availableNetworks = uniqueNetworks
    }
    
    function parseSavedConnections(output) {
        if (!output || output === "") {
            root.savedConnections = []
            return
        }
        
        var lines = output.split('\n')
        var connections = []
        
        for (var i = 0; i < lines.length; i++) {
            var line = lines[i].trim()
            if (!line || line === "") continue
            
            var parts = line.split(':')
            if (parts.length >= 2) {
                connections.push({
                    name: parts[0],
                    type: parts[1]
                })
            }
        }
        
        root.savedConnections = connections
    }
    
    // WiFi status process
    Process {
        id: wifiStatusProcess
        command: ["nmcli", "-t", "-f", "WIFI,STATE", "general", "status"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                console.log("Network: WiFi status output:", text)
                parseWifiStatus(text)
            }
        }
        
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim() !== "") {
                    console.log("Network: WiFi status error:", text)
                }
            }
        }
    }
    
    // Parse WiFi status
    function parseWifiStatus(output) {
        if (!output || output === "") return
        
        var cleanOutput = output.replace(/^\s+|\s+$/g, '')
        var parts = cleanOutput.split(':')
        if (parts.length >= 2) {
            root.wifiEnabled = parts[0] === "enabled"
            console.log("Network: WiFi enabled:", root.wifiEnabled)
        }
    }
    
    // Signal strength process for current connection
    Process {
        id: signalStrengthProcess
        command: ["nmcli", "-t", "-f", "IN-USE,SSID,SIGNAL", "device", "wifi", "list"]
        
        stdout: StdioCollector {
            onStreamFinished: {
                parseCurrentSignalStrength(text)
            }
        }
        
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim() !== "") {
                    console.log("Network: Signal strength error:", text)
                }
            }
        }
    }
    
    // Parse current connection signal strength
    function parseCurrentSignalStrength(output) {
        if (!output || output === "" || !connected || connectionType !== "wifi") {
            root.signalStrength = 0
            return
        }
        
        var lines = output.split('\n')
        for (var i = 0; i < lines.length; i++) {
            var line = lines[i].trim()
            if (!line || line === "") continue
            
            var parts = line.split(':')
            if (parts.length >= 3 && parts[0] === '*') {
                // This is the active connection
                var signal = parseInt(parts[2]) || 0
                root.signalStrength = signal
                console.log("Network: Current signal strength:", signal)
                return
            }
        }
        
        // If no active connection found, set to 0
        root.signalStrength = 0
    }

    // Auto-refresh timer
    Timer {
        interval: 5000 // 1 second
        repeat: true
        running: true
        
        onTriggered: {
            refreshNetworkStatus()
            // Also refresh signal strength if connected to WiFi
            if (connected && connectionType === "wifi") {
                refreshSignalStrength()
            }
            refreshVpnStatus()
        }
    }
}