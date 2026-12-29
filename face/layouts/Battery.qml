import QtQuick 2.6
// Battery in the style the face asks for.
Row {
    id: root
    property Item face
    property color color: face ? face.fg : "white"
    readonly property string kind: face ? face.t.batt : "none"
    readonly property int level: face ? face.battery : -1
    readonly property color warn: level >= 0 && level <= 15 && !(face && face.charging) ? "#ff2020" : color
    spacing: 3
    visible: kind !== "none"
    height: 11

    Text {
        visible: root.kind === "both" || root.kind === "percent"
        anchors.verticalCenter: parent.verticalCenter
        text: (root.face && root.face.charging && root.kind === "percent" ? "+" : "") + (root.level < 0 ? "--" : root.level + "%")
        color: root.warn
        font.family: root.face ? root.face.textFont : ""
        font.pixelSize: root.face ? Math.min(root.face.small, 16) : 12
        renderType: Text.NativeRendering
    }
    Item {
        visible: root.kind === "both" || root.kind === "icon"
        width: 21; height: 11
        Rectangle { width: 19; height: 11; color: "transparent"; border.color: root.warn; border.width: 1 }
        Rectangle { x: 19; y: 3; width: 2; height: 5; color: root.warn }
        Rectangle { x: 2; y: 2; width: Math.round(15 * Math.max(0, root.level) / 100); height: 7; color: root.warn }
        // charging: a small bolt cut out of the middle
        Repeater {
            model: root.face && root.face.charging ? [[10, 1, 2], [9, 2, 2], [8, 3, 2], [7, 4, 6], [7, 5, 6], [10, 6, 2], [9, 7, 2], [8, 8, 2]] : []
            Rectangle { x: modelData[0] - 1; y: modelData[1]; width: modelData[2] + 1; height: 1
                        color: root.level > 50 ? root.face.bg : root.warn }
        }
    }
    Row {
        visible: root.kind === "blocks"
        spacing: 2
        Repeater {
            model: 5
            Rectangle { width: 5; height: 9; y: 1; color: root.level > index * 20 ? root.warn : "transparent"
                        border.width: 1; border.color: root.warn }
        }
    }
}
