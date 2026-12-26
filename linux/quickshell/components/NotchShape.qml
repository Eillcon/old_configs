import QtQuick
import QtQuick.Shapes
import "../core"
// Uses the Impasto quarter-arc fillet geometry; a single path avoids
// double-compositing translucent fill at the joins.
Shape {
    id: root
    property color fill: Theme.glass
    property real corner: 6
    readonly property real fillet: Math.min(8, height / 2, width / 4)
    readonly property real lower: Math.min(corner, height - fillet)
    implicitWidth: 180
    implicitHeight: Style.control
    preferredRendererType: Shape.CurveRenderer
    ShapePath {
        strokeWidth: -1
        strokeColor: "transparent"
        fillColor: root.fill
        startX: 0; startY: 0
        PathArc { x: root.fillet; y: root.fillet; radiusX: root.fillet; radiusY: root.fillet }
        PathLine { x: root.fillet; y: root.height - root.lower }
        PathArc { x: root.fillet + root.lower; y: root.height; radiusX: root.lower; radiusY: root.lower; direction: PathArc.Counterclockwise }
        PathLine { x: root.width - root.fillet - root.lower; y: root.height }
        PathArc { x: root.width - root.fillet; y: root.height - root.lower; radiusX: root.lower; radiusY: root.lower; direction: PathArc.Counterclockwise }
        PathLine { x: root.width - root.fillet; y: root.fillet }
        PathArc { x: root.width; y: 0; radiusX: root.fillet; radiusY: root.fillet }
        PathLine { x: 0; y: 0 }
    }
}
