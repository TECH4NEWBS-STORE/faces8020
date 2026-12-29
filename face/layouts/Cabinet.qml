import QtQuick 2.6
import "Cabinet.js" as G
import "Nerd.js" as N
// Runs one of the games in Cabinet.js while the screen is lit.
Canvas {
    id: root
    property Item face
    property string game
    property int n: 0
    property var s: null
    function facts() {
        var d = face.now
        return { hour: d.getHours(), minute: d.getMinutes(), day: d.getFullYear() * 366 % 9999 + N.dayOfYear(d), battery: face.battery, waiting: face.missed + face.others }
    }
    function begin() {
        if (!face) return
        var o = facts()
        s = G.start(game, o)
        for (var i = 0; i < (face.sample && face.sample.n || 80); i++) G.tick(game, s, o)      // already under way
        requestPaint()
    }
    anchors.fill: parent
    onFaceChanged: begin()
    Connections { target: root.face; ignoreUnknownSignals: true; onSampleChanged: root.begin(); onNowChanged: root.requestPaint(); onOthersChanged: root.requestPaint(); onMissedChanged: root.requestPaint() }
    Timer { interval: 100; repeat: true; running: !!root.s && !!root.face && root.face.lit; onTriggered: { G.tick(root.game, root.s, root.facts()); root.n++; root.requestPaint() } }
    onPaint: { var c = getContext("2d"); c.clearRect(0, 0, width, height); if (s && face) G.paint(game, c, s, facts()) }
}
