import QtQuick 2.6
import "Codes.js" as C
import "../Themes.js" as T
// This month, with today marked. Weeks start the way the phone's language has it.
Item {
    id: root
    property Item face
    readonly property int first: Qt.locale().firstDayOfWeek === 0 ? 0 : 1
    readonly property date day: face ? face.now : new Date()
    readonly property int today: day.getDate()
    readonly property var cells: C.month(day.getFullYear(), day.getMonth(), first)
    FontLoader { id: tiny; source: "../fonts/Silkscreen.ttf" }
    StatusRow { face: root.face; y: 4 }
    Rectangle { x: 3; y: 18; width: 122; height: 16; color: root.face ? root.face.accent : "red" }
    SmallText { face: root.face; x: 5; width: 118; y: Math.round(26 - height / 2); text: T.MONTHS[root.day.getMonth()] + " " + root.day.getFullYear()
                color: root.face && 0.3 * root.face.accent.r + 0.59 * root.face.accent.g + 0.11 * root.face.accent.b > 0.5 ? "black" : "white" }
    Repeater {
        model: 7
        Text { x: 4 + index * 17; y: 36; width: 18; horizontalAlignment: Text.AlignHCenter; text: "SMTWTFS".charAt((index + root.first) % 7); color: root.face ? root.face.accent : "red"
               font.family: tiny.name; font.pixelSize: 8; renderType: Text.NativeRendering }
    }
    Repeater {
        model: 42
        Item {
            readonly property int d: root.cells[index]
            readonly property bool now: d === root.today
            readonly property bool weekend: (index + root.first) % 7 === 0 || (index + root.first) % 7 === 6
            x: 4 + (index % 7) * 17; y: 47 + Math.floor(index / 7) * 10; width: 18; height: 10; visible: d > 0
            Rectangle { anchors.fill: parent; color: root.face ? root.face.accent : "red"; visible: parent.now }
            Text { anchors.horizontalCenter: parent.horizontalCenter; y: 0; text: parent.d; font.family: tiny.name; font.pixelSize: 8; renderType: Text.NativeRendering
                   color: !root.face ? "black" : parent.now ? root.face.bg : root.face.fg; opacity: parent.weekend && !parent.now ? 0.55 : 1 }
        }
    }
    Clock { face: root.face; cy: 126; maxH: 26 }
    InfoText { face: root.face; cy: 150 }
}
