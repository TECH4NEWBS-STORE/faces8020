import QtQuick 2.6
Item {
    id: root
    property Item face
    readonly property int min: face ? face.now.getMinutes() : 0
    readonly property real r: !face ? 50 : face.t.size === "s" ? 42 : face.t.size === "m" ? 47 : 52
    StatusRow { face: root.face }
    Item {
        id: dial
        x: 64; y: 74
        Repeater {
            model: 60
            Item {
                rotation: index * 6
                Rectangle {
                    readonly property bool hour: index % 5 === 0
                    visible: hour || root.r > 45
                    x: -width / 2; y: -root.r
                    width: index % 15 === 0 ? 3 : hour ? 2 : 1; height: index % 15 === 0 ? 9 : hour ? 6 : 2
                    antialiasing: true
                    color: root.face ? (hour ? root.face.fg : root.face.dim) : "white"
                }
            }
        }
        Text {
            y: 14; x: -width / 2
            visible: !!root.face && root.face.ampm !== ""
            text: root.face ? root.face.ampm : ""; color: root.face ? root.face.dim : "grey"
            font.family: root.face ? root.face.textFont : ""; font.pixelSize: root.face ? Math.min(12, root.face.small) : 10
            renderType: Text.NativeRendering
        }
        Item { rotation: root.face ? (root.face.hour % 12) * 30 + root.min / 2 : 0
               Rectangle { x: -2.5; y: -root.r * 0.56; width: 5; height: root.r * 0.56 + 6; radius: 2.5; antialiasing: true; color: root.face ? root.face.fg : "white" } }
        Item { rotation: root.min * 6
               Rectangle { x: -1.5; y: -root.r * 0.86; width: 3; height: root.r * 0.86 + 8; radius: 1.5; antialiasing: true; color: root.face ? root.face.accent : "red" } }
        Rectangle { x: -4; y: -4; width: 8; height: 8; radius: 4; antialiasing: true; color: root.face ? root.face.accent : "red" }
    }
    SmallText { face: root.face; x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 8
                text: !root.face ? "" : root.face.notifText || root.face.media || root.face.dateText }
}
