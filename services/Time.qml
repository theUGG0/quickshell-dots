// Time.qml
pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: root

  property bool secondPrecision: false
  property string dateTimeFormat: "hh:mm:ss"
  readonly property var clockDateTime: clock.date

  readonly property string time: {
    Qt.formatDateTime(clock.date, dateTimeFormat)
  }

  Component.onCompleted: {
    if (secondPrecision) {
      dateTimeFormat = "hh:mm:ss"
    }
    else {
      dateTimeFormat = "hh:mm"
    }
  }

  onSecondPrecisionChanged: {
    if (secondPrecision) {
      dateTimeFormat = "hh:mm:ss"
    }
    else {
      dateTimeFormat = "hh:mm"
    }
  }

  SystemClock {
    id: clock
    precision: secondPrecision ? SystemClock.Seconds : SystemClock.Minutes
  }
}