import QtQuick 2.6
// A thousand songs in your pocket, and the time.
Item {
    id: root
    property Item face
    Rectangle { anchors.fill: parent; visible: !!root.face && root.face.t.pattern === "none"
                gradient: Gradient { GradientStop { position: 0; color: root.face ? Qt.lighter(root.face.bg, 1.05) : "white" } GradientStop { position: 1; color: root.face ? Qt.darker(root.face.bg, 1.15) : "grey" } } }
    Rectangle {
        x: 6; y: 5; width: 116; height: 86; radius: 4; color: "#d8e4f0"; border.color: "#606870"; border.width: 1
        Rectangle { x: 1; y: 1; width: 114; height: 17; radius: 3; gradient: Gradient { GradientStop { position: 0; color: "#ffffff" } GradientStop { position: 1; color: "#b0bcc8" } } }
        Rectangle { y: 17; width: 116; height: 1; color: "#808890" }
        Bars { face: root.face; color: "#202830"; x: 6; y: 4 }
        Battery { face: root.face; color: "#202830"; anchors.right: parent.right; anchors.rightMargin: 6; y: 4 }
        Clock { face: root.face; cx: 58; cy: 38; maxW: 102; maxH: 30; color: "#101820" }
        SmallText { face: root.face; x: 6; width: 104; y: Math.round(63 - height / 2); color: "#101820"; text: root.face ? root.face.media || root.face.notifText || (root.face.dateText + "  " + root.face.ampm).trim() : "" }
        Rectangle {     // how far the hour has played
            x: 10; y: 74; width: 96; height: 7; color: "white"; border.color: "#606870"; border.width: 1
            Rectangle { x: 1; y: 1; height: 5; width: root.face ? 94 * root.face.now.getMinutes() / 60 : 0; color: root.face ? root.face.accent : "blue" }
        }
    }
    Item {
        x: 64; y: 126
        Rectangle { x: -31; y: -31; width: 62; height: 62; radius: 31; antialiasing: true; color: root.face && root.face.lightBg ? "#e0e4e8" : "#383c42"; border.color: "#a8b0b8"; border.width: 1 }
        Rectangle { x: -11; y: -11; width: 22; height: 22; radius: 11; antialiasing: true; color: root.face ? root.face.bg : "white"; border.color: "#a8b0b8"; border.width: 1 }
        PixelArt { x: -10; y: -26; color: "#808890"; rows: ["#   # ### #   # #  #", "## ## #   ##  # #  #", "# # # ##  # # # #  #", "#   # #   #  ## #  #", "#   # ### #   # ####"] }
        PixelArt { x: 17; y: -3; color: "#808890"; rows: ["#   #   #", "##  ##  #", "### ### #", "##  ##  #", "#   #   #"] }
        PixelArt { x: -26; y: -3; color: "#808890"; rows: ["#   #   #", "#  ##  ##", "# ### ###", "#  ##  ##", "#   #   #"] }
        PixelArt { x: -4; y: 19; color: "#808890"; rows: ["#    # #", "##   # #", "###  # #", "##   # #", "#    # #"] }
    }
    Rectangle { x: 108; y: 100; width: 12; height: 12; radius: 6; color: "#ff2020"; antialiasing: true; visible: !!root.face && root.face.notifText !== "" }
}
