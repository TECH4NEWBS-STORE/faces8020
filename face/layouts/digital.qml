import QtQuick 2.6
Item {
    id: root
    property Item face
    readonly property bool low: !!face && (face.t.pattern === "sunset" || face.t.pattern === "stripes")
    Repeater {      // keeps the text readable in the rain
        model: root.face && root.face.t.pattern === "rain" ? [[0, 44], [48, root.face.ampm ? 58 : 48], [info.y - 3, info.height > 0 ? info.height + 6 : 0]] : []
        Rectangle { y: modelData[0]; width: 128; height: modelData[1]; color: root.face.bg; opacity: 0.75 }
    }
    StatusRow { face: root.face }
    SmallText { face: root.face; x: 6; width: 116; y: 27; text: !root.face ? "" : (root.face.dateText + (root.low && root.face.ampm ? "  " + root.face.ampm : "")).trim(); color: root.face ? root.face.accent : "white" }
    Item {
        y: 44; width: 128; height: root.low ? 50 : 62
        FitText {
            id: clock
            anchors.centerIn: parent
            text: root.face ? root.face.hh + ":" + root.face.mm : ""
            measure: "88:88"
            maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 70 : root.face.t.size === "m" ? 94 : 120
            maxHeight: 44
            step: root.face ? root.face.clockDef.step : 1
            color: root.face ? root.face.fg : "white"
            family: root.face ? root.face.clockFont : ""
        }
        SmallText { face: root.face; anchors.top: clock.bottom; anchors.topMargin: -Math.max(0, (clock.height - clock.font.pixelSize) / 2)
                    text: root.face && !root.low ? root.face.ampm : ""; color: root.face ? root.face.accent : "white" }
    }
    Rectangle {     // keeps the text readable on the sunset
        anchors.fill: info; anchors.margins: -2
        visible: !!root.face && root.face.t.pattern === "sunset" && info.height > 0
        color: root.face ? root.face.bg : "black"; opacity: 0.75
    }
    InfoLines { id: info; face: root.face; x: 6; anchors.bottom: parent.bottom
                anchors.bottomMargin: !root.face ? 0 : root.face.t.pattern === "stripes" ? 24 : 6 }
}
