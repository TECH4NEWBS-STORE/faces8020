import QtQuick 2.6
import "Blocks.js" as B
import "../Themes.js" as T
// Falling blocks that build the time, piece by piece, when the screen lights up and when a digit changes.
Item {
    id: root
    property Item face
    readonly property string code: face ? T.two(parseInt(face.hh, 10)) + face.mm : "0000"
    property int n: 0               // steps since the screen lit up
    property var since: [0, 0, 0, 0]    // step at which each digit started
    property string old: ""
    readonly property int done: 95  // the last piece has landed by then
    function start() { n = 0; since = [0, 0, 0, 0] }
    onCodeChanged: {
        if (old.length === 4) { var s = since.slice(); for (var i = 0; i < 4; i++) if (old.charAt(i) !== code.charAt(i)) s[i] = n; since = s }
        old = code
    }
    Connections { target: root.face; ignoreUnknownSignals: true; onLitChanged: if (root.face.lit) root.start() }
    Timer { interval: 50; repeat: true; running: !!root.face && root.face.lit && root.n < Math.max.apply(null, root.since) + root.done; onTriggered: root.n++ }
    StatusRow { face: root.face; y: 5 }
    Rectangle { x: 3; y: 20; width: 1; height: 78; color: root.face ? root.face.fg : "white"; opacity: 0.6 }
    Rectangle { x: 124; y: 20; width: 1; height: 78; color: root.face ? root.face.fg : "white"; opacity: 0.6 }
    Rectangle { x: 3; y: 98; width: 122; height: 1; color: root.face ? root.face.fg : "white"; opacity: 0.6 }
    Item {
        x: 4; y: 20; width: 120; height: 78; clip: true
        Repeater {
            model: 4
            Item {
                id: digit
                readonly property int slot: index
                readonly property int steps: root.face && root.face.sample ? (root.face.sample.step || 1000) : root.n - root.since[index]
                x: [2, 30, 66, 94][index]; y: 38
                Repeater {
                    model: B.DIGITS[+root.code.charAt(digit.slot)]
                    Item {
                        id: piece
                        readonly property string shape: modelData[0]
                        readonly property var at: modelData[1]
                        readonly property int up: Math.max(0, 20 - (digit.steps - index * 6 - digit.slot * 2))
                        y: -4 * up; visible: up < 20
                        Repeater { model: 4; Rectangle { x: piece.at[index * 2] * 4; y: piece.at[index * 2 + 1] * 4; width: 4; height: 4; color: Qt.darker(B.COLORS[piece.shape], 1.6)
                                   Rectangle { width: 3; height: 3; color: B.COLORS[piece.shape] } } }
                    }
                }
            }
        }
        Repeater { model: 2; Rectangle { x: 58; y: 50 + index * 14; width: 4; height: 4; color: root.face ? root.face.fg : "white" } }
    }
    Clock { face: root.face; cy: 118; maxH: 25 }
    InfoText { face: root.face; cy: 145 }
}
