import QtQuick 2.6
import "../Themes.js" as T
// A split-flap board. It rattles into place when the screen lights up; long lines turn page by page.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property int settle: 26
    readonly property string abc: "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789:-"
    readonly property var lines: {
        if (!face) return []
        var a = []
        if (face.dateText) a.push(face.dateText.replace(/,/g, "") + (face.ampm ? " " + face.ampm : ""))
        if (face.t.notif) { a.push(pair("CALLS", face.missed)); a.push(pair("NEW", face.others)) }
        if (face.media) a.push(face.media)
        else if (face.t.batt !== "none" && face.battery >= 0) a.push(pair("POWER", face.battery + "%"))
        return a.slice(0, 4)
    }
    function pair(a, b) { b = "" + b; while (a.length + b.length < 10) a += " "; return a + b }
    // ten letters of the line, whole words where they fit
    function page(s, p) {
        if (s.length <= 10) return s
        var out = [], cur = ""
        s.split(" ").forEach(function (w) {
            while (w.length > 10) { if (cur) { out.push(cur); cur = "" } out.push(w.substring(0, 10)); w = w.substring(10) }
            if (!cur) cur = w; else if (cur.length + 1 + w.length <= 10) cur += " " + w; else { out.push(cur); cur = w }
        })
        if (cur) out.push(cur)
        return out[p % out.length]
    }
    function flap(ch, i, step) { return step >= 4 + i * 2 || ch === " " || ch === "" ? ch : abc.charAt((step * 7 + i * 11) % abc.length) }
    readonly property int pageStep: n % 40
    readonly property int pageNo: Math.floor(n / 40)
    Connections { target: root.face; ignoreUnknownSignals: true; onLitChanged: if (root.face.lit) root.n = 0 }
    Timer { interval: 80; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = root.n + 1 }
    StatusRow { face: root.face; y: 5 }
    Repeater {
        model: 5
        Rectangle {
            x: [3, 29, 55, 73, 99][index]; y: 20; width: index === 2 ? 18 : 26; height: 40; color: index === 2 ? "transparent" : "#101214"; border.width: index === 2 ? 0 : 1; border.color: "#404448"
            FitText { x: Math.round((parent.width - width) / 2); y: Math.round((40 - height) / 2); maxWidth: 24; maxHeight: 34 * (!root.face || root.face.t.size === "l" ? 1 : root.face.t.size === "m" ? 0.8 : 0.6)
                      measure: "8"; step: root.face ? root.face.clockDef.step : 1; family: root.face ? root.face.clockFont : ""; color: root.face ? root.face.accent : "yellow"
                      readonly property string code: root.face ? T.two(parseInt(root.face.hh, 10)) + ":" + root.face.mm : "00:00"
                      text: index === 2 ? ":" : root.n < 6 + index * 2 && root.face && !root.face.sample ? "" + (root.n * 3 + index * 7) % 10 : code.charAt(index) }
            Rectangle { y: 19; width: parent.width; height: 2; color: root.face ? root.face.bg : "black"; visible: index !== 2; opacity: 0.8 }
        }
    }
    Repeater {
        model: root.lines
        Row {
            id: line
            readonly property bool paged: modelData.length > 10
            readonly property string shown: root.page(modelData.toUpperCase(), root.pageNo)
            readonly property int step: root.face && root.face.sample ? 1000 : paged ? root.pageStep : root.n
            x: 4; y: 66 + index * 23; spacing: 1
            Repeater {
                model: 10
                Rectangle {
                    width: 11; height: 20; color: "#101214"
                    Text { anchors.centerIn: parent; text: root.flap(line.shown.charAt(index), index, line.step); color: root.face ? root.face.fg : "white"; font.family: root.face ? root.face.textFont : ""
                           font.pixelSize: root.face ? (root.face.textDef.step > 1 ? root.face.small : Math.min(13, root.face.small)) : 12; renderType: Text.NativeRendering }
                    Rectangle { y: 10; width: 11; height: 1; color: root.face ? root.face.bg : "black"; opacity: 0.8 }
                }
            }
        }
    }
}
