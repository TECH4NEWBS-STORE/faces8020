import QtQuick 2.6
import "Sprites.js" as S
// White, round and friendly: a wall of channels over the clock.
Item {
    id: root
    property Item face
    readonly property color ice: face ? face.accent : "cyan"
    Repeater {
        model: [[S.disc, "#a8b0b8"], [S.user, "#30b8e8"], [S.photo, "#ffa000"], [S.note, "#ff50a8"], [S.gear, "#60c040"], [S.pad, "#a860ff"]]
        Rectangle {
            x: 5 + (index % 3) * 40; y: 5 + Math.floor(index / 3) * 28; width: 38; height: 25; radius: 6; antialiasing: true
            color: "white"; border.width: 1; border.color: index === 0 ? root.ice : "#b8c0c8"
            Rectangle { anchors.fill: parent; anchors.margins: 1; radius: 5; color: "transparent"; border.width: 1; border.color: root.ice; visible: index === 0 }
            PixelArt { x: Math.round((38 - width) / 2); y: Math.round((25 - height) / 2); px: 2; rows: modelData[0]; color: modelData[1] }
        }
    }
    Clock { face: root.face; cy: 83; maxW: 104; maxH: 32 }
    Item {      // the curved shelf
        y: 104; width: 128; height: 56; clip: true
        Rectangle { x: -86; y: 0; width: 300; height: 300; radius: 150; color: root.ice; antialiasing: true }
        Rectangle { x: -86; y: 2; width: 300; height: 300; radius: 150; antialiasing: true; gradient: Gradient { GradientStop { position: 0; color: "#ffffff" } GradientStop { position: 0.2; color: "#ccd4dc" } } }
    }
    SmallText { face: root.face; x: 14; width: 100; y: Math.round(116 - height / 2); color: "#505860"; text: root.face ? root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    Rectangle {     // letter button: lights up when something is waiting
        readonly property bool on: !!root.face && root.face.notifText !== ""
        x: 6; y: 128; width: 26; height: 26; radius: 13; color: on ? root.ice : "white"; border.width: 2; border.color: root.ice; antialiasing: true
        PixelArt { x: 9; y: 10; rows: S.mail; color: parent.on ? "white" : root.ice }
    }
    SmallText { face: root.face; x: 36; width: 88; y: Math.round(141 - height / 2); align: Text.AlignLeft; text: root.face ? root.face.notifText : ""; color: "#505860" }
    Tray { face: root.face; color: "#606870"; visible: !!root.face && root.face.notifText === ""; anchors.right: parent.right; anchors.rightMargin: 8; y: 136 }
}
