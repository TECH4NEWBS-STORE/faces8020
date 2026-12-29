import QtQuick 2.6
// The battery is a ring of 40 dashes around the time.
Item {
    id: root
    property Item face
    readonly property int on: face ? Math.round(Math.max(0, face.battery) * 40 / 100) : 0
    Item {
        x: 64; y: 64
        Repeater {
            model: 40
            Item {
                rotation: index * 9
                Rectangle {
                    x: -2; y: -58; width: 4; height: 9; radius: 1; antialiasing: true
                    color: !root.face ? "white" : root.face.battery <= 15 && !root.face.charging ? "#ff2020" : root.face.accent
                    opacity: index < root.on ? 1 : 0.18
                }
            }
        }
    }
    FitText {
        id: clock
        x: 64 - width / 2; y: 62 - height / 2
        text: root.face ? root.face.hh + ":" + root.face.mm : ""
        measure: "88:88"; maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 56 : root.face.t.size === "m" ? 70 : 84; maxHeight: 40
        step: root.face ? root.face.clockDef.step : 1
        color: root.face ? root.face.fg : "white"; family: root.face ? root.face.clockFont : ""
    }
    Bars { face: root.face; x: 55; y: 26; color: root.face ? root.face.dim : "grey" }
    SmallText { face: root.face; x: 24; width: 80; y: 82; color: root.face ? root.face.dim : "grey"
                text: !root.face ? "" : [root.face.ampm, root.face.t.batt === "none" || root.face.t.batt === "icon" ? "" : (root.face.charging ? "+" : "") + root.face.battery + "%"].join(" ").trim() }
    Column {
        x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 4
        spacing: root.face && root.face.textDef.step === 8 ? 3 : 0
        SmallText { face: root.face; text: root.face ? root.face.media || root.face.dateText : "" }
        SmallText { face: root.face; text: root.face ? root.face.notifText : ""; color: root.face ? root.face.accent : "white" }
    }
}
