import QtQuick 2.6
// The ring of light. Each quarter is a quarter of the battery; nearly empty, three of them flash red.
Item {
    id: root
    property Item face
    property bool flash: true
    readonly property int level: face ? Math.max(0, face.battery) : 0
    readonly property bool dead: !!face && face.battery >= 0 && level <= 15 && !face.charging
    Timer { interval: 700; repeat: true; running: root.dead && root.face.lit; onTriggered: root.flash = !root.flash; onRunningChanged: root.flash = true }
    Rectangle {
        anchors.fill: parent; visible: !!root.face && root.face.t.pattern === "none"
        gradient: Gradient { GradientStop { position: 0; color: root.face ? Qt.lighter(root.face.bg, 1.1) : "white" } GradientStop { position: 1; color: root.face ? Qt.darker(root.face.bg, 1.25) : "grey" } }
    }
    StatusRow { face: root.face }
    Item {
        x: 64; y: 76
        Rectangle { x: -53; y: -53; width: 106; height: 106; radius: 53; color: root.face ? Qt.darker(root.face.bg, 1.2) : "grey"; antialiasing: true }
        Rectangle { x: -38; y: -38; width: 76; height: 76; radius: 38; antialiasing: true
                    gradient: Gradient { GradientStop { position: 0; color: root.face ? Qt.lighter(root.face.bg, 1.15) : "white" } GradientStop { position: 1; color: root.face ? Qt.darker(root.face.bg, 1.08) : "grey" } } }
        Repeater {
            model: 60
            Item {
                readonly property int quarter: Math.floor(index / 15)      // clockwise from the top
                readonly property bool on: root.dead ? quarter !== 0 && root.flash : root.level > quarter * 25
                visible: index % 15 !== 0
                rotation: index * 6
                Rectangle { x: -3; y: -50; width: 6; height: 9; antialiasing: true
                            color: !parent.on ? "#808488" : root.dead ? "#ff2020" : root.face ? root.face.accent : "green"; opacity: parent.on ? 1 : 0.35 }
            }
        }
        Clock { face: root.face; cx: 0; cy: 0; maxW: 68; maxH: 30 }
    }
    SmallText { face: root.face; x: 6; width: 116; anchors.bottom: parent.bottom; anchors.bottomMargin: 8
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
