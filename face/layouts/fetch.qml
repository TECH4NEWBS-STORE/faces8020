import QtQuick 2.6
import "Nerd.js" as N
// The screenshot everybody posts: a penguin and the machine's vital signs. All of them are real.
Item {
    id: root
    property Item face
    readonly property var sys: face && face.sample && face.sample.sys ? face.sample.sys : live.item
    readonly property color c: face ? face.fg : "white"
    readonly property color a: face ? face.accent : "cyan"
    Loader { id: live; source: "../sources/System.qml"; onLoaded: item.lit = Qt.binding(function () { return !!root.face && root.face.lit }) }

    SmallText { face: root.face; x: 5; width: 118; y: Math.round(10 - height / 2); align: Text.AlignLeft; color: root.a; text: "callback:~$ fetch" }
    PixelArt { x: 6; y: 20; px: 2; color: "#e8ecf0"; rows: ["                  ", "                  ", "                  ", "      #    #      ", "     # #  # #     ", "      #    #      ", "                  ", "                  ", "      ######      ", "     ########     ", "    ##########    ", "    ##########    ", "    ##########    ", "    ##########    ", "     ########     ", "      ######      "] }
    PixelArt { x: 6; y: 20; px: 2; color: root.face && root.face.lightBg ? "#202428" : "#58606c"; rows: ["      ######      ", "     ########     ", "    ##########    ", "    ## #### ##    ", "    #   ##   #    ", "    ## #### ##    ", "    ##########    ", "   ############   ", "  ####      ####  ", " ####        #### ", " ###          ### ", "####          ####", "# ##          ## #", "  ##          ##  ", "   ##        ##   ", "    ##      ##    "] }
    PixelArt { x: 6; y: 20; px: 2; color: "#ffa000"; rows: ["", "", "", "", "", "      ######      ", "       ####       ", "", "", "", "", "", "", "", "  ####      ####  ", " ######    ###### "].map(function (r) { return r || "                  " }) }
    Column {
        x: 48; y: 16; width: 76
        spacing: root.face && root.face.textDef.step === 8 ? 8 : Math.min(-1, Math.floor((51 - 3 * first.height) / 2))
        SmallText { id: first; face: root.face; align: Text.AlignLeft; color: root.c; text: "Sailfish" }
        SmallText { face: root.face; align: Text.AlignLeft; color: root.c; text: root.sys && root.sys.kernel ? "krn " + root.sys.kernel : "" }
        SmallText { face: root.face; align: Text.AlignLeft; color: root.c; text: root.sys && root.sys.uptime >= 0 ? "up " + N.upText(root.sys.uptime) : "" }
    }
    Repeater { model: ["#ff2020", "#ffa000", "#ffd800", "#30e040", "#20e0ff", "#2080ff", "#a860ff", "#ffffff"]
               Rectangle { x: 6 + index * 14.5; y: 69; width: 13; height: 4; color: modelData } }
    Clock { face: root.face; cy: 92; maxH: 31 }
    Column {
        x: 6; y: 110; spacing: 3
        Repeater {
            model: !root.face ? [] : [["MEM", root.sys ? root.sys.mem : -1], ["BAT", root.face.t.batt === "none" ? -1 : root.face.battery]].filter(function (r) { return r[1] >= 0 })
            Item {
                width: 116; height: 11
                SmallText { face: root.face; width: 34; anchors.verticalCenter: parent.verticalCenter; align: Text.AlignLeft; text: modelData[0]; color: root.a }
                Repeater {
                    model: 13
                    Rectangle { x: 37 + index * 6; y: 1; width: 5; height: 9
                                readonly property bool on: index < Math.round(modelDataValue * 13 / 100)
                                property int modelDataValue: parent.value
                                color: on ? root.a : root.c; opacity: on ? 1 : 0.18 }
                }
                property int value: modelData[1]
            }
        }
    }
    SmallText { face: root.face; x: 5; width: 118; y: Math.round(149 - height / 2); align: Text.AlignLeft; color: root.c
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + " " + root.face.ampm).trim() }
}
