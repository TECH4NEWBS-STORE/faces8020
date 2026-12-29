import QtQuick 2.6
import "Punch.js" as P
import "../Themes.js" as T
// The time, the date and what is waiting, punched in real Hollerith code. Do not fold, spindle or mutilate.
Item {
    id: root
    property Item face
    property int shown: 13
    readonly property string day: !face || face.t.date === "none" ? "     " : (function () {
        var d = T.two(face.now.getDate()), m = T.MONTHS[face.now.getMonth()].substring(0, 3).toUpperCase()
        return /[A-Za-z]{3} \d+$/.test(face.dateText) ? m + d : d + m })()
    readonly property int waiting: face ? Math.min(9, face.missed + face.others) : 0
    readonly property string code: face ? (face.hh.length < 2 ? " " : "") + face.hh + ":" + face.mm + " " + day + " " + (waiting || " ") : ""
    readonly property color ink: "#301808"
    // the punch runs when the screen lights up
    Connections { target: root.face; ignoreUnknownSignals: true; onLitChanged: if (root.face.lit && !root.face.sample) root.shown = 0 }
    Timer { interval: 60; repeat: true; running: !!root.face && root.face.lit && root.shown < 13; onTriggered: root.shown++ }
    FontLoader { id: tiny; source: "../fonts/Silkscreen.ttf" }
    StatusRow { face: root.face; y: 5 }
    Item {
        x: 3; y: 20; width: 122; height: 85; clip: true
        Rectangle { anchors.fill: parent; radius: 3; color: root.face ? root.face.accent : "white" }
        Rectangle { x: -4; y: -4; width: 8; height: 8; rotation: 45; color: root.face ? root.face.bg : "black"; antialiasing: true }
        Repeater {
            model: 13
            Item {
                id: col
                readonly property string c: root.code.charAt(index)
                readonly property var holes: index < root.shown ? P.holes(c) : []
                x: 3 + index * 9
                Text { width: 9; y: 0; horizontalAlignment: Text.AlignHCenter; text: index < root.shown ? col.c : ""; color: root.ink; font.family: tiny.name; font.pixelSize: 8; renderType: Text.NativeRendering }
                Repeater { model: 10; Text { width: 9; y: 21 + index * 6; horizontalAlignment: Text.AlignHCenter; text: index; color: root.ink; opacity: 0.4; font.family: tiny.name; font.pixelSize: 8; renderType: Text.NativeRendering } }
                Repeater { model: col.holes; Rectangle { x: 2; y: 12 + modelData * 6; width: 5; height: 5; color: root.ink } }
            }
        }
    }
    Clock { face: root.face; cy: 122; maxH: 26 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(147 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
