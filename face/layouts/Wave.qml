import QtQuick 2.6
// A soft ribbon that drifts while the screen is lit.
Item {
    id: root
    objectName: "wave"
    property Item face
    property color color: "white"
    property real amp: 9
    property real speed: 1
    property int thick: 26
    property real t: 0
    width: 128
    Timer { interval: 100; repeat: true; running: root.visible && !!root.face && root.face.lit; onTriggered: root.t += 0.07 * root.speed }
    Repeater {
        model: Math.ceil(root.width / 2)
        Item {
            x: index * 2
            readonly property real a: Math.sin(index * 0.085 + root.t) + 0.5 * Math.sin(index * 0.05 - root.t * 0.7)
            readonly property real b: Math.sin(index * 0.06 - root.t * 0.8 + 1)
            Rectangle { y: parent.a * root.amp; width: 2; height: Math.max(2, root.thick / 2 + parent.b * root.thick / 2); color: root.color; opacity: 0.22 }
            Rectangle { y: parent.a * root.amp; width: 2; height: 1; color: root.color; opacity: 0.8 }
        }
    }
}
