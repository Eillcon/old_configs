import QtQuick
import Quickshell.Hyprland
import "../core"
Row {
    id: root
    required property string screenName
    readonly property var monitor: Hyprland.monitors.values.find(m => m.name === screenName)
    spacing: 4
    Repeater {
        model: 10
        Item {
            required property int index
            readonly property int number: index + 1
            readonly property bool selected: root.monitor?.activeWorkspace?.id === number
            readonly property var workspace: Hyprland.workspaces.values.find(w => w.id === number)
            width: selected ? 18 : 8
            height: Style.tokens.panelHeight
            Behavior on width { NumberAnimation { duration: Motion.duration } }
            Rectangle {
                anchors.centerIn: parent
                width: parent.width - 2
                height: 5
                radius: 2.5
                color: parent.selected ? Theme.accent : parent.workspace?.toplevels?.values?.length > 0 ? Theme.ink : Theme.muted
            }
            MouseArea {
                anchors.fill: parent
                onClicked: Hyprland.dispatch("workspace " + parent.number)
            }
        }
    }
}
