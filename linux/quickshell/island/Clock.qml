import QtQuick
import Quickshell
import "../core"
Text {
    SystemClock { id: clock; precision: SystemClock.Minutes }
    text: Qt.formatDateTime(clock.date, "ddd d MMM  ·  HH:mm")
    font.family: Style.family
    font.pixelSize: 12
    color: Theme.ink
    verticalAlignment: Text.AlignVCenter
}
