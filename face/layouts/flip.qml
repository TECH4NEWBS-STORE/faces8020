import QtQuick 2.6
Item {
    id: root
    property Item face
    readonly property color card: face ? (face.lightBg ? Qt.darker(face.bg, 1.25) : Qt.lighter(Qt.tint(face.bg, "#20ffffff"), 1.2)) : "grey"
    StatusRow { face: root.face }
    Row {
        x: 6; y: 28; spacing: 4
        Repeater {
            model: 2
            Rectangle {
                width: 56; height: 72; radius: 5; color: root.card
                FitText {
                    anchors.centerIn: parent
                    text: !root.face ? "" : index === 0 ? root.face.hh : root.face.mm
                    measure: "88"; maxWidth: 50
                    maxHeight: !root.face ? 1 : root.face.t.size === "s" ? 30 : root.face.t.size === "m" ? 38 : 48
                    step: root.face ? root.face.clockDef.step : 1
                    color: root.face ? root.face.fg : "white"
                    family: root.face ? root.face.clockFont : ""
                }
                Rectangle { width: 56; height: 36; radius: 5; color: "#000000"; opacity: 0.12 }
                Rectangle { y: 35; width: 56; height: 2; color: root.face ? root.face.bg : "black" }
                Rectangle { x: -1; y: 32; width: 3; height: 8; color: root.face ? root.face.accent : "grey" }
                Rectangle { x: 54; y: 32; width: 3; height: 8; color: root.face ? root.face.accent : "grey" }
            }
        }
    }
    SmallText { face: root.face; x: 6; width: 116; y: 106; color: root.face ? root.face.accent : "white"
                text: !root.face ? "" : root.face.media || (root.face.dateText + (root.face.ampm ? "  " + root.face.ampm : "")).trim() }
    SmallText { face: root.face; width: 116; text: root.face ? root.face.notifText : ""; x: 6; anchors.bottom: parent.bottom; anchors.bottomMargin: 4 }
}
