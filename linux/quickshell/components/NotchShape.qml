import QtQuick
import "../core"

// One bounded raster path, with no stroke, gradient or separate shape seams.
Canvas {
    id: root
    property color fill: Theme.glass
    property real corner: 6
    readonly property real fillet: Math.min(4, height / 2, width / 4)
    implicitWidth: 180
    implicitHeight: Style.control
    clip: true
    onFillChanged: requestPaint()
    onCornerChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()
    onPaint: {
        const ctx = getContext("2d")
        ctx.clearRect(0, 0, width, height)
        const f = fillet
        const r = Math.min(corner, height - f, (width - 2*f)/2)
        // Concave shoulder: tangent horizontal at the bezel, vertical at body.
        ctx.beginPath()
        ctx.moveTo(0, 0)
        ctx.bezierCurveTo(f*0.552285, 0, f, f*0.447715, f, f)
        ctx.lineTo(f, height-r)
        ctx.quadraticCurveTo(f, height, f+r, height)
        ctx.lineTo(width-f-r, height)
        ctx.quadraticCurveTo(width-f, height, width-f, height-r)
        ctx.lineTo(width-f, f)
        ctx.bezierCurveTo(width-f, f*0.447715, width-f*0.552285, 0, width, 0)
        ctx.closePath()
        ctx.fillStyle = root.fill
        ctx.fill()
    }
}
