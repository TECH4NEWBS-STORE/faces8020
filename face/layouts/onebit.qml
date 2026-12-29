import QtQuick 2.6
// Black, white and nothing in between: a desktop from 1984.
Item {
    id: root
    property Item face
    Image { anchors.fill: parent; source: "../img/dither.png"; fillMode: Image.Tile; smooth: false }
    Rectangle {
        width: 128; height: 17; color: "white"
        SmallText { face: root.face; x: 6; width: tray.x - 10; anchors.verticalCenter: parent.verticalCenter; align: Text.AlignLeft; text: tray.width > 56 ? "File" : "File  Edit"; color: "black" }
        Tray { id: tray; face: root.face; color: "black"; anchors.right: parent.right; anchors.rightMargin: 5; anchors.verticalCenter: parent.verticalCenter }
        Rectangle { y: 16; width: 128; height: 1; color: "black" }
    }
    Rectangle { x: 8; y: 27; width: 114; height: 80; color: "black" }       // shadow
    Rectangle {
        x: 6; y: 25; width: 114; height: 80; color: "white"; border.color: "black"; border.width: 1
        Repeater { model: 6; Rectangle { x: 3; y: 3 + index * 2; width: 108; height: 1; color: "black" } }
        Rectangle { x: 9; y: 2; width: 13; height: 13; color: "white"; Rectangle { x: 1; y: 1; width: 11; height: 11; color: "white"; border.color: "black"; border.width: 1 } }
        Rectangle {
            x: 57 - width / 2; y: 1; height: 15; color: "white"
            width: root.face && root.face.media ? 66 : 44     // clear of the close box
            SmallText { face: root.face; x: 3; width: parent.width - 6; anchors.verticalCenter: parent.verticalCenter; color: "black"
                        text: root.face && root.face.media ? root.face.media : "Clock" }
        }
        Rectangle { y: 16; width: 114; height: 1; color: "black" }
        FitText {
            x: 57 - width / 2; y: 39 - height / 2
            text: root.face ? root.face.hh + ":" + root.face.mm : ""
            measure: "88:88"; maxHeight: 34
            maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 60 : root.face.t.size === "m" ? 82 : 104
            step: root.face ? root.face.clockDef.step : 1
            color: root.face ? root.face.ink : "black"; family: root.face ? root.face.clockFont : ""
        }
        SmallText { face: root.face; x: 4; width: 106; y: Math.round(68 - height / 2); color: "black"; text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    }
    Rectangle {     // alert box
        visible: !!root.face && root.face.notifText !== ""
        x: 6; y: 118; width: 84; height: 32; color: "white"; border.color: "black"; border.width: 1
        Rectangle { x: 2; y: 2; width: 80; height: 28; color: "white"; border.color: "black"; border.width: 2 }
        SmallText { face: root.face; x: 7; width: 70; anchors.verticalCenter: parent.verticalCenter; text: root.face ? root.face.notifText : ""; color: "black" }
    }
    Item {          // a floppy disk
        x: 97; y: 120; width: 26; height: 28
        Rectangle { anchors.fill: parent; radius: 2; color: "white"; border.color: "black"; border.width: 1 }
        Rectangle { x: 7; width: 13; height: 10; color: "white"; border.color: "black"; border.width: 1; Rectangle { x: 7; y: 2; width: 3; height: 6; color: "black" } }
        Rectangle { x: 4; y: 14; width: 18; height: 14; color: "white"; border.color: "black"; border.width: 1
                    Repeater { model: 3; Rectangle { x: 3; y: 3 + index * 3; width: 12; height: 1; color: "black" } } }
    }
}
