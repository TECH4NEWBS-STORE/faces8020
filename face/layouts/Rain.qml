import QtQuick 2.6
// Falling half-width katakana on an 8 x 16 grid. Moves only while the screen is lit.
Item {
    id: root
    objectName: "rain"
    property Item face
    property int tick: 30
    FontLoader { id: glyphs; source: "../fonts/Rain.ttf" }
    Timer { interval: 110; repeat: true; running: root.visible && !!root.face && root.face.lit; onTriggered: root.tick = (root.tick + 1) % 100000 }
    Repeater {
        model: 160
        Text {
            readonly property int col: index % 16
            readonly property int row: Math.floor(index / 16)
            readonly property int seed: (col * 73 + col * col * 31) % 97
            readonly property int cycle: 15 + seed % 9
            // how many rows the drop in this column is past this cell
            readonly property int past: ((Math.floor(root.tick / (1 + seed % 2)) + seed - row) % cycle + cycle) % cycle
            x: col * 8; y: row * 16
            visible: past < 8
            opacity: past === 0 ? 1 : 0.85 - past * 0.1
            text: String.fromCharCode(0xff66 + (index * 37 + seed + (past < 2 ? root.tick * 7 : 0)) % 56)
            color: !root.face ? "green" : past === 0 ? Qt.lighter(root.face.fg, 1.5) : root.face.accent
            font.family: glyphs.name; font.pixelSize: 16
            renderType: Text.NativeRendering
        }
    }
}
