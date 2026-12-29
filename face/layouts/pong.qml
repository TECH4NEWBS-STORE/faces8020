import QtQuick 2.6
// Hours against minutes. Nobody ever wins.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property color c: face ? face.fg : "white"
    function fold(v, m) { v = v % (2 * m); return v < m ? v : 2 * m - v }
    readonly property real bx: 12 + fold(n * 3 + 40, 101)
    readonly property real by: 62 + fold(n * 2 + 17, 66)
    Timer { interval: 50; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % 1000000 }
    Repeater { model: 15; Rectangle { x: 63; y: 22 + index * 8; width: 2; height: 4; color: root.c; opacity: 0.6 } }
    Rectangle { y: 20; width: 128; height: 2; color: root.c }
    Rectangle { y: 138; width: 128; height: 2; color: root.c }
    StatusRow { face: root.face; y: 5; color: root.c }
    Repeater {
        model: 2
        FitText {
            readonly property real k: !root.face ? 1 : root.face.t.size === "s" ? 0.6 : root.face.t.size === "m" ? 0.8 : 1
            x: 32 + index * 64 - width / 2; y: 43 - height / 2
            text: !root.face ? "" : index ? root.face.mm : root.face.hh
            measure: "88"; maxWidth: 52 * k; maxHeight: 34 * k; step: root.face ? root.face.clockDef.step : 1
            color: root.c; family: root.face ? root.face.clockFont : ""
        }
    }
    Rectangle { x: 6; y: Math.max(62, Math.min(118, root.by - 7)); width: 4; height: 18; color: root.face ? root.face.accent : "white" }
    Rectangle { x: 118; y: Math.max(62, Math.min(118, root.by - 9)); width: 4; height: 18; color: root.face ? root.face.accent : "white" }
    Rectangle { x: root.bx; y: root.by; width: 4; height: 4; color: root.c }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(150 - height / 2); color: root.c
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
