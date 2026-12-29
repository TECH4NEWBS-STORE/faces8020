import QtQuick 2.6
import "Planets.js" as P
// The planets where they are today, seen from above, and how long a radio call to each would take.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property int pick: [3, 4, 5, 6, 7, 0, 1][n % 7]
    Timer { interval: 2500; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n++ }
    Item {
        x: 64; y: 57
        Repeater {
            model: 8
            Item {
                readonly property int r: 7 + index * 4 + (index > 3 ? 2 : 0)
                readonly property real a: P.where(index, root.face ? root.face.now : new Date())[0] * Math.PI / 180
                readonly property int size: [3, 4, 5, 4, 7, 6, 5, 5][index]
                Rectangle { x: -parent.r; y: x; width: 2 * parent.r; height: width; radius: parent.r; color: "transparent"; border.width: 1; antialiasing: true
                            border.color: root.face ? root.face.accent : "white"; opacity: index === root.pick ? 0.75 : 0.25 }
                Rectangle { visible: index === 5; x: parent.r * Math.cos(parent.a) - 6; y: -parent.r * Math.sin(parent.a) - 1; width: 12; height: 2; rotation: -20; color: P.P[index][7]; antialiasing: true }
                Rectangle { x: parent.r * Math.cos(parent.a) - width / 2; y: -parent.r * Math.sin(parent.a) - width / 2; width: parent.size; height: width; radius: width / 2; color: P.P[index][7]; antialiasing: true }
            }
        }
        Rectangle { x: -5; y: -5; width: 10; height: 10; radius: 5; color: "#ffd800"; opacity: 0.35; antialiasing: true }
        Rectangle { x: -3; y: -3; width: 6; height: 6; radius: 3; color: "#ffd800"; antialiasing: true }
    }
    Bars { face: root.face; x: 5; y: 5 }
    Battery { face: root.face; anchors.right: parent.right; anchors.rightMargin: 5; y: 5 }
    Clock { face: root.face; cy: 111; maxH: 22 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(133 - height / 2); color: root.face ? root.face.accent : "white"; text: P.delayText(root.pick, root.face ? root.face.now : new Date()) }
    InfoText { face: root.face; cy: 150 }
}
