import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../core"
import "../island"
import "../components" as UI
Scope {
    id: root
    required property var output
    readonly property int capsuleGap: 3
    readonly property int barMargin: 2
    readonly property int notchPad: barMargin
    readonly property real laneY: barMargin / 2
    readonly property real islandWidth: island.implicitWidth
    readonly property real islandLeft: (output.width - islandWidth) / 2
    readonly property real islandRight: (output.width + islandWidth) / 2
    Reserve { screen: root.output }
    PanelWindow {
        screen: root.output
        anchors { top: true; left: true }
        margins.top: root.laneY
        margins.left: Math.max(0, Math.floor(root.islandLeft - implicitWidth - root.capsuleGap))
        implicitWidth: workspaces.implicitWidth + 12
        implicitHeight: Style.tokens.panelHeight
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"
        WlrLayershell.namespace: "personal-surface"
        UI.BarCapsule {
            anchors.fill: parent
            Workspaces { id: workspaces; anchors.centerIn: parent; screenName: root.output.name }
        }
    }
    PanelWindow {
        screen: root.output
        visible: Hyprland.focusedMonitor?.name === root.output.name || Quickshell.screens.length === 1
        anchors.top: true
        implicitWidth: island.implicitWidth
        implicitHeight: Style.tokens.panelHeight + root.notchPad
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"
        WlrLayershell.namespace: "personal-surface"
        Island { id: island; anchors.fill: parent; notchPad: root.notchPad }
    }
    PanelWindow {
        screen: root.output
        anchors { top: true; right: true }
        margins.top: root.laneY
        margins.right: Math.max(0, Math.floor(root.output.width - root.islandRight - implicitWidth - root.capsuleGap))
        implicitWidth: status.implicitWidth + 12
        implicitHeight: Style.tokens.panelHeight
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"
        WlrLayershell.namespace: "personal-surface"
        UI.BarCapsule {
            anchors.fill: parent
            Row {
                id: status
                anchors.centerIn: parent
                spacing: 6
                Tray {}
                Volume {}
            }
        }
    }
}
