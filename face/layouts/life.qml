import QtQuick 2.6
import "Nerd.js" as N
// Conway's Game of Life. Every round starts from the digits of the current time.
Item {
    id: root
    property Item face
    property int n: 0
    property var board: []
    property var seen: []
    readonly property string time: face ? face.hh + ":" + face.mm : ""
    function restart() { n = 0; seen = []; board = N.seed(time); field.requestPaint() }
    onTimeChanged: if (n === 0) restart()
    Timer {
        interval: 220; repeat: true; running: !!root.face && root.face.lit
        onTriggered: {
            root.n++
            if (root.n < 6) return              // time to read the digits
            var b = N.step(root.board), k = N.key(b)
            // start over when it dies, freezes, blinks or has gone on long enough
            if (root.n > 220 || root.seen.indexOf(k) >= 0) { root.restart(); return }
            root.seen = root.seen.slice(-5).concat([k])
            root.board = b
            field.requestPaint()
        }
    }
    StatusRow { face: root.face }
    Canvas {
        id: field
        x: 1; y: 22; width: 126; height: 78
        property color alive: root.face ? root.face.fg : "white"
        property color born: root.face ? root.face.accent : "green"
        onAliveChanged: requestPaint()
        onBornChanged: requestPaint()
        onPaint: {
            var c = getContext("2d"), b = root.board
            c.clearRect(0, 0, width, height)
            for (var pass = 1; pass < 3; pass++) {
                c.fillStyle = pass === 1 ? alive : born
                for (var i = 0; i < b.length; i++) if (b[i] === pass) c.fillRect((i % N.W) * 3, Math.floor(i / N.W) * 3, 2, 2)
            }
        }
    }
    Rectangle { x: 1; y: 20; width: 126; height: 1; color: root.face ? root.face.accent : "green"; opacity: 0.5 }
    Rectangle { x: 1; y: 101; width: 126; height: 1; color: root.face ? root.face.accent : "green"; opacity: 0.5 }
    Clock { face: root.face; cy: 119; maxH: 27 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(147 - height / 2); color: root.face ? root.face.accent : "green"
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
