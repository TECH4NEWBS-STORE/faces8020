import QtQuick 2.6
// The hour stands still. The minutes travel around it, straight up on the hour.
Item {
    id: root
    property Item face
    readonly property int r: !face ? 46 : face.t.size === "s" ? 36 : face.t.size === "m" ? 41 : 47
    readonly property real a: face ? face.now.getMinutes() * Math.PI / 30 : 0
    readonly property bool low: !!face && face.battery >= 0 && face.battery <= 15 && !face.charging
    StatusRow { face: root.face; color: root.face ? root.face.dim : "grey" }
    Item {
        x: 64; y: 78
        Rectangle { x: -root.r; y: x; width: 2 * root.r; height: width; radius: root.r; antialiasing: true; color: "transparent"
                    border.width: 1; border.color: root.low ? "#ff2020" : root.face ? root.face.dim : "grey"; opacity: root.low ? 1 : 0.6 }
        FitText {
            x: -width / 2; y: -height / 2
            text: root.face ? root.face.hh : ""
            measure: "88"; maxWidth: root.r; maxHeight: root.r * 0.8
            step: root.face ? root.face.clockDef.step : 1
            color: root.face ? root.face.fg : "white"; family: root.face ? root.face.clockFont : ""
        }
        Rectangle {
            x: Math.round(Math.sin(root.a) * root.r) - 12; y: Math.round(-Math.cos(root.a) * root.r) - 12
            width: 24; height: 24; radius: 12; antialiasing: true; color: root.face ? root.face.bg : "black"
            Text {
                anchors.centerIn: parent
                text: root.face ? root.face.mm : ""
                color: root.face ? root.face.accent : "white"
                font.family: root.face ? root.face.textFont : ""; font.pixelSize: root.face ? root.face.small + (root.face.textDef.step === 1 ? 2 : 0) : 14
                renderType: Text.NativeRendering
            }
        }
    }
    SmallText { face: root.face; x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 6; color: root.face ? root.face.dim : "grey"
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + (root.face.dateText ? "  " + root.face.ampm : "")).trim() }
}
