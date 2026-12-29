import QtQuick 2.6
// It's thinking.
Item {
    id: root
    property Item face
    property real turn: 0
    Timer { interval: 80; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.turn = (root.turn + 3) % 360 }
    StatusRow { face: root.face }
    Item {
        x: 64; y: 54; rotation: root.turn
        Repeater {
            model: 90
            Rectangle {
                readonly property real a: index * 0.17
                readonly property real r: 3 + index * 0.31
                readonly property real s: 3.5 + index * 0.035
                x: Math.cos(a) * r - s / 2; y: Math.sin(a) * r - s / 2; width: s; height: s; radius: s / 2; antialiasing: true
                color: root.face ? root.face.accent : "orange"
            }
        }
    }
    Clock { face: root.face; cy: 105; maxW: 108; maxH: 32 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(131 - height / 2); color: root.face ? root.face.accent : "orange"; text: root.face ? root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(148 - height / 2); text: root.face ? root.face.notifText : "" }
}
