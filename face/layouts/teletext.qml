import QtQuick 2.6
import "../Themes.js" as T
// Page 100: everything that is going on, in seven colors.
Item {
    id: root
    property Item face
    Seconds { id: s; face: root.face }
    readonly property alias tick: s.now
    readonly property int row: face && face.textDef.step === 8 ? 12 : 14
    SmallText { face: root.face; x: 3; width: 60; y: Math.round(9 - height / 2); align: Text.AlignLeft; color: "#ffffff"; text: "P100" }
    SmallText { face: root.face; x: 63; width: 62; y: Math.round(9 - height / 2); align: Text.AlignRight; color: "#ffff00"; text: root.face ? root.face.hh + ":" + root.face.mm + "/" + T.two(s.now.getSeconds()) : "" }
    Rectangle { y: 18; width: 128; height: 38; color: "#0000ff" }
    Repeater { model: 16; Rectangle { x: index * 8; y: 56; width: 6; height: 4; color: ["#ff0000", "#ffff00", "#00ff00", "#00ffff"][index % 4] } }
    Clock { face: root.face; cy: 37; maxH: 32; color: "#ffff00" }
    Column {
        x: 4; y: 64
        Repeater {
            model: !root.face ? [] : [["Date", root.face.dateText.replace(/^[^\d\s]+, |^[^\d\s]+ (?=\d+ )/, "") + (root.face.ampm ? " " + root.face.ampm : ""), "#ffffff"],
                                      ["Calls", root.face.t.notif ? "" + root.face.missed : "", "#00ffff"], ["News", root.face.t.notif ? "" + root.face.others : "", "#00ff00"],
                                      ["Power", root.face.t.batt === "none" || root.face.battery < 0 ? "" : root.face.battery + "%" + (root.face.charging ? "+" : ""), root.face.battery <= 15 && !root.face.charging ? "#ff0000" : "#ff80ff"],
                                      ["Signal", !root.face.t.signal ? "" : root.face.bars < 0 ? "none" : root.face.bars + "/5", "#ffff00"]].filter(function (r) { return r[1].trim() !== "" })
            Item {
                width: 120; height: root.row
                SmallText { id: l; face: root.face; width: 50; anchors.verticalCenter: parent.verticalCenter; align: Text.AlignLeft; color: modelData[2]; text: modelData[0] }
                Text { id: v; anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter; text: modelData[1]; color: "#ffffff"; font.family: root.face ? root.face.textFont : ""; font.pixelSize: root.face ? root.face.small : 12; renderType: Text.NativeRendering }
                Repeater { model: Math.max(0, Math.floor((120 - 52 - v.width - 4) / 5)); Rectangle { x: 52 + index * 5; y: Math.round(root.row / 2) + 2; width: 1; height: 1; color: modelData2; property color modelData2: "#a0a0a0" } }
            }
        }
    }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(143 - height / 2); color: "#00ffff"; visible: text !== ""; text: root.face ? root.face.media : "" }
    Repeater { model: ["#ff0000", "#00ff00", "#ffff00", "#00ffff"]; Rectangle { x: index * 32; y: 154; width: 30; height: 6; color: modelData } }
}
