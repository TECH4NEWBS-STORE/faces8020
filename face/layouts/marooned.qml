import QtQuick 2.6
import "Island.js" as I
import "Nerd.js" as N
// A shipwrecked sailor on a very small island. He dances when there is music, sleeps at night and is otherwise busy.
Item {
    id: root
    property Item face
    property int n: 0
    property int f: 0
    property string act: ""
    readonly property var test: face && face.sample && face.sample.act ? face.sample : null
    function facts() {
        var d = face.now, m = d.getMonth() + 1, day = d.getDate()
        return { act: act, f: f, n: n, hour: d.getHours() + d.getMinutes() / 60, moon: N.moon(d), battery: face.battery, charging: face.charging, music: face.media !== "", waiting: face.missed + face.others,
                 hat: m === 12 && day >= 24 && day <= 26, fireworks: (m === 12 && day === 31) || (m === 1 && day === 1) }
    }
    function look() { back.requestPaint(); scene.requestPaint() }
    function next() { n++; f = 0; act = I.choose(n, facts()); scene.requestPaint() }
    function begin() {
        if (!face) return
        var x = face.sample
        if (x && x.act) { act = x.act; f = x.f; n = x.n || 0 } else { n = face.now.getHours() * 60 + face.now.getMinutes(); next(); f = 20 }
        look()
    }
    onFaceChanged: begin()
    Connections {
        target: root.face; ignoreUnknownSignals: true
        onSampleChanged: root.begin()
        onMediaChanged: root.next()         // music starts or stops: react at once
        onNowChanged: root.look()
    }
    Timer {
        interval: 200; repeat: true; running: !!root.face && root.face.lit && !root.test
        onTriggered: { root.f++; if (root.f >= I.LENGTH[root.act]) root.next(); else scene.requestPaint() }
    }
    Canvas { id: back; anchors.fill: parent; onPaint: if (root.face) I.paintBack(getContext("2d"), root.facts()) }
    Canvas { id: scene; anchors.fill: parent; onPaint: { var c = getContext("2d"); c.clearRect(0, 0, 128, 160); if (root.face && root.act) I.paint(c, root.facts()) } }
    StatusRow { face: root.face; y: 4 }
    Clock { face: root.face; cy: 31; maxH: 27 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(52 - height / 2); text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round((root.face && root.face.media ? 133 : 146) - height / 2); text: root.face ? root.face.notifText : ""; visible: text !== "" && root.act !== "swim" }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(150 - height / 2); color: "#ffe050"; text: root.face ? root.face.media : "" }
}
