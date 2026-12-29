import QtQuick 2.6
import "../Themes.js" as T
// The most famous crash of the 16-bit years. The error number is the date and time.
Item {
    id: root
    property Item face
    property bool on: true
    Timer { interval: 900; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.on = !root.on }
    Rectangle {
        x: 2; y: 2; width: 124; height: 58; color: "transparent"
        border.width: 4; border.color: root.on && root.face ? root.face.accent : "transparent"
        Column {
            x: 7; width: 110; anchors.verticalCenter: parent.verticalCenter
            SmallText { face: root.face; text: "Software Failure."; color: root.face ? root.face.accent : "red" }
            SmallText { face: root.face; text: "Guru Meditation"; color: root.face ? root.face.accent : "red" }
            SmallText { face: root.face; color: root.face ? root.face.accent : "red"
                        text: !root.face ? "" : "#" + T.two(root.face.now.getMonth() + 1) + T.two(root.face.now.getDate()) + "." + T.two(root.face.hour) + root.face.mm }
        }
    }
    FitText {
        x: 64 - width / 2; y: 83 - height / 2
        text: root.face ? root.face.hh + ":" + root.face.mm : ""
        measure: "88:88"; maxHeight: 36
        maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 62 : root.face.t.size === "m" ? 92 : 120
        step: root.face ? root.face.clockDef.step : 1
        color: root.face ? root.face.fg : "white"; family: root.face ? root.face.clockFont : ""
    }
    Column {
        x: 6; y: 104; width: 116
        spacing: root.face && root.face.textDef.step === 8 ? 4 : 0
        SmallText { face: root.face; text: !root.face ? "" : root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
        SmallText { face: root.face; text: root.face ? root.face.notifText : ""; color: root.face ? root.face.accent : "red" }
    }
    StatusRow { face: root.face; y: 144 }
}
