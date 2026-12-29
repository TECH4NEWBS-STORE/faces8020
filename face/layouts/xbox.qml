import QtQuick 2.6
// Black and radioactive green, 2001.
Item {
    id: root
    property Item face
    readonly property color g: face ? face.accent : "lime"
    Item {
        anchors.fill: parent; clip: true
        Repeater { model: 7; Rectangle { readonly property int r: 88 - index * 11; x: 64 - r; y: 52 - r; width: 2 * r; height: width; radius: r; color: root.g; opacity: 0.055; antialiasing: true } }
        Repeater {
            model: [38, -38]
            Item { x: 64; y: 52; rotation: modelData
                   Rectangle { x: -110; y: -10; width: 220; height: 20; color: root.g; opacity: 0.16; antialiasing: true }
                   Rectangle { x: -110; y: -4; width: 220; height: 8; color: root.g; opacity: 0.22; antialiasing: true }
                   Rectangle { x: -110; y: -1; width: 220; height: 2; color: Qt.lighter(root.g, 1.4); opacity: 0.45; antialiasing: true } }
        }
    }
    StatusRow { face: root.face; color: root.g }
    Rectangle { x: 0; y: 30; width: 128; height: 46; color: root.face ? root.face.bg : "black"; opacity: 0.55 }
    Clock { face: root.face; cy: 53; maxH: 36 }
    Column {
        x: 10; anchors.bottom: parent.bottom; anchors.bottomMargin: 8; spacing: 4; width: 108
        Repeater {
            model: !root.face ? [] : [(root.face.dateText + "  " + root.face.ampm).trim(), root.face.media, root.face.notifText].filter(function (s) { return s !== "" })
            Rectangle {
                width: 108; height: 20; radius: 10; antialiasing: true
                border.width: 1; border.color: root.g
                gradient: Gradient { GradientStop { position: 0; color: Qt.darker(root.g, 2.6) } GradientStop { position: 1; color: Qt.darker(root.g, 6) } }
                SmallText { face: root.face; x: 9; width: 90; anchors.verticalCenter: parent.verticalCenter; text: modelData; color: "white" }
            }
        }
    }
}
