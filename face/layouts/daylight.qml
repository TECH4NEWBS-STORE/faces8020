import QtQuick 2.6
import "Sky.js" as Sky
import "World.js" as World
// Where on Earth it is light right now, with your own time zone marked and the time elsewhere below.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property var sun: Sky.sun(face ? face.now : new Date())
    Timer { interval: 2500; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % 7 }
    StatusRow { face: root.face; y: 5 }
    Item {
        y: 20; width: 128; height: 64; clip: true
        Rectangle { anchors.fill: parent; color: root.face ? Qt.lighter(root.face.bg, 1.5) : "navy" }
        Repeater { model: World.LAND; Rectangle { x: modelData[0]; y: modelData[1]; width: modelData[2]; height: 1; color: root.face ? root.face.accent : "green" } }
        Repeater {      // sunset, then two steps of dusk
            model: [0, -6, -14]
            Item {
                readonly property var cols: Sky.shade(root.sun, modelData, 64, 64)
                Repeater { model: 64; Rectangle { x: index * 2; y: parent.cols[index][0]; width: 2; height: parent.cols[index][1]; color: "#000010"; opacity: 0.38 } }
            }
        }
        Rectangle { x: Math.round((root.face ? -root.face.now.getTimezoneOffset() / 4 : 0) / 360 * 128 + 64); width: 1; height: 64; color: "#ff2020"; opacity: 0.8 }
        Rectangle { x: (root.sun[1] + 180) / 360 * 128 - 4; y: (90 - root.sun[0]) / 180 * 64 - 4; width: 8; height: 8; radius: 4; color: "#ffd800"; opacity: 0.45; antialiasing: true }
        Rectangle { x: (root.sun[1] + 180) / 360 * 128 - 2; y: (90 - root.sun[0]) / 180 * 64 - 2; width: 4; height: 4; radius: 2; color: "#ffd800"; antialiasing: true }
    }
    Clock { face: root.face; cy: 103; maxH: 28 }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(128 - height / 2); color: root.face ? root.face.accent : "green"; text: root.face ? Sky.clock(root.n, root.face.now, root.face.twelve) : "" }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(147 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
