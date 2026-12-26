import QtQuick
import "../core"
// Impasto's capsule ground and transparent rim, with shared palette opacity.
Rectangle {
    radius: height / 2
    color: Theme.glass
    border.color: "transparent"
    border.width: 1
}
