import QtQuick 2.6
import "Dungeon.js" as D
// A roguelike that plays itself. Hit points are the battery, monsters are what is waiting for you:
// D for a missed call, k for anything else. All quiet: gold.
Item {
    id: root
    property Item face
    property int n: 0
    property int depth: 1
    property var level: null
    property var view: []
    readonly property string things: !face ? "" : (("DD".substring(0, face.missed) + "kkkk".substring(0, face.others)) || "$$$")
    readonly property bool weak: !!face && face.battery >= 0 && face.battery <= 15 && !face.charging
    function dig() {
        level = D.level(depth * 97 + face.now.getDate() * 31 + face.now.getHours(), things)
        D.look(level)
        view = D.view(level)
    }
    onThingsChanged: if (face) dig()
    Timer {
        interval: 350; repeat: true; running: !!root.face && root.face.lit
        onTriggered: { root.n++; if (!root.level) return; if (D.turn(root.level)) root.view = D.view(root.level); else { root.depth = root.depth % 99 + 1; root.dig() } }
    }
    FontLoader { id: cells; source: "../fonts/PressStart2P.ttf" }
    SmallText { face: root.face; x: 5; width: 94; y: Math.round(10 - height / 2); align: Text.AlignLeft; color: root.weak ? "#ff2020" : root.face ? root.face.accent : "white"
                text: !root.face ? "" : root.face.t.batt === "none" || root.face.battery < 0 ? "Dlvl:" + root.depth : "HP:" + root.face.battery + (root.face.charging ? "+" : "") + " Dl:" + root.depth }
    Bars { face: root.face; x: 104; y: 5 }
    Repeater {
        model: D.W * D.H
        Text {
            readonly property string c: root.view[index] || " "
            x: (index % D.W) * 8; y: 20 + Math.floor(index / D.W) * 8; width: 8; height: 8
            text: c; visible: c !== " "
            font.family: cells.name; font.pixelSize: 8; renderType: Text.NativeRendering
            color: c === "D" ? "#ff2020" : c === "k" ? "#30e040" : c === "$" ? "#ffd800" : c === "+" ? "#ffa000" : root.face ? root.face.fg : "white"
            opacity: ".#".indexOf(c) >= 0 ? 0.45 : "-|".indexOf(c) >= 0 ? 0.7 : 1
        }
    }
    Clock { face: root.face; cy: 112; maxH: 30 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(145 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
