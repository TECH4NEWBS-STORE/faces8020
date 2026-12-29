import QtQuick 2.6
// A desktop from 1998: grey, square and proud of it.
Item {
    id: root
    property Item face
    readonly property color navy: face ? face.accent : "navy"
    Bevel {
        x: 5; y: 8; width: 118; height: 92
        Rectangle {
            x: 3; y: 3; width: 112; height: 16; color: root.navy
            Repeater {      // the title fades to light blue, left to right
                model: 14
                Rectangle { x: index * 8; width: 8; height: 16; color: "#1084d0"; opacity: index / 14 }
            }
            SmallText { face: root.face; x: 4; width: 88; anchors.verticalCenter: parent.verticalCenter; align: Text.AlignLeft; color: "white"
                        text: root.face && root.face.media ? root.face.media : "Clock" }
            Bevel {
                x: 98; y: 2; width: 12; height: 12
                Repeater { model: 6; Rectangle { x: 3 + index; y: 3 + index; width: 1; height: 1; color: "black" } }
                Repeater { model: 6; Rectangle { x: 8 - index; y: 3 + index; width: 1; height: 1; color: "black" } }
            }
        }
        Bevel {
            sunken: true; color: "white"
            x: 5; y: 23; width: 108; height: 46
            FitText {
                anchors.centerIn: parent
                text: root.face ? root.face.hh + ":" + root.face.mm : ""
                measure: "88:88"; maxHeight: 36
                maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 62 : root.face.t.size === "m" ? 82 : 102
                step: root.face ? root.face.clockDef.step : 1
                color: root.face ? root.face.ink : "black"; family: root.face ? root.face.clockFont : ""
            }
        }
        SmallText { face: root.face; x: 5; width: 108; y: Math.round(80 - height / 2); color: "black"
                    text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    }
    Bevel {
        visible: !!root.face && root.face.notifText !== ""
        x: 24; y: 108; width: 99; height: 22; color: "#ffffe1"
        SmallText { face: root.face; x: 4; width: 91; anchors.verticalCenter: parent.verticalCenter; text: root.face ? root.face.notifText : ""; color: "black" }
    }
    Bevel {
        y: 139; width: 128; height: 21
        Bevel { x: 3; y: 3; width: 36; height: 16
                SmallText { face: root.face; width: parent.width; anchors.verticalCenter: parent.verticalCenter; text: "Start"; color: "black" } }
        Bevel { sunken: true; x: 124 - width; y: 3; width: tray.width + 8; height: 16; visible: tray.width > 0
                Tray { id: tray; face: root.face; color: "black"; anchors.centerIn: parent } }
    }
}
