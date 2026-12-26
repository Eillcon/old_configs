import QtQuick
import Quickshell
import Quickshell.Wayland
import "../core"
PanelWindow {
    anchors { top: true; left: true; right: true }
    implicitHeight: 1
    exclusiveZone: Style.tokens.panelHeight
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Background
    mask: Region {}
}
