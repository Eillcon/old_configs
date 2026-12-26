import QtQuick
import Quickshell
import Quickshell.Wayland
import "../core"
PanelWindow {
    anchors { top: true; left: true; right: true }
    implicitHeight: 1
    exclusiveZone: Style.tokens.panelHeight + 2
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Background
    mask: Region {}
}
