import QtQuick 2.6
Item {
    id: root
    property Item face
    Rectangle { anchors.fill: parent; color: root.face ? root.face.bg : "black" }
    Rectangle {
        width: 128; height: 28; color: root.face ? root.face.accent : "green"
        SmallText {
            face: root.face; anchors.verticalCenter: parent.verticalCenter; text: "Incoming call"
            color: !root.face ? "white" : 0.3 * root.face.accent.r + 0.59 * root.face.accent.g + 0.11 * root.face.accent.b > 0.5 ? "black" : "white"
        }
    }
    // The 8-pixel fonts are too small or too wide for names; those faces borrow the terminal font
    readonly property bool tiny: !!face && face.textDef.step === 8
    FontLoader { id: terminal; source: "../fonts/VT323.ttf" }
    // Largest size at which the longest word of the name still fits on a line
    readonly property int longest: Math.max.apply(null, name.text.split(" ").map(function (w) { return w.length }))
    readonly property int namePx: {
        var step = !face ? 1 : tiny ? 16 : face.textDef.step
        var sizes = step === 16 ? [32, 16] : [22, 18, 14]
        var wide = step === 16 ? 0.42 : 0.68
        for (var i = 0; i < sizes.length - 1; i++) if (longest * sizes[i] * wide <= 116) return sizes[i]
        return sizes[sizes.length - 1]
    }
    Column {
        x: 6; y: 40; width: 116; spacing: 8
        Text {
            id: name
            width: parent.width
            text: !root.face ? "" : root.face.callerName || (root.face.callerNumber ? "Unknown" : "Private number")
            color: root.face ? root.face.fg : "white"
            font.family: !root.face ? "" : root.tiny ? terminal.name : root.face.textFont
            font.pixelSize: root.namePx
            wrapMode: Text.Wrap; maximumLineCount: 3; elide: Text.ElideRight
            horizontalAlignment: Text.AlignHCenter
            renderType: Text.NativeRendering
        }
        SmallText { face: root.face; text: root.face ? root.face.callerNumber : "" }
    }
}
