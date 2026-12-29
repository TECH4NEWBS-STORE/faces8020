import QtQuick 2.6
import "../Themes.js" as T
// "ten past / four"
Item {
    id: root
    property Item face
    readonly property var w: face ? T.words(face.now) : ["", ""]
    readonly property var list: w[0].split(" ").concat(w[1].split(" ")).filter(function (x) { return x !== "" })
    // "twenty five past eleven" needs four lines, "four o'clock" two
    readonly property int px: {
        if (!face) return 20
        if (face.textDef.step === 16) return list.length > 3 ? 16 : 32
        if (face.textDef.step === 8) return 16
        return Math.round((list.length > 3 ? 20 : list.length > 2 ? 27 : 30) * (face.t.size === "s" ? 0.7 : face.t.size === "m" ? 0.85 : 1))
    }
    StatusRow { face: root.face }
    Column {
        x: 8; width: 114
        y: 26
        SmallText { face: root.face; align: Text.AlignLeft; text: "it's"; color: root.face ? root.face.dim : "grey" }
        Repeater {
            model: root.list
            Item {
                readonly property bool isHour: root.w[1] === "o'clock" ? index === 0 : index === root.list.length - 1
                width: 114; height: Math.round(root.px * (root.face && root.face.textDef.step === 16 ? 0.88 : 1.08))
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: modelData
                    color: !root.face ? "white" : parent.isHour ? root.face.accent : root.face.fg
                    font.family: root.face ? root.face.textFont : ""
                    font.pixelSize: root.px
                    renderType: Text.NativeRendering
                }
            }
        }
    }
    SmallText { face: root.face; x: 8; width: 112; anchors.bottom: parent.bottom; anchors.bottomMargin: 6; align: Text.AlignLeft
                text: !root.face ? "" : root.face.notifText || root.face.media || root.face.dateText }
}
