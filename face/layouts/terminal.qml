import QtQuick 2.6
// A home computer waiting for you to type something.
Item {
    id: root
    property Item face
    readonly property bool plain: !!face && face.bg.r + face.bg.g + face.bg.b < 0.05
    readonly property int step: face ? Math.max(face.small, 9) : 9
    Rectangle { anchors.fill: parent; visible: !root.plain; color: root.face ? root.face.accent : "blue" }
    Rectangle { x: root.plain ? 0 : 6; y: x; width: 128 - 2 * x; height: 160 - 2 * y; color: root.face ? root.face.bg : "black"; visible: !root.plain }
    Column {
        x: 8; y: 11; width: 112
        spacing: root.step < 10 ? 5 : 0
        SmallText { face: root.face; align: Text.AlignLeft; text: "CALLBACK 8020" }
        SmallText { face: root.face; align: Text.AlignLeft
                    text: !root.face ? "" : [root.face.t.batt !== "none" ? "BAT " + (root.face.battery < 0 ? "--" : root.face.battery) + (root.face.charging ? "+" : "") : "",
                                             root.face.t.signal ? "SIG " + (root.face.bars < 0 ? "-" : root.face.bars) : ""].join(" ").trim() }
        Item { width: 1; height: 3 }
        FitText {
            text: root.face ? root.face.hh + ":" + root.face.mm : ""
            measure: "88:88"
            maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 60 : root.face.t.size === "m" ? 90 : 112
            maxHeight: 44; step: root.face ? root.face.clockDef.step : 1
            color: root.face ? root.face.fg : "white"
            family: root.face ? root.face.clockFont : ""
            height: font.pixelSize + 4
        }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? (root.face.ampm + " " + root.face.dateText.toUpperCase()).trim() : "" }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? root.face.media.toUpperCase() : "" }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? root.face.notifText.toUpperCase() : "" }
        SmallText { face: root.face; align: Text.AlignLeft; text: "READY."
                    visible: root.step < 10 || !root.face || !root.face.media || !root.face.notifText }
        Rectangle {
            id: cursor
            visible: root.step < 10 || !root.face || !(root.face.media || root.face.notifText)
            width: root.step < 10 ? 8 : 7; height: root.step < 10 ? 8 : 12
            color: root.face ? root.face.fg : "white"
            Timer { interval: 500; repeat: true; running: !!root.face && root.face.lit; onTriggered: cursor.opacity = cursor.opacity ? 0 : 1 }
        }
    }
}
