// ╭──────────────────────────────────────────────────────────────────────────╮
// │                                                                          │
// │   N O T C H   F I L L E T                                                │
// │   the concave corner where the notch meets the screen edge               │
// │                                                                          │
// │   github.com/andreumassanet/impasto                                      │
// │                                                                          │
// ╰──────────────────────────────────────────────────────────────────────────╯

import QtQuick
import QtQuick.Shapes
import "../core"

// Bounded quarter-circle fill; no stroke or zero-length gradient.
Item {
    id: root
    property color color: Theme.glass
    property bool mirrored: false
    property real sheenReach: 0
    implicitWidth: 12
    implicitHeight: 12
    clip: true
    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.GeometryRenderer
        ShapePath {
            strokeWidth: -1
            strokeColor: "transparent"
            fillColor: root.color
            startX: root.mirrored ? 0 : root.width
            startY: 0
            PathLine { x: root.mirrored ? root.width : 0; y: 0 }
            PathLine { x: root.mirrored ? root.width : 0; y: root.height }
            PathCubic {
                control1X: root.mirrored ? root.width : 0
                control1Y: root.height * 0.447715
                control2X: root.width * (root.mirrored ? 0.552285 : 0.447715)
                control2Y: 0
                x: root.mirrored ? 0 : root.width
                y: 0
            }
        }
    }
}
