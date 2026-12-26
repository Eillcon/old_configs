// ╭──────────────────────────────────────────────────────────────────────────╮
// │                                                                          │
// │   C L O C K   M O D U L E                                                │
// │   clock · the island's resting face                                      │
// │                                                                          │
// │   github.com/andreumassanet/impasto                                      │
// │                                                                          │
// ╰──────────────────────────────────────────────────────────────────────────╯

import QtQuick
import Quickshell
import "../core"
Item {
    implicitWidth: row.implicitWidth
    implicitHeight: Style.tokens.panelHeight
    SystemClock { id: clock; precision: SystemClock.Minutes }
    Row {
        id: row
        anchors.centerIn: parent
        spacing: 8
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: Qt.formatDateTime(clock.date, "HH:mm")
            font.family: Style.family
            font.pixelSize: 13
            font.weight: Font.DemiBold
            color: Theme.ink
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: Qt.formatDateTime(clock.date, "ddd d MMM")
            font.family: Style.family
            font.pixelSize: 11
            color: Theme.muted
        }
    }
}
