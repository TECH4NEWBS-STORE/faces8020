import QtQuick 2.6
import "Codes.js" as C
import "../Themes.js" as T
// The lamp sends the time in Morse, over and over. Read along until you no longer need to.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property string code: face ? T.two(parseInt(face.hh, 10)) + face.mm : "0000"
    readonly property var keys: C.keying(code)
    readonly property int sending: keys[n % keys.length]
    readonly property bool on: sending >= 0
    property int digit: 0
    onSendingChanged: if (sending >= 0) digit = sending
    onCodeChanged: n = 0
    Timer { interval: 130; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % root.keys.length }
    StatusRow { face: root.face; y: 5 }
    Item {
        x: 22; y: 52
        Rectangle { x: -21; y: -21; width: 42; height: 42; radius: 21; color: root.face ? root.face.accent : "orange"; opacity: root.on ? 0.3 : 0; antialiasing: true }
        Rectangle { x: -15; y: -15; width: 30; height: 30; radius: 15; border.width: 2; border.color: "#909498"; antialiasing: true
                    color: !root.face ? "orange" : root.on ? root.face.accent : Qt.darker(root.face.accent, 4) }
        Rectangle { x: -8; y: -10; width: 8; height: 6; radius: 3; color: "white"; opacity: root.on ? 0.8 : 0.2; antialiasing: true }
    }
    Repeater {
        model: 4
        Item {
            id: line
            readonly property string m: C.morse(root.code.charAt(index))
            readonly property color c: !root.face ? "white" : index === root.digit ? root.face.accent : root.face.fg
            x: 44; y: 21 + index * 16; width: 84; height: 16
            SmallText { face: root.face; width: 13; anchors.verticalCenter: parent.verticalCenter; color: line.c; text: root.code.charAt(index) }
            Row { x: 17; anchors.verticalCenter: parent.verticalCenter; spacing: 3
                  Repeater { model: 5; Rectangle { width: line.m.charAt(index) === "-" ? 10 : 4; height: 4; radius: 2; color: line.c } } }
        }
    }
    Clock { face: root.face; cy: 108; maxH: 32 }
    InfoText { face: root.face; cy: 142 }
}
