import QtQuick 2.6
// Four glass tubes on a wooden base. The glow is the same digit drawn a few more times.
Item {
    id: root
    property Item face
    readonly property string digits: face ? (face.hh.length < 2 ? " " : "") + face.hh + face.mm : "    "
    readonly property color glow: face ? face.fg : "orange"
    readonly property int px: {
        var big = !face ? 30 : face.t.size === "s" ? 26 : face.t.size === "m" ? 30 : 34
        return face && face.clockDef.step > 1 ? Math.floor(big / face.clockDef.step) * face.clockDef.step : big
    }
    StatusRow { face: root.face; color: root.face ? root.face.accent : "orange" }
    Repeater {
        model: 4
        Item {
            id: tube
            readonly property string d: root.digits.charAt(index)
            x: [4, 32, 68, 96][index]; y: 30; width: 28; height: 66
            Rectangle {         // glass
                anchors.fill: parent; radius: 13; antialiasing: true
                border.width: 1; border.color: Qt.rgba(1, 1, 1, 0.28)
                gradient: Gradient {
                    GradientStop { position: 0; color: Qt.rgba(1, 1, 1, 0.16) }
                    GradientStop { position: 0.35; color: Qt.rgba(root.glow.r, root.glow.g, root.glow.b, 0.10) }
                    GradientStop { position: 0.6; color: Qt.rgba(root.glow.r, root.glow.g, root.glow.b, 0.24) }
                    GradientStop { position: 1; color: Qt.rgba(root.glow.r, root.glow.g, root.glow.b, 0.06) }
                }
            }
            Repeater { model: 5; Rectangle { x: 4 + index * 5; y: 12; width: 1; height: 46; color: "white"; opacity: 0.07 } }
            Repeater { model: 8; Rectangle { x: 3; y: 13 + index * 6; width: 22; height: 1; color: "white"; opacity: 0.07 } }
            Text {              // the unlit digit behind
                anchors.centerIn: parent; text: "8"; color: "white"; opacity: 0.07
                font.family: root.face ? root.face.clockFont : ""; font.pixelSize: root.px; renderType: Text.NativeRendering
            }
            Repeater {          // glow, then the wire itself
                model: [[-2, 0, 0.18], [2, 0, 0.18], [0, -2, 0.18], [0, 2, 0.18], [-1, -1, 0.3], [1, 1, 0.3], [-1, 1, 0.3], [1, -1, 0.3], [0, 0, 1]]
                Text {
                    anchors.centerIn: parent; anchors.horizontalCenterOffset: modelData[0]; anchors.verticalCenterOffset: modelData[1]
                    text: tube.d; opacity: modelData[2]
                    color: index === 8 && root.face ? Qt.lighter(root.face.accent, 1.35) : root.glow
                    font.family: root.face ? root.face.clockFont : ""; font.pixelSize: root.px; renderType: Text.NativeRendering
                }
            }
            Rectangle { x: 6; y: 5; width: 3; height: 14; radius: 1.5; color: "white"; opacity: 0.25; antialiasing: true }
            Rectangle { x: 2; y: 60; width: 24; height: 8; radius: 2; color: "#181410"; border.color: "#584838"; border.width: 1 }
        }
    }
    Repeater { model: 2; Rectangle { x: 62; y: 54 + index * 14; width: 4; height: 4; radius: 2; color: root.glow; antialiasing: true } }
    Rectangle {
        y: 98; width: 128; height: 13
        gradient: Gradient { GradientStop { position: 0; color: "#a06030" } GradientStop { position: 0.2; color: "#704020" } GradientStop { position: 1; color: "#402008" } }
    }
    SmallText { face: root.face; x: 6; width: 116; y: 114; color: root.face ? root.face.accent : "orange"
                text: !root.face ? "" : root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
    SmallText { face: root.face; x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 6
                text: root.face ? root.face.notifText : ""; color: root.glow }
}
