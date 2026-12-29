import QtQuick 2.0
import QtTest 1.0
import Nemo.Configuration 1.0
import "app/qml/Themes.js" as T
import "app/qml/components"
Item {
    id: root
    width: 480; height: 640
    Rectangle { anchors.fill: parent; color: "#102030" }
    Loader { id: app; anchors.fill: parent; active: false; source: "app/qml/harbour-faces8020.qml" }
    TestCase {
        name: "flow"; when: windowShown
        property int shot: 0
        function snap(n) {
            wait(180); var ok = false
            root.grabToImage(function (r) { r.saveToFile("/out/app" + (++shot) + "-" + n + ".png"); ok = true })
            tryCompare({ get v() { return ok } }, "v", true, 5000)
        }
        function cur() { return app.item.pageStack.currentPage }
        function view() { return Dconf.db[T.VIEW_KEY] }
        function active() { return JSON.parse(Dconf.db[T.KEY]) }
        function test_flow() {
            // an older version of the face was in use: it moves to this version's folder
            Dconf.set(T.VIEW_KEY, T.OUR_PREFIX + "face/0.0.1/Face.qml"); Dconf.set(T.KEY, JSON.stringify(T.complete(T.PRESETS[1])))
            app.active = true; wait(400)
            app.item.closeAfter = 1000000; app.item.checkVersion(); wait(200); verify(!app.item.outdated)
            app.item.compareVersion('var VERSION = "99.0"'); verify(app.item.outdated); verify(findChild(app.item, "outdated").visible); snap("updated"); app.item.outdated = false
            compare(view(), Faces.facePath)
            compare(cur().face.id, "minimal")
            keyClick(Qt.Key_Left); compare(cur().face.id, "breadbin"); snap("home")
            verify(!cur().inUse)
            keyClick(Qt.Key_Return); compare(active().id, "breadbin"); verify(cur().inUse); snap("used")
            keyClick(Qt.Key_5); snap("music"); keyClick(Qt.Key_5); snap("call"); keyClick(Qt.Key_5)
            keyClick(Qt.Key_Left); compare(cur().face.id, "stock"); snap("original")
            keyClick(Qt.Key_0); compare(cur().title, "Faces")
            keyClick(Qt.Key_Return); compare(view(), T.STOCK_VIEW); compare(Faces.activeId, "stock")
            keyClick(Qt.Key_Right)
            // name, hints and preview keep clear of each other, however short the page is
            var h = [640, 600, 560, 500]
            for (var n = 0; n < h.length; n++) {
                app.anchors.fill = undefined; app.width = 480; app.height = h[n]; wait(100)
                var p = findChild(cur(), "preview"), t = findChild(cur(), "name"), u = findChild(cur(), "hint")
                verify(p.y >= 0 && p.y + p.height <= t.y, h[n] + ": preview over name")
                verify(t.y + t.height <= u.y, h[n] + ": name over hint")
                verify(u.y + u.height <= cur().height && cur().height <= h[n], h[n] + ": hint off the page")
                if (h[n] === 560) snap("short")
            }
            app.height = 640
            // customise: a built-in face becomes a copy
            keyClick(Qt.Key_0); wait(500); compare(cur().title, "Customize"); snap("customise")
            keyClick(Qt.Key_Right); compare(cur().face.name, "My Breadbin"); compare(cur().face.layout, "flip")
            compare(Faces.mine.length, 1); compare(T.PRESETS[0].layout, "terminal")
            keyClick(Qt.Key_Down); keyClick(Qt.Key_Down); keyClick(Qt.Key_Down); keyClick(Qt.Key_Left)
            compare(Faces.mine[0].fg, "#20e0ff"); keyClick(Qt.Key_Right); snap("customise-colour")
            compare(Faces.mine.length, 1)
            keyClick(Qt.Key_Up); keyClick(Qt.Key_Up); keyClick(Qt.Key_Up); keyClick(Qt.Key_Up); keyClick(Qt.Key_Up)
            keyClick(Qt.Key_Return); compare(view(), Faces.facePath); compare(active().name, "My Breadbin")
            // changing the face in use changes the front screen too
            keyClick(Qt.Key_1); keyClick(Qt.Key_Right); compare(active().layout, "analog")
            keyClick(Qt.Key_Escape); wait(700); compare(cur().title, "Faces"); compare(cur().face.name, "My Breadbin"); snap("mine")
            // delete needs OK twice and falls back to the original
            keyClick(Qt.Key_0); wait(500); keyClick(Qt.Key_Up); keyClick(Qt.Key_Return); compare(Faces.mine.length, 1); snap("delete")
            keyClick(Qt.Key_Return); wait(600); compare(Faces.mine.length, 0); compare(view(), T.STOCK_VIEW); compare(cur().face.id, "stock")
            for (var i = 0; i < Faces.all.length; i++) keyClick(Qt.Key_Right)
            compare(cur().face.id, "stock")
            keyClick(Qt.Key_NumberSign); compare(cur().current, 5); keyClick(Qt.Key_Asterisk); keyClick(Qt.Key_Asterisk); compare(cur().current, Faces.all.length - 5)
        }
    }
}
