import QtQuick 2.6
import "Codes.js" as C
import "../Themes.js" as T
// The time in the color code on resistors: black 0, brown 1, red 2 ... white 9. Gold is the tolerance.
Item {
    id: root
    property Item face
    readonly property string code: face ? T.two(parseInt(face.hh, 10)) + face.mm : "0000"
    StatusRow { face: root.face; y: 5 }
    Rectangle { y: 41; width: 128; height: 3; color: "#c0c8d0" }
    Rectangle { x: 14; y: 24; width: 100; height: 37; radius: 9; color: "#d8b888"; border.width: 1; border.color: "#806040"; antialiasing: true }
    Rectangle { x: 20; y: 27; width: 88; height: 5; radius: 2; color: "white"; opacity: 0.3 }
    Repeater { model: 4; Rectangle { x: 25 + index * 17 + (index > 1 ? 3 : 0); y: 24; width: 11; height: 37; color: C.BANDS[+root.code.charAt(index)] } }
    Rectangle { x: 98; y: 24; width: 7; height: 37; color: "#c09020" }
    Repeater {      // the key, for learning it
        model: 10
        Rectangle {
            x: 4 + index * 12; y: 68; width: 12; height: 12; color: C.BANDS[index]; border.width: 1; border.color: "#606060"
            PixelArt { anchors.centerIn: parent; width: 3; height: 5; color: index === 4 || index === 9 || index === 3 ? "black" : "white"
                       rows: [["###", "# #", "# #", "# #", "###"], [" # ", "## ", " # ", " # ", "###"], ["###", "  #", "###", "#  ", "###"], ["###", "  #", "###", "  #", "###"], ["# #", "# #", "###", "  #", "  #"],
                              ["###", "#  ", "###", "  #", "###"], ["###", "#  ", "###", "# #", "###"], ["###", "  #", "  #", "  #", "  #"], ["###", "# #", "###", "# #", "###"], ["###", "# #", "###", "  #", "###"]][index] }
        }
    }
    Clock { face: root.face; cy: 102; maxH: 30 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(128 - height / 2); color: root.face ? root.face.accent : "white"; text: C.ohms(root.code) + " ohm 5%" }
    InfoText { face: root.face }
}
