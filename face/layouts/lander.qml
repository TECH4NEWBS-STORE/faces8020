import QtQuick 2.6
import "Dungeon.js" as D
// One moon landing a minute, touching down on the 55th second.
Item {
    id: root
    property Item face
    property date t: new Date()
    readonly property real sec: face && face.sample ? (face.sample.sec || 34) : t.getSeconds() + t.getMilliseconds() / 1000
    readonly property real togo: Math.max(0, 1 - sec / 55)
    readonly property bool down: togo === 0
    readonly property color c: face ? face.fg : "white"
    readonly property color a: face ? face.accent : "green"
    readonly property var land: {
        var r = D.rng((face ? face.now.getHours() * 60 + face.now.getMinutes() : 1) + 5), h = 8, o = []
        for (var i = 0; i < 32; i++) { o.push(h); h = Math.max(3, Math.min(20, h + r(9) - 4)) }
        var pad = 5 + r(20); for (i = 0; i < 6; i++) o[pad + i] = o[pad]
        return { h: o, pad: pad }
    }
    Timer { interval: 100; repeat: true; triggeredOnStart: true; running: !!root.face && root.face.lit; onTriggered: root.t = new Date() }
    StatusRow { face: root.face; y: 5 }
    Item {
        y: 19; width: 128; height: 78; clip: true
        Repeater { model: 22; Rectangle { x: (index * 47 + 13) % 128; y: (index * 29 + 5) % 52; width: 1; height: 1; color: root.c; opacity: 0.3 + (index % 3) * 0.25 } }
        Repeater { model: 32; Rectangle { x: index * 4; y: 78 - root.land.h[index]; width: 4; height: 20; color: "#707478"
                   Rectangle { width: 4; height: 1; color: "#d0d4d8" } } }
        Rectangle { x: root.land.pad * 4; y: 78 - root.land.h[root.land.pad]; width: 24; height: 2; color: root.a }
        Item {
            readonly property real drift: root.togo * root.togo
            x: Math.round(root.land.pad * 4 + 5 + (root.land.pad > 14 ? -62 : 62) * drift + 4 * Math.sin(root.sec / 3) * root.togo)
            y: Math.round((78 - root.land.h[root.land.pad] - 11) * (1 - root.togo) + 2 * root.togo)
            rotation: root.down ? 0 : 9 * Math.sin(root.sec / 3 + 1) * root.togo
            width: 13; height: 11
            PixelArt { rows: ["    #####    ", "   #     #   ", "   # ### #   ", "   # ### #   ", "    #####    ", "  #########  ", "  #########  ", "  #  ###  #  ", " #         # ", " #         # ", "###       ###"]; color: root.c }
            Rectangle { x: 5; y: 8; width: 3; height: root.down ? 0 : 3 + Math.floor(root.sec * 10) % 3 * 2; color: "#ffa000" }
        }
    }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(104 - height / 2); color: root.a
                text: root.down ? "The Eagle has landed" : "ALT " + Math.round(500 * root.togo * (2 - root.togo)) + " T-" + Math.ceil(55 - root.sec) }
    Clock { face: root.face; cy: 125; maxH: 25 }
    InfoText { face: root.face; cy: 149 }
}
