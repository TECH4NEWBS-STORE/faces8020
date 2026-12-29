import QtQuick 2.6
// The front panel of a 1970s minicomputer. Add up the lit lamps; the switches agree with them.
Item {
    id: root
    property Item face
    readonly property color lamp: face ? face.accent : "red"
    Seconds { id: s; face: root.face }
    readonly property alias tick: s.now
    Rectangle { x: 3; y: 3; width: 122; height: 154; radius: 3; color: "transparent"; border.color: root.face ? root.face.fg : "white"; border.width: 1; opacity: 0.6 }
    Repeater { model: [[6, 6], [119, 6], [6, 151], [119, 151]]; Rectangle { x: modelData[0]; y: modelData[1]; width: 3; height: 3; radius: 1.5; color: "#d0d0d0" } }
    SmallText { face: root.face; x: 12; width: 52; y: Math.round(15 - height / 2); align: Text.AlignLeft; text: "CB-8020"
                visible: !!root.face && !root.face.t.signal && root.face.t.batt !== "both" }
    StatusRow { face: root.face; x: 12; y: 10; width: 104 }
    Repeater {
        model: 3
        Item {
            id: line
            readonly property int value: !root.face ? 0 : index === 0 ? parseInt(root.face.hh, 10) : index === 1 ? root.face.now.getMinutes() : s.now.getSeconds()
            readonly property string name: ["H", "M", "S"][index]
            y: 27 + index * 25; width: 128; height: 24
            SmallText { face: root.face; x: 9; width: 12; y: Math.round(10 - height / 2); align: Text.AlignLeft; text: line.name }
            Repeater {
                model: 6
                Item {
                    readonly property bool on: (line.value >> (5 - index)) & 1
                    x: 26 + index * 16; y: 4
                    Rectangle { x: -3; y: -3; width: 17; height: 17; radius: 8.5; color: root.lamp; opacity: parent.on ? 0.3 : 0; antialiasing: true }
                    Rectangle { width: 11; height: 11; radius: 5.5; antialiasing: true; border.width: 1; border.color: "#181818"
                                color: parent.on ? root.lamp : Qt.darker(root.lamp, 5) }
                    Rectangle { x: 3; y: 2; width: 3; height: 3; radius: 1.5; color: "white"; opacity: parent.on ? 0.9 : 0.15 }
                }
            }
        }
    }
    Repeater {      // what each lamp is worth
        model: ["32", "16", "8", "4", "2", "1"]
        Text { x: 31.5 + index * 16 - width / 2; y: 100; text: modelData; color: root.face ? root.face.fg : "white"; opacity: 0.75
               font.family: root.face ? root.face.textFont : ""; font.pixelSize: root.face ? root.face.textDef.step > 1 ? root.face.small : Math.min(root.face.small, 12) : 10; renderType: Text.NativeRendering }
    }
    Repeater {      // switches follow the minutes
        model: 6
        Item {
            readonly property bool on: !!root.face && ((root.face.now.getMinutes() >> (5 - index)) & 1)
            x: 27 + index * 16; y: 118
            Rectangle { width: 9; height: 16; radius: 2; color: "#101010" }
            Rectangle { x: 1; y: parent.on ? 1 : 8; width: 7; height: 7; radius: 1; color: index % 6 < 3 ? "#f0f0e8" : "#e07030" }
        }
    }
    SmallText { face: root.face; x: 9; width: 110; y: Math.round(145 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.hh + ":" + root.face.mm + root.face.ampm + (root.face.dateText ? "  " + root.face.dateText.replace(/^[^\d\s]+, |^[^\d\s]+ (?=\d+ )/, "") : "")) }
}
