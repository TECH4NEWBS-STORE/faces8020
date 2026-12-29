import QtQuick 2.6
// Attract mode. The invaders shuffle while the screen is lit; the time is the high score.
Item {
    id: root
    property Item face
    property int tick: 0
    readonly property int shift: [0, 3, 6, 9, 12, 9, 6, 3][tick % 8]
    readonly property var crew: [
        { c: "#ff50a8", a: ["   ##   ", " ###### ", "## ## ##", "########", " # ## # ", "#      #"], b: ["   ##   ", " ###### ", "## ## ##", "########", "  #  #  ", " # ## # "] },
        { c: "#20e0ff", a: ["#  ##  #", "# #### #", "### ## #", "########", "  ####  ", " #    # "], b: ["   ##   ", "  ####  ", "### ## #", "########", "# #### #", "  #  #  "] },
        { c: "#ffd800", a: [" ##  ## ", "  ####  ", " # ## # ", "########", "# #### #", "   ##   "], b: ["##    ##", "  ####  ", " # ## # ", "########", " ###### ", "  #  #  "] }
    ]
    Timer { interval: 600; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.tick++ }

    SmallText { face: root.face; x: 6; width: 116; y: Math.round(11 - height / 2); text: "HI-SCORE" + (root.face && root.face.ampm ? " " + root.face.ampm : ""); color: root.face ? root.face.accent : "green" }
    FitText {
        x: 64 - width / 2; y: 32 - height / 2
        text: root.face ? root.face.hh + ":" + root.face.mm : ""
        measure: "88:88"; maxHeight: root.face && root.face.clockDef.step === 8 ? 26 : 20
        maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 60 : root.face.t.size === "m" ? 90 : 121
        step: root.face ? root.face.clockDef.step : 1
        color: root.face ? root.face.fg : "white"; family: root.face ? root.face.clockFont : ""
    }
    Repeater {
        model: 12
        PixelArt {
            readonly property var who: root.crew[Math.floor(index / 4)]
            px: 2; color: who.c; rows: root.tick % 2 ? who.b : who.a
            x: 12 + (index % 4) * 25 + root.shift; y: 50 + Math.floor(index / 4) * 17
        }
    }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(111 - height / 2); color: root.face ? root.face.fg : "white"
                text: !root.face ? "" : root.face.notifText || root.face.media || root.face.dateText }
    Rectangle { x: ship.x + 8; y: 119 - (root.tick % 2) * 4; width: 2; height: 4; color: "white"; visible: !!root.face && root.face.lit }
    PixelArt { id: ship; px: 2; x: 52 + root.shift; y: 126; color: root.face ? root.face.accent : "green"; rows: ["    #    ", "   ###   ", " ####### ", "#########"] }
    Rectangle { x: 4; y: 138; width: 120; height: 1; color: root.face ? root.face.accent : "green" }
    StatusRow { face: root.face; y: 144 }
}
