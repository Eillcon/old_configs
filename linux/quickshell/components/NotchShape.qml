import QtQuick
import "../core"

// Attached island using the original Impasto separate concave fillets.
Item {
    id: root
    property color fill: Theme.glass
    property real corner: 6
    readonly property real fillet: Math.min(8, height / 2, width / 4)
    implicitWidth: 180
    implicitHeight: Style.control

    Rectangle {
        x: root.fillet
        width: Math.max(0, root.width - 2 * root.fillet)
        height: root.height
        color: root.fill
        topLeftRadius: 0
        topRightRadius: 0
        bottomLeftRadius: root.corner
        bottomRightRadius: root.corner
    }
    NotchFillet {
        anchors.left: parent.left
        anchors.top: parent.top
        width: root.fillet
        height: root.fillet
        mirrored: true
        color: root.fill
    }
    NotchFillet {
        anchors.right: parent.right
        anchors.top: parent.top
        width: root.fillet
        height: root.fillet
        color: root.fill
    }
}
