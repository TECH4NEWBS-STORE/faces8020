import QtQuick 2.6
import "Nerd.js" as N
// Your day as a disk: every block is five minutes, every row two hours. Watch it fill up.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property int minute: face ? face.now.getHours() * 60 + face.now.getMinutes() : 0
    readonly property int used: Math.floor(minute / 5)
    readonly property int remain: 1440 - minute
    readonly property int year: face ? Math.floor(100 * (N.dayOfYear(face.now) - 1) / N.dayOfYear(new Date(face.now.getFullYear(), 11, 31))) : 0
    Timer { interval: 300; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % 100000 }
    StatusRow { face: root.face; y: 5 }
    Rectangle { x: 2; y: 19; width: 124; height: 64; color: "transparent"; border.width: 1; border.color: root.face ? root.face.fg : "white"; opacity: 0.6 }
    Repeater {
        model: 288
        Rectangle {
            x: 4 + (index % 24) * 5; y: 21 + Math.floor(index / 24) * 5; width: 4; height: 4
            color: !root.face ? "white" : index < root.used ? root.face.accent : root.face.fg
            opacity: index < root.used ? 1 : 0.2
        }
    }
    Rectangle {     // being written: now
        x: 4 + (root.used % 24) * 5; y: 21 + Math.floor(root.used / 24) * 5; width: 4; height: 4; color: "#ff2020"; visible: root.n % 2 === 0
    }
    Repeater {      // being read: somewhere earlier today
        model: 3
        Rectangle {
            readonly property int at: root.used > 0 ? (Math.floor(root.n / 3) * 37 + index) % root.used : 0
            x: 4 + (at % 24) * 5; y: 21 + Math.floor(at / 24) * 5; width: 4; height: 4; color: "#30e040"; visible: root.used > 3
        }
    }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(92 - height / 2); color: root.face ? root.face.accent : "white"; text: Math.floor(root.remain / 60) + "h " + (root.remain % 60) + "m free" }
    Clock { face: root.face; cy: 112; maxH: 25 }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(133 - height / 2); color: root.face ? root.face.accent : "white"; text: "Day " + Math.floor(root.minute / 14.4) + "% Year " + root.year + "%" }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(149 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
