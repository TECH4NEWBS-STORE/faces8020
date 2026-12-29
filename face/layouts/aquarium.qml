import QtQuick 2.6
// A fish tank. One fish for every notification on top of the two that live here; the water is the battery.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property int fish: face ? 2 + Math.min(7, face.missed + face.others) : 2
    readonly property int surface: face && face.battery >= 0 ? 20 + Math.round((100 - face.battery) * 0.5) : 20
    Timer { interval: 100; repeat: true; running: !!root.face && root.face.lit; onTriggered: { root.n = (root.n + 1) % 1000000; tank.requestPaint() } }
    onFishChanged: tank.requestPaint()
    onSurfaceChanged: tank.requestPaint()
    Canvas {
        id: tank
        anchors.fill: parent
        onPaint: {
            var c = getContext("2d"), t = root.n, i, j, y
            c.clearRect(0, 0, 128, 160)
            for (i = 0; i < 8; i++) { c.fillStyle = ["#2090d0", "#1c84c4", "#1878b8", "#146cac", "#1060a0", "#0c5494", "#084888", "#043c7c"][i]; y = root.surface + i * (138 - root.surface) / 8; c.fillRect(0, Math.floor(y), 128, Math.ceil((138 - root.surface) / 8) + 1) }
            c.fillStyle = "#b0e8ff"; for (i = 0; i < 32; i++) c.fillRect(i * 4, root.surface + Math.round(1.2 * Math.sin(i * 0.7 + t * 0.15)), 4, 1)
            c.fillStyle = "#e0c080"; c.fillRect(0, 136, 128, 24); c.fillStyle = "#c0a060"; for (i = 0; i < 30; i++) c.fillRect((i * 41) % 128, 137 + (i * 7) % 5, 2, 1)
            for (j = 0; j < 5; j++) for (i = 0; i < 9 + j % 3 * 3; i++) { c.fillStyle = j % 2 ? "#30a050" : "#208040"; c.fillRect([8, 15, 104, 112, 119][j] + Math.round(i * 0.22 * Math.sin(t * 0.06 + i * 0.4 + j)), 134 - i * 3, 3, 4) }
            c.fillStyle = "#d8f4ff"; for (i = 0; i < 7; i++) { y = 134 - (t * (0.8 + i % 3 * 0.3) + i * 23) % 116; if (y > root.surface + 3) c.fillRect(Math.round(30 + i * 12 + 2 * Math.sin(y * 0.2)), Math.round(y), 1 + i % 2, 1 + i % 2) }
            for (i = 0; i < root.fish; i++) {
                var span = 150, sp = 0.5 + (i * 7 % 5) * 0.17, p = (t * sp + i * 67) % (2 * span), left = p >= span, x = (left ? 2 * span - p : p) - 11
                y = 84 + (i * 23) % 44 + 2 * Math.sin(t * 0.08 + i); if (i % 3 === 1 && root.surface < 32) y = 36 + i
                var col = root.face && i >= 2 && i - 2 < root.face.missed ? "#ff3030" : ["#ff9020", "#ffe040", "#ff70c0", "#80ff90", "#c090ff", "#ffffff"][i % 6]
                var rows = t % 6 < 3 ? ["   ##    ", "  ##### #", " ########", "######## ", " ########", "  ##### #"] : ["   ##    ", "  #####  ", " ####### ", "#########", " ####### ", "  #####  "]
                for (j = 0; j < 6; j++) for (var k = 0; k < 9; k++) if (rows[j].charAt(k) === "#") { c.fillStyle = j === 2 && k === 2 ? "#101820" : k === 5 && i % 2 ? "#ffffff" : col; c.fillRect(Math.round(x) + (left ? k : 8 - k) * 2, Math.round(y) + j * 2, 2, 2) }
            }
        }
    }
    StatusRow { face: root.face; y: 5 }
    Clock { face: root.face; cy: 62; maxH: 32 }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(149 - height / 2); color: "#402810"; text: root.face ? root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() : "" }
}
