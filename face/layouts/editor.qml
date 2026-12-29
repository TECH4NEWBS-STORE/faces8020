import QtQuick 2.6
// A modal text editor, already open on the only file that matters. You know how to leave.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property color dim: "#808890"
    readonly property var lines: !face ? [] : [["# " + (face.dateText + " " + face.ampm).trim(), "#8090a0"],
        ["calls = " + face.missed, face.missed ? "#ff6060" : ""], ["news  = " + face.others, face.others ? "#80e080" : ""],
        [face.media ? "play \"" + face.media + "\"" : "", "#f0c060"]].filter(function (l, i) { return i === 0 ? l[0] !== "# " : i < 3 ? face.t.notif : l[0] !== "" })
    readonly property int typed: face && face.sample ? 1000 : n
    Connections { target: root.face; ignoreUnknownSignals: true; onLitChanged: if (root.face.lit) root.n = 0 }
    Timer { interval: 90; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n++ }
    SmallText { face: root.face; x: 2; width: 12; y: Math.round(24 - height / 2); color: root.dim; text: "1" }
    Clock { face: root.face; cx: 70; cy: 24; maxW: 104; maxH: 32; color: root.face ? root.face.accent : "yellow" }
    Repeater {
        model: 5
        Item {
            y: 45 + index * 17; width: 128; height: 17
            readonly property var l: index < root.lines.length ? root.lines[index] : null
            readonly property int start: index * 12
            SmallText { face: root.face; x: 2; width: 12; anchors.verticalCenter: parent.verticalCenter; color: parent.l ? root.dim : "#5080ff"; text: parent.l ? "" + (index + 2) : "~" }
            SmallText { id: words; face: root.face; x: 18; width: 108; anchors.verticalCenter: parent.verticalCenter; align: Text.AlignLeft
                        color: parent.l && parent.l[1] ? parent.l[1] : root.face ? root.face.fg : "white"; text: parent.l ? parent.l[0].substring(0, Math.max(0, root.typed - parent.start)) : "" }
        }
    }
    Rectangle { x: 18; y: 48 + root.lines.length * 17; width: 7; height: 12; color: root.face ? root.face.fg : "white"; visible: root.lines.length < 5 && root.n % 10 < 6 }
    Rectangle { y: 128; width: 128; height: 16; color: root.face ? root.face.fg : "white" }
    SmallText { face: root.face; x: 3; width: 70; y: Math.round(136 - height / 2); align: Text.AlignLeft; color: root.face ? root.face.bg : "black"; text: "time.txt" }
    SmallText { face: root.face; x: 73; width: 52; y: Math.round(136 - height / 2); align: Text.AlignRight; color: root.face ? root.face.bg : "black"
                text: root.face && root.face.t.batt !== "none" && root.face.battery >= 0 ? root.face.battery + "%" + (root.face.charging ? "+" : "") : "" }
    SmallText { face: root.face; x: 3; width: 100; y: Math.round(152 - height / 2); align: Text.AlignLeft; text: root.typed < 50 ? "-- INSERT --" : ":wq" }
    Bars { face: root.face; x: 107; y: 147 }
}
