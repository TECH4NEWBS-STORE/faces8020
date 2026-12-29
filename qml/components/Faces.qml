pragma Singleton
import QtQuick 2.0
import Nemo.Configuration 1.0
import "../Themes.js" as T
import "../Version.js" as V

// The faces: Commodore's own, ours, and the user's. Everything is kept in dconf, which the
// outer display reads directly, so a change shows up there at once.
QtObject {
    id: root

    readonly property string version: V.VERSION
    readonly property string facePath: T.OUR_PREFIX + "face/" + V.VERSION + "/Face.qml"
    readonly property bool ours: String(view.value || "").indexOf(T.OUR_PREFIX) === 0
    readonly property string activeId: ours ? T.parse(active.value).id : "stock"
    readonly property var mine: T.parseList(mineKey.value)
    readonly property var all: [{ id: "stock", name: qsTr("Original") }].concat(mine, T.PRESETS.map(T.complete))

    property ConfigurationValue view: ConfigurationValue { key: T.VIEW_KEY; defaultValue: "" }
    property ConfigurationValue active: ConfigurationValue { key: T.KEY; defaultValue: "" }
    property ConfigurationValue mineKey: ConfigurationValue { key: T.MINE_KEY; defaultValue: "[]" }

    function indexOf(id) {
        for (var i = 0; i < all.length; i++) if (all[i].id === id) return i
        return 0
    }
    function isMine(id) { return id.indexOf("mine-") === 0 }

    function use(face) {
        if (face.id === "stock") { view.value = T.STOCK_VIEW; return }
        active.value = JSON.stringify(face)
        view.value = facePath
    }

    // Saves a changed face. Changing one of the built-in faces makes a copy; returns the saved face.
    function save(face) {
        var f = T.complete(face), list = mine.slice(), i
        if (isMine(f.id)) {
            for (i = 0; i < list.length; i++) if (list[i].id === f.id) list[i] = f
        } else {
            var n = 1, base = qsTr("My %1").arg(f.name), name = base
            var taken = list.map(function (x) { return x.name })
            while (taken.indexOf(name) >= 0) name = base + " " + (++n)
            f.id = "mine-" + Date.now()
            f.name = name
            list.unshift(f)
        }
        mineKey.value = JSON.stringify(list)
        if (activeId === f.id) active.value = JSON.stringify(f)
        return f
    }
    // Deleting the face in use goes back to the original screen.
    function remove(id) {
        if (activeId === id) use(all[0])
        mineKey.value = JSON.stringify(mine.filter(function (x) { return x.id !== id }))
    }

    // Lipstick remembers QML files by path, so every version of the face has its own folder.
    function moveToThisVersion() {
        if (ours && view.value !== facePath) view.value = facePath
    }
}
