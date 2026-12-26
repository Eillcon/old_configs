import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../core"
import "../island"
Scope {
    id: root
    required property var output
    Reserve { screen: root.output }
    PanelWindow {
        screen: root.output
        anchors { top: true; left: true }
        margins.left: 4
        implicitWidth: workspaces.implicitWidth + 12
        implicitHeight: Style.tokens.panelHeight
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"
        WlrLayershell.namespace: "personal-surface"
        Rectangle {
            anchors.fill: parent
            radius: height / 2
            color: Theme.glass
            Workspaces { id: workspaces; anchors.centerIn: parent; screenName: root.output.name }
        }
    }
    PanelWindow {
        screen: root.output
        visible: Hyprland.focusedMonitor?.name === root.output.name || Quickshell.screens.length === 1
        anchors.top: true
        implicitWidth: island.implicitWidth
        implicitHeight: Style.tokens.panelHeight
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"
        WlrLayershell.namespace: "personal-surface"
        Island { id: island; anchors.fill: parent }
    }
    PanelWindow {
        screen: root.output
        anchors { top: true; right: true }
        margins.right: 4
        implicitWidth: status.implicitWidth + 12
        implicitHeight: Style.tokens.panelHeight
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"
        WlrLayershell.namespace: "personal-surface"
        Rectangle {
            anchors.fill: parent
            radius: height / 2
            color: Theme.glass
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
