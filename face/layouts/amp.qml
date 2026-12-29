import QtQuick 2.6
// The desktop music player of 1998. The bars dance to nothing in particular.
Item {
    id: root
    property Item face
    property int n: 3
    readonly property color g: face ? face.fg : "lime"
    Timer { interval: 130; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % 100000 }
    Rectangle { anchors.fill: parent; gradient: Gradient { GradientStop { position: 0; color: "#484c60" } GradientStop { position: 1; color: "#24263a" } } }
    Repeater { model: 3; Rectangle { x: 4; y: 5 + index * 3; width: 120; height: 1; color: root.face ? root.face.accent : "gold" } }
    Rectangle { x: 42; y: 3; width: 44; height: 11; color: "#3c4054"
                PixelArt { x: 13; y: 3; color: "white"; rows: [" #  #   # ###", "# # ## ## # #", "### # # # ###", "# # #   # #  ", "# # #   # #  "] } }
    Rectangle {
        x: 5; y: 18; width: 118; height: 84; color: root.face ? root.face.bg : "black"; border.color: "#14161e"; border.width: 1
        Clock { face: root.face; cx: 59; cy: 21; maxW: 104; maxH: 30; color: root.g }
        Repeater {
            model: 18
            Item {
                id: bar
                readonly property int v: Math.round(5.5 + 3 * Math.sin(root.n * 0.9 + index * 1.7) + 2.5 * Math.sin(root.n * 0.37 + index * index))
                x: 6 + index * 6; y: 42
                Repeater { model: bar.v > 0 ? Math.min(11, bar.v) : 0; Rectangle { y: 33 - index * 3; width: 5; height: 2; color: index > 8 ? "#ff3020" : index > 5 ? "#ffc020" : "#30d040" } }
            }
        }
    }
    Rectangle {
        x: 5; y: 105; width: 118; height: 19; color: root.face ? root.face.bg : "black"; border.color: "#14161e"; border.width: 1
        SmallText { face: root.face; x: 4; width: 110; anchors.verticalCenter: parent.verticalCenter; color: root.g
                    text: root.face ? root.face.media || root.face.notifText || (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    }
    Repeater {
        model: [["#   ##", "#  ###", "# ####", "#  ###", "#   ##"], ["##    ", "####  ", "######", "####  ", "##    "], ["## ## ", "## ## ", "## ## ", "## ## ", "## ## "], ["##### ", "##### ", "##### ", "##### ", "##### "], ["##   #", "###  #", "#### #", "###  #", "##   #"]]
        Rectangle {
            x: 5 + index * 24; y: 127; width: 22; height: 12; color: "#b8bccc"
            Rectangle { y: 11; width: 22; height: 1; color: "#50546a" } Rectangle { x: 21; width: 1; height: 12; color: "#50546a" }
            PixelArt { x: 8; y: 3; rows: modelData; color: "#20243a" }
        }
    }
    StatusRow { face: root.face; y: 144; color: "#d0d4e4" }
}
