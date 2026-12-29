import QtQuick 2.0
import "../Themes.js" as T
import "../Version.js" as V

// The real face, drawn at its real 128 x 160 pixels and blown up; whole-number zooms stay pixel-sharp.
Item {
    id: root
    property var face: null
    property real zoom: 3
    property int mode: 0            // 0 plain, 1 music and notifications, 2 a call
    readonly property bool stock: !!face && face.id === "stock"
    readonly property bool failed: loader.status === Loader.Error
    readonly property var samples: [
        { battery: 80, signal: 4, missed: 0, others: 2, media: "" },
        { battery: 42, signal: 3, missed: 1, others: 3, media: "Rob Hubbard - Monty on the Run", charging: true },
        { battery: 80, signal: 4, missed: 0, others: 0, media: "" }
    ]
    width: 128 * zoom; height: 160 * zoom

    Rectangle { anchors.fill: parent; anchors.margins: -3; color: "black"; border.color: "#50ffffff"; border.width: 1 }
    Loader {
        id: loader
        source: !root.face ? "" : root.stock ? "file://" + T.STOCK_VIEW : Qt.resolvedUrl("../../face/" + V.VERSION + "/Face.qml")
        width: 128; height: 160
        transformOrigin: Item.TopLeft
        scale: root.zoom
        layer.enabled: true
        layer.smooth: root.zoom !== Math.round(root.zoom)
        layer.textureSize: Qt.size(128, 160)
        onLoaded: root.fill()
    }
    function fill() {
        var f = loader.item
        if (!f) return
        if (f.hasOwnProperty("previewTheme")) {
            f.previewTheme = root.face
            f.sample = samples[mode]
        }
        if (f.hasOwnProperty("lit")) f.lit = true
        if (f.hasOwnProperty("callerName")) f.callerName = "Ada Lovelace"
        if (f.hasOwnProperty("callerNumber")) f.callerNumber = "+1 555 010 0199"
        if (f.hasOwnProperty("ringing")) f.ringing = mode === 2
    }
    onFaceChanged: if (loader.status === Loader.Ready) fill()
    onModeChanged: fill()

    Text {
        anchors.centerIn: parent
        width: parent.width - 40
        visible: root.stock && root.failed
        text: qsTr("Commodore's\noriginal screen")
        color: "#eb0000"
        font.pixelSize: 32
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.Wrap
    }
}
