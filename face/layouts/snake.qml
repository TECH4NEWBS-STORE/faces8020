import QtQuick 2.6
// The game every phone had. The snake is as long as the battery is full.
Item {
    id: root
    property Item face
    property int n: 40
    readonly property color c: face ? face.fg : "black"
    readonly property int w: 20
    readonly property int h: 20
    readonly property int loop: 2 * (w + h) - 4
    readonly property int len: face && face.battery >= 0 ? Math.max(3, Math.round(face.battery * 0.6)) : 10
    function cell(i) {
        i = ((i % loop) + loop) % loop
        if (i < w) return [i, 0]
        i -= w; if (i < h - 1) return [w - 1, i + 1]
        i -= h - 1; if (i < w - 1) return [w - 2 - i, h - 1]
        return [0, h - 2 - (i - (w - 1))]
    }
    Timer { interval: 160; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % (root.loop * 1000) }
    StatusRow { face: root.face; y: 5; color: root.c }
    Item {
        x: 2; y: 21
        Rectangle { x: -1; y: -1; width: 126; height: 126; color: "transparent"; border.color: root.c; border.width: 1 }
        Repeater {
            model: root.len
            Rectangle {
                readonly property var p: root.cell(root.n - index)
                x: 2 + p[0] * 6; y: 2 + p[1] * 6; width: 5; height: 5; color: root.c
                Rectangle { visible: index === 0; x: 2; y: 1; width: 1; height: 1; color: root.face ? root.face.bg : "green" }
            }
        }
        Item {      // supper, always a few steps ahead
            readonly property var p: root.cell(root.n + 8 - root.n % 8)
            x: 2 + p[0] * 6; y: 2 + p[1] * 6; visible: root.len < root.loop - 9
            Rectangle { x: 2; width: 1; height: 5; color: root.c } Rectangle { y: 2; width: 5; height: 1; color: root.c }
        }
    }
    SmallText { face: root.face; x: 12; width: 104; y: Math.round(45 - height / 2); color: root.c; text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    Clock { face: root.face; cy: 76; maxW: 102; maxH: 40 }
    Column {
        x: 12; y: 102; width: 104; spacing: root.face && root.face.textDef.step === 8 ? 5 : 0
        SmallText { face: root.face; color: root.c; text: root.face ? root.face.media : "" }
        SmallText { face: root.face; color: root.c; text: root.face ? root.face.notifText : "" }
    }
}
