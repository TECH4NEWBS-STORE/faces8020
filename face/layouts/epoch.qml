import QtQuick 2.6
import "Nerd.js" as N
// Time the way the machine keeps it: seconds since 1970, and the days left until 32 bits run out.
Item {
    id: root
    property Item face
    Seconds { id: s; face: root.face }
    readonly property int unix: Math.floor(s.now.getTime() / 1000)
    readonly property alias tick: s.now
    readonly property color a: face ? face.accent : "orange"
    readonly property int gap: face && face.textDef.step === 8 ? 8 : Math.min(0, Math.floor((53 - 3 * doom.height) / 2))
    StatusRow { face: root.face; y: 5 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(24 - height / 2); align: Text.AlignLeft; color: root.a; text: "$ date +%s" }
    FitText { x: 6; y: Math.round(42 - height / 2); text: "" + root.unix; maxWidth: 116; maxHeight: 24
              step: root.face ? root.face.clockDef.step : 1; color: root.face ? root.face.fg : "white"; family: root.face ? root.face.clockFont : "" }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(60 - height / 2); align: Text.AlignLeft; color: root.a; text: "0x" + root.unix.toString(16).toUpperCase() }
    Clock { face: root.face; cy: 86; maxH: 24 }
    Column {
        x: 6; y: 105; width: 116; spacing: root.gap
        SmallText { face: root.face; align: Text.AlignLeft; visible: text !== ""
                    text: !root.face || root.face.t.date === "none" ? "" : "wk " + N.isoWeek(root.face.now) + " day " + N.dayOfYear(root.face.now) }
        SmallText { id: doom; face: root.face; align: Text.AlignLeft; color: root.a; text: "Y2038 in " + N.daysTo2038(s.now) + "d" }
        SmallText { face: root.face; align: Text.AlignLeft; text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
    }
}
