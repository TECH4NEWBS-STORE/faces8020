import QtQuick 2.6
// A 1980s digital watch: panel, unlit segments, blue lettering.
Item {
    id: root
    property Item face
    Rectangle { anchors.fill: parent; color: "#181c20" }
    Rectangle { x: 3; y: 3; width: 122; height: 154; radius: 8; color: "transparent"; border.color: root.face ? root.face.accent : "blue"; border.width: 1 }
    SmallText { face: root.face; x: 8; width: 112; y: 8; size: root.face ? Math.min(12, root.face.small) : 12; text: "CALLBACK 8020"; color: "#d0d4d8" }
    Rectangle {
        id: panel
        x: 9; y: 26; width: 110; height: 92; radius: 4
        color: root.face ? root.face.bg : "grey"
        border.color: Qt.darker(color, 1.6)
        Item {
            x: 7; y: 7; width: 96; height: 11
            Bars { face: root.face }
            Battery { face: root.face; anchors.right: parent.right }
        }
        FitText {
            id: ghost
            anchors.centerIn: parent; anchors.verticalCenterOffset: 2
            text: "88:88"; maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 70 : root.face.t.size === "m" ? 84 : 98; maxHeight: 38
            step: root.face ? root.face.clockDef.step : 1
            family: root.face ? root.face.clockFont : ""
            color: root.face ? root.face.fg : "black"
            opacity: root.face && root.face.t.font === "lcd" ? 0.09 : 0
        }
        Text {
            anchors.right: ghost.right; anchors.verticalCenter: ghost.verticalCenter
            text: root.face ? root.face.hh + ":" + root.face.mm : ""
            font: ghost.font; color: root.face ? root.face.fg : "black"
            renderType: Text.NativeRendering
        }
        SmallText {
            face: root.face; x: 7; width: 96; anchors.bottom: parent.bottom; anchors.bottomMargin: 4
            text: !root.face ? "" : (root.face.ampm ? root.face.ampm + " " : "") + root.face.dateText.toUpperCase()
        }
    }
    Column {
        spacing: root.face && root.face.textDef.step === 8 ? 4 : 0
        x: 9; width: 110; y: 122
        SmallText { face: root.face; text: root.face ? root.face.media : ""; color: "#d0d4d8" }
        SmallText { face: root.face; text: root.face ? root.face.notifText || (root.face.media ? "" : "WATER RESIST") : ""
                    color: root.face ? root.face.accent : "blue" }
    }
}
