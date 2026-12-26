import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import "../core"
Row {
    spacing: 3
    Repeater {
        model: SystemTray.items.values.filter(item => item.status !== Status.Passive)
        Item {
            id: entry
            required property var modelData
            width: Style.tokens.panelHeight
            height: width
            IconImage { anchors.centerIn: parent; width: 14; height: 14; source: entry.modelData.icon }
            QsMenuAnchor { id: menu; menu: entry.modelData.menu; anchor.item: entry; anchor.edges: Edges.Bottom; anchor.gravity: Edges.Bottom }
            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                onClicked: event => {
                    if (event.button === Qt.RightButton || entry.modelData.onlyMenu) { if (entry.modelData.hasMenu) menu.open() }
                    else if (event.button === Qt.MiddleButton) entry.modelData.secondaryActivate()
                    else entry.modelData.activate()
                }
                onWheel: event => entry.modelData.scroll(event.angleDelta.y / 120, false)
            }
        }
    }
}
