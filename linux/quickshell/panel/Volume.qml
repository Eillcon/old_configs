import QtQuick
import Quickshell.Services.Pipewire
import "../core"
Text {
    readonly property var sink: Pipewire.defaultAudioSink
    PwObjectTracker { objects: sink ? [sink] : [] }
    text: sink?.ready ? (sink.audio.muted ? "󰝟" : "󰕾 " + Math.round(sink.audio.volume * 100) + "%") : "󰝟"
    font.family: Style.tokens.fontMono
    font.pixelSize: 11
    color: Theme.ink
    verticalAlignment: Text.AlignVCenter
    height: Style.tokens.panelHeight
    MouseArea {
        anchors.fill: parent
        onClicked: if (parent.sink?.ready) parent.sink.audio.muted = !parent.sink.audio.muted
        onWheel: event => { if (parent.sink?.ready) parent.sink.audio.volume = Math.max(0, Math.min(1, parent.sink.audio.volume + (event.angleDelta.y > 0 ? 0.05 : -0.05))) }
    }
}
