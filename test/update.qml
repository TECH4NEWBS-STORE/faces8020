import QtQuick 2.6
import QtTest 1.0
import "old/Themes.js" as T
// A face that keeps running from the old version's folder while the package is replaced (see update.sh).
Item {
    id: root; width: 1056; height: 1000
    property string v: "OLD"
    property var picks: []
    property var s: ({ battery: 80, signal: 4, missed: 0, others: 2, media: "", time: new Date(2026, 11, 28, 10, 42) })
    Grid { columns: 8; spacing: 4; Repeater { model: root.picks; Loader { source: "file:///live/face/" + root.v + "/Face.qml"; onLoaded: { item.sample = root.s; item.previewTheme = modelData } } } }
    TestCase {
        name: "update"; when: windowShown
        function snap(n) { wait(700); var ok = false; root.grabToImage(function (r) { r.saveToFile("/out/" + n + ".png"); ok = true }); while (!ok) wait(50) }
        function there(f) { var x = new XMLHttpRequest(), r = ""; x.onreadystatechange = function () { r = x.responseText }; x.open("GET", "file://" + f); x.send(); wait(100); return r !== "" }
        function test_update() {
            picks = [T.PRESETS[13]]; snap("before")
            for (var i = 0; i < 100 && !there("/live/replaced"); i++) wait(50)
            verify(there("/live/replaced"))
            var all = T.PRESETS.filter(function (p) { return p.layout !== "dungeon" && p.layout !== "life" })
            picks = all; snap("stale")          // the old folder, now served by the new package
            picks = []; v = "NEW"; picks = all; snap("fresh")
        }
    }
}
