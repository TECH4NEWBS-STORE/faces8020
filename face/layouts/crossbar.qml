import QtQuick 2.6
import "Sprites.js" as S
// Icons across, choices down, and a ribbon that never stops.
Item {
    id: root
    property Item face
    Rectangle {
        anchors.fill: parent; visible: !!root.face && root.face.t.pattern === "none"
        gradient: Gradient { GradientStop { position: 0; color: root.face ? Qt.darker(root.face.bg, 1.8) : "black" } GradientStop { position: 1; color: root.face ? Qt.lighter(root.face.bg, 1.7) : "blue" } }
    }
    Wave { face: root.face; y: 82; thick: 34; color: root.face ? root.face.accent : "white" }
    Wave { face: root.face; y: 92; thick: 14; amp: 13; speed: -1.3; color: root.face ? root.face.accent : "white" }
    StatusRow { face: root.face }
    Clock { face: root.face; cy: 38; maxH: 32 }
    Repeater {
        model: [S.user, S.gear, S.note, S.pad, S.mail]
        PixelArt {
            readonly property bool sel: index === 1
            px: sel ? 2 : 1; rows: modelData
            x: [14, 32, 66, 87, 108][index] - (sel ? 4 : 4); y: 74 - height / 2
            color: root.face ? root.face.fg : "white"; opacity: sel ? 1 : 0.55
        }
    }
    Column {
        x: 28; y: 90; width: 96; spacing: root.face && root.face.textDef.step === 8 ? 7 : 2
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? root.face.media : ""; opacity: 0.8 }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? root.face.notifText : ""; opacity: 0.8 }
    }
}
