import QtQuick 2.6
// A BSD console, with a pufferfish keeping watch.
Item {
    id: root
    property Item face
    readonly property color yellow: face ? face.accent : "yellow"
    Column {
        x: 7; y: 5; width: 114
        SmallText { face: root.face; align: Text.AlignLeft; text: "OpenBSD/callback" }
        SmallText { face: root.face; align: Text.AlignLeft; color: root.face ? root.face.dim : "grey"
                    text: !root.face ? "" : [root.face.t.batt !== "none" ? "bat0 " + (root.face.battery < 0 ? "--" : root.face.battery + "%") + (root.face.charging ? "+" : "") : "",
                                             root.face.t.signal ? "sig " + (root.face.bars < 0 ? "-" : root.face.bars) : ""].join(" ").trim() }
        FitText {
            text: root.face ? root.face.hh + ":" + root.face.mm : ""
            measure: "88:88"
            maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 60 : root.face.t.size === "m" ? 88 : 114
            maxHeight: 38; step: root.face ? root.face.clockDef.step : 1
            color: root.yellow
            family: root.face ? root.face.clockFont : ""
            height: Math.min(implicitHeight, 44); verticalAlignment: Text.AlignVCenter
        }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? (root.face.ampm + " " + root.face.dateText).trim() : "" }
        SmallText { face: root.face; align: Text.AlignLeft; text: root.face ? root.face.media : ""; color: root.yellow }
    }
    Row {
        x: 7; anchors.bottom: parent.bottom; anchors.bottomMargin: 6; spacing: 2
        SmallText { face: root.face; align: Text.AlignLeft; width: 74
                    text: root.face && root.face.notifText ? root.face.notifText : "login: " + (blink.on ? "_" : "") }
    }
    Timer { id: blink; property bool on: true; interval: 500; repeat: true; running: !!root.face && root.face.lit; onTriggered: on = !on }

    Item {      // the fish, drawn from circles and spikes
        x: 101; y: 135
        Repeater {
            model: 14
            Item { rotation: index * 360 / 14
                   Rectangle { x: -3; y: -20; width: 6; height: 6; rotation: 45; antialiasing: true; color: Qt.darker(root.yellow, 1.25) } }
        }
        Rectangle { x: 14; y: -6; width: 9; height: 9; rotation: 45; antialiasing: true; color: Qt.darker(root.yellow, 1.25) }
        Rectangle { x: -16; y: -16; width: 32; height: 32; radius: 16; antialiasing: true; color: root.yellow }
        Rectangle { x: -11; y: 3; width: 20; height: 11; radius: 5.5; antialiasing: true; color: Qt.lighter(root.yellow, 1.6) }
        Rectangle { x: 5; y: -2; width: 8; height: 5; radius: 2.5; rotation: 25; antialiasing: true; color: Qt.darker(root.yellow, 1.25) }
        Repeater {
            model: [-12, -2]
            Rectangle { x: modelData; y: -11; width: 9; height: 9; radius: 4.5; antialiasing: true; color: "white"
                        Rectangle { x: 2; y: 3; width: 4; height: 4; radius: 2; antialiasing: true; color: "black" } }
        }
        Rectangle { x: -7; y: 1; width: 6; height: 4; radius: 2; antialiasing: true; color: "#803010" }
    }
}
