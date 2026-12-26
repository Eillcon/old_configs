import QtQuick
import "../core"
Rectangle {
    id: root
    property string activity: ""
    implicitWidth: content.implicitWidth + 12
    implicitHeight: Style.tokens.panelHeight
    color: Theme.glass
    bottomLeftRadius: 8
    bottomRightRadius: 8
    Row {
        id: content
        anchors.centerIn: parent
        spacing: 6
        Clock {}
        Text { visible: root.activity !== ""; text: root.activity; color: Theme.ink; font.family: Style.family; font.pixelSize: 11 }
    }
    Behavior on implicitWidth { NumberAnimation { duration: Motion.duration } }
}
