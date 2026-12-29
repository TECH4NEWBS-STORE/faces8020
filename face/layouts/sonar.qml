import QtQuick 2.6
// A sonar screen that is also a clock: the near echo is the hour, the far one the minutes. Red echoes are waiting for you.
Item {
    id: root
    property Item face
    property int n: 20
    readonly property real sweep: n * 6 % 360
    readonly property color c: face ? face.accent : "lime"
    readonly property real minutes: face ? face.now.getMinutes() : 0
    readonly property real hours: face ? face.hour % 12 + minutes / 60 : 0
    // how brightly an echo still glows after the beam has passed
    function glow(a) { return 0.35 + 0.65 * Math.pow(1 - ((sweep - a + 720) % 360) / 360, 2) }
    Timer { interval: 80; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % 60000 }
    Item {
        x: 64; y: 62
        Rectangle { x: -56; y: -56; width: 112; height: 112; radius: 56; color: root.c; opacity: 0.12; antialiasing: true }
        Repeater { model: [56, 38, 20]; Rectangle { x: -modelData; y: -modelData; width: 2 * modelData; height: width; radius: modelData; color: "transparent"; border.width: 1; border.color: root.c; opacity: 0.5; antialiasing: true } }
        Repeater { model: 12; Item { rotation: index * 30; Rectangle { x: -1; y: -56; width: 2; height: index % 3 ? 4 : 8; color: root.c } } }
        Rectangle { x: -56; width: 112; height: 1; color: root.c; opacity: 0.25 }
        Rectangle { y: -56; width: 1; height: 112; color: root.c; opacity: 0.25 }
        Repeater { model: 14; Item { rotation: root.sweep - index * 3; Rectangle { x: -1; y: -55; width: 3; height: 55; color: root.c; opacity: index ? 0.32 * (1 - index / 14) : 0.9; antialiasing: true } } }
        Item { rotation: root.hours * 30; Rectangle { x: -5; y: -34; width: 10; height: 10; radius: 5; color: root.face ? root.face.fg : "white"; opacity: root.glow(root.hours * 30); antialiasing: true } }
        Item { rotation: root.minutes * 6; Rectangle { x: -3; y: -51; width: 7; height: 7; radius: 3.5; color: root.face ? root.face.fg : "white"; opacity: root.glow(root.minutes * 6); antialiasing: true } }
        Repeater {
            model: root.face ? Math.min(8, root.face.missed + root.face.others) : 0
            Item { readonly property real a: (index * 137 + 48) % 360; rotation: a
                   Rectangle { x: -2; y: -14 - (index * 11) % 30; width: 4; height: 4; radius: 2; color: "#ff3030"; opacity: root.glow(parent.a) } }
        }
    }
    Bars { face: root.face; x: 4; y: 4; color: root.c }
    Battery { face: root.face; anchors.right: parent.right; anchors.rightMargin: 4; y: 4; color: root.c; visible: kind !== "none" && kind !== "both" }
    Clock { face: root.face; cy: 131; maxH: 21 }
    InfoText { face: root.face; cy: 150 }
}
