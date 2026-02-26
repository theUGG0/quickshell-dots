// Simple theme object with direct color properties
pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property color transparent: "#00000000"
    readonly property color white: "#ffffff"
    readonly property color black: "#000000"
    
    // Background colors
    readonly property color panelBackground: "#00000000"        // Transparent panel background
    readonly property color menuBackground: "#1e1e1e"           // Dark menu background
    readonly property color menuPanelBackground: "#1a1a1a"     // Menu panel background
    readonly property color cardBackground: "#2a2a2a"          // Default card/button background
    readonly property color cardBackgroundHover: "#333333"     // Hovered card/button background
    
    // Border colors
    readonly property color borderDefault: "#444444"           // Default border
    readonly property color borderLight: "#555555"             // Lighter border
    readonly property color borderDark: "#333333"              // Darker border
    readonly property color borderInactive: "#666666"          // Inactive/disabled border
    
    // Text colors
    readonly property color textPrimary: "#ffffff"             // Primary text (white)
    readonly property color textSecondary: "#cccccc"           // Secondary text (light gray)
    readonly property color textMuted: "#999999"               // Muted text (medium gray)
    readonly property color textSubtle: "#888888"              // Subtle text (darker gray)
    readonly property color textDisabled: "#666666"            // Disabled text
    
    // Status indicator colors
    readonly property color statusConnected: "#4f7637"         // Green for connected/success states
    readonly property color statusConnectedDark: "#233d13"     // Darker green variant
    readonly property color statusWarning: "#d7b000"           // Yellow for warning states
    readonly property color statusError: "#cc0000"             // Red for error states (not used yet)
    readonly property color statusInactive: "#666666"          // Gray for inactive states
    
    // Workspace colors
    readonly property color workspaceFocused: "#2a2a2a"        // Focused workspace background
    readonly property color workspaceUnfocused: "#888888"      // Unfocused workspace background
    readonly property color workspaceEmpty: "#00000000"          // Empty workspace background
    readonly property color workspaceFocusedBorder: "#888888"  // Focused workspace border
    readonly property color workspaceActiveBorder: "#2a2a2a"   // Workspace with windows border
    readonly property color workspaceEmptyBorder: "#444444"    // Empty workspace border
    
    // Network status colors
    readonly property color networkConnected: statusConnected
    readonly property color networkConnectedDark: statusConnectedDark
    readonly property color networkWarning: statusWarning
    readonly property color networkDisconnected: statusInactive
    
    // Button colors
    readonly property color buttonBackground: cardBackground
    readonly property color buttonBackgroundHover: cardBackgroundHover
    readonly property color buttonBorder: borderDefault
    readonly property color buttonBorderHover: borderLight
    readonly property color buttonText: textPrimary
    
    // Card colors
    readonly property color cardBorder: borderDefault
    readonly property color cardBorderActive: statusConnected
    readonly property color cardBorderInactive: borderInactive
    
    // Menu colors
    readonly property color menuSeparator: borderDark
    readonly property color menuTitleText: textPrimary
    readonly property color menuSubtitleText: textMuted
}