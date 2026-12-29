import QtQuick 2.6
import "Sprites.js" as S
// A shiny widescreen handheld, screen on.
Item {
    id: root
    property Item face
    Rectangle { anchors.fill: parent; gradient: Gradient { GradientStop { position: 0; color: "#50545c" } GradientStop { position: 0.12; color: "#181a1e" } GradientStop { position: 1; color: "#08090a" } } }
    Repeater { model: 2; Rectangle { x: index * 90 - 4; y: -6; width: 46; height: 13; radius: 6; color: "#a0a8b4"; border.color: "#e0e4ea"; border.width: 1; antialiasing: true } }
    Rectangle {
        x: 4; y: 12; width: 120; height: 80; radius: 3; color: "#000000"; border.color: "#606468"; border.width: 1; clip: true
        Rectangle { x: 2; y: 2; width: 116; height: 76
                    gradient: Gradient { GradientStop { position: 0; color: root.face ? Qt.lighter(root.face.bg, 1.7) : "blue" } GradientStop { position: 1; color: root.face ? Qt.darker(root.face.bg, 1.3) : "black" } } }
        Item { x: 2; y: 2; width: 116; height: 76; clip: true
               Wave { face: root.face; y: 48; width: 116; thick: 30; amp: 7; color: root.face ? root.face.accent : "white" } }
        Bars { face: root.face; x: 7; y: 6 }
        Battery { face: root.face; anchors.right: parent.right; anchors.rightMargin: 7; y: 6 }
        Clock { face: root.face; cx: 60; cy: 37; maxW: 104; maxH: 32 }
        SmallText { face: root.face; x: 6; width: 108; y: Math.round(68 - height / 2); text: root.face ? root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    }
    Item {      // direction buttons
        x: 24; y: 116
        Repeater { model: 4; Item { rotation: index * 90; Rectangle { x: -5; y: -17; width: 10; height: 12; radius: 2; color: "#30343a"; border.color: "#707680"; border.width: 1; antialiasing: true } } }
    }
    Repeater {
        model: [[0, -13, S.tri, "#40d8a0"], [13, 0, S.ring, "#ff5050"], [0, 13, S.cross, "#70a0ff"], [-13, 0, S.box, "#ff80c8"]]
        Rectangle {
            x: 104 + modelData[0] - 7; y: 116 + modelData[1] - 7; width: 14; height: 14; radius: 7; color: "#202328"; border.color: "#606670"; border.width: 1; antialiasing: true
            PixelArt { x: 4; y: 4; width: 7; rows: modelData[2]; color: modelData[3]; scale: 1; transformOrigin: Item.TopLeft }
        }
    }
    Rectangle { x: 54; y: 112; width: 20; height: 3; radius: 1; color: "#505660" }
    SmallText { face: root.face; x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 5; text: root.face ? root.face.notifText : ""; color: "#d0d8e0" }
}
