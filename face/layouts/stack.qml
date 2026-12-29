import QtQuick 2.6
// Hours over minutes, as big as they go.
Item {
    id: root
    property Item face
    readonly property bool busy: !!face && (face.media !== "" || face.notifText !== "")
    StatusRow { face: root.face }
    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 20
        Repeater {
            model: 2
            Item {
                width: 128; height: 53
                FitText {
                    anchors.centerIn: parent
                    text: !root.face ? "" : index === 0 ? root.face.hh : root.face.mm
                    measure: "88"
                    maxWidth: 112; maxHeight: !root.face ? 1 : root.face.t.size === "s" ? 34 : root.face.t.size === "m" ? 41 : 48
                    step: root.face ? root.face.clockDef.step : 1
                    color: !root.face ? "white" : index === 0 ? root.face.fg : root.face.accent
                    family: root.face ? root.face.clockFont : ""
                }
            }
        }
    }
    SmallText {
        face: root.face; x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 6
        text: !root.face ? "" : root.face.notifText || root.face.media
              || root.face.dateText + (root.face.ampm ? "  " + root.face.ampm : "")
    }
}
