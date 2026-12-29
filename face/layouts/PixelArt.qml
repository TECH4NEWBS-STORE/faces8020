import QtQuick 2.6
// Draws rows of text as pixels: anything but a space is lit. Neighbors share one rectangle.
Item {
    id: root
    property var rows: []
    property color color: "white"
    property int px: 1
    readonly property var runs: {
        var out = []
        for (var y = 0; y < rows.length; y++) {
            var r = rows[y], x = 0
            while (x < r.length) {
                if (r.charAt(x) === " ") { x++; continue }
                var s = x
                while (x < r.length && r.charAt(x) !== " ") x++
                out.push([s, y, x - s])
            }
        }
        return out
    }
    width: rows.length ? rows[0].length * px : 0
    height: rows.length * px
    Repeater {
        model: root.runs
        Rectangle { x: modelData[0] * root.px; y: modelData[1] * root.px; width: modelData[2] * root.px; height: root.px; color: root.color }
    }
}
