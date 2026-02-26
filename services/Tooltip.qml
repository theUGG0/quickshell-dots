import Quickshell
import QtQuick

Window {
  id: root

  property bool isVisible: false
  property Component contentComponent: null
  property Item target: null
  property int delay: 300
  property bool positionAbove: false
  property bool positionLeft: false
  property bool positionRight: false
  property bool targetHovering: false

  flags: Qt.ToolTip | Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
  color: "#00000000"
  visible: false

  onIsVisibleChanged: {
    if (isVisible) {
      if (delay > 0) {
        timerShow.running = true
      } else {
        _showNow()
      }
    } else {
      _hideNow()
    }
  }

  function show() {
    isVisible = true
  }
  function hide() {
    isVisible = false
    timerShow.running = false
  }

  function _showNow() {
    width = Math.max(120, contentLoader.implicitWidth + 16)
    height = Math.max(32, contentLoader.implicitHeight + 12)

    if (!target) {
      return
    }

    if (positionLeft) {
      var posL = target.mapToGlobal(0, 0)
      x = posL.x - width - 12
      y = posL.y - height / 2 + target.height / 2
    } else if (positionRight) {
      var posR = target.mapToGlobal(target.width, 0)
      x = posR.x + 12
      y = posR.y - height / 2 + target.height / 2
    } else if (positionAbove) {
      var posA = target.mapToGlobal(0, 0)
      x = posA.x - width / 2 + target.width / 2
      y = posA.y - height - 12
    } else {
      var posB = target.mapToGlobal(0, target.height)
      x = posB.x - width / 2 + target.width / 2
      y = posB.y + 4
    }

    tooltipRect.scaleValue = 0.96
    tooltipRect.opacityValue = 0.0
    visible = true
    showTimer.start()
    requestAutoHideDebounced()
  }

  function _hideNow() {
    tooltipRect.scaleValue = 0.96
    tooltipRect.opacityValue = 0.0
    hideTimer.start()
  }

  Connections {
    target: root.target
    function onXChanged() { if (root.visible) root._showNow() }
    function onYChanged() { if (root.visible) root._showNow() }
    function onWidthChanged() { if (root.visible) root._showNow() }
    function onHeightChanged() { if (root.visible) root._showNow() }
  }
  Connections {
    target: root
    function onContentComponentChanged() { if (root.visible) root._showNow() }
  }

  Timer {
    id: timerShow
    interval: root.delay
    running: false
    repeat: false
    onTriggered: {
      root._showNow()
      timerShow.running = false
    }
  }

  Timer {
    id: hideTimer
    interval: 160
    repeat: false
    onTriggered: root.visible = false
  }

  // Debounced auto-hide when neither the target nor the tooltip is hovered
  Timer {
    id: autoHideTimer
    interval: 180
    repeat: false
    onTriggered: {
      if (!root.targetHovering && !selfHover.containsMouse) {
        root.hide()
      }
    }
  }

  Timer {
    id: showTimer
    interval: 16
    repeat: false
    onTriggered: {
      tooltipRect.scaleValue = 1.0
      tooltipRect.opacityValue = 1.0
    }
  }

  Rectangle {
    id: tooltipRect
    anchors.fill: parent
    radius: 6
    color: "#30343a"
    border.color: "#4a4f57"
    border.width: 1
    z: 1

    property real scaleValue: 1.0
    property real opacityValue: 1.0

    scale: scaleValue
    opacity: opacityValue

    Behavior on scale { NumberAnimation { duration: 160; easing.type: Easing.OutQuad } }
    Behavior on opacity { NumberAnimation { duration: 160; easing.type: Easing.OutQuad } }

    Loader {
      id: contentLoader
      anchors.centerIn: parent
      sourceComponent: root.contentComponent
    }

    MouseArea {
      id: selfHover
      anchors.fill: parent
      hoverEnabled: true
      acceptedButtons: Qt.NoButton
      onContainsMouseChanged: {
        if (!containsMouse) {
          root.requestAutoHideDebounced()
        } else {
          autoHideTimer.stop()
        }
      }
    }
  }

  onTargetHoveringChanged: {
    if (!root.targetHovering) {
      requestAutoHideDebounced()
    } else {
      autoHideTimer.stop()
    }
  }

  function requestAutoHideDebounced() {
    if (!root.targetHovering && !selfHover.containsMouse) {
      autoHideTimer.restart()
    }
  }

  onVisibleChanged: {
    if (root.visible) {
      requestAutoHideDebounced()
    } else {
      autoHideTimer.stop()
    }
  }
}


