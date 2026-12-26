import QtQuick
import "../core"
import "../components" as UI
Item {
    id: root
    property string activity: ""
    implicitWidth: content.implicitWidth + 24
    implicitHeight: Style.tokens.panelHeight
    UI.NotchShape { anchors.fill: parent; corner: 6 }
    Row {
        id: content
        anchors.centerIn: parent
        spacing: 6
        Clock {}
        Text { visible: root.activity !== ""; text: root.activity; color: Theme.ink; font.family: Style.family; font.pixelSize: 12 }
    }
    Behavior on implicitWidth { NumberAnimation { duration: Motion.duration } }
}
