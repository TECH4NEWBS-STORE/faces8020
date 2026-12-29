import QtQuick 2.6
Item {
    id: root
    property Item face
    readonly property string kind: face ? face.t.pattern : "none"

    Rectangle {     // glow from the top
        anchors.fill: parent
        visible: root.kind === "gradient"
        gradient: Gradient {
            GradientStop { position: 0; color: root.face ? Qt.lighter(root.face.bg, 2.2) : "black" }
            GradientStop { position: 1; color: root.face ? root.face.bg : "black" }
        }
    }
    Repeater {      // grid
        model: root.kind === "grid" ? 36 : 0
        Rectangle {
            readonly property bool v: index < 16
            x: v ? index * 8 : 0; y: v ? 0 : (index - 16) * 8
            width: v ? 1 : 128; height: v ? 160 : 1
            color: root.face.fg; opacity: 0.08
        }
    }
    Repeater {      // stars: fixed scatter
        model: root.kind === "stars" ? 46 : 0
        Rectangle {
            x: (index * 53 + index * index * 7) % 127; y: (index * 89 + index * index * 3) % 159
            width: index % 9 === 0 ? 2 : 1; height: width
            color: root.face.fg; opacity: 0.25 + (index % 4) * 0.15
        }
    }
    Item {          // sun over a grid floor, along the bottom
        visible: root.kind === "sunset"
        anchors.fill: parent
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0; color: root.face ? root.face.bg : "black" }
                GradientStop { position: 0.78; color: root.face ? Qt.tint(root.face.bg, Qt.rgba(root.face.accent.r, root.face.accent.g, root.face.accent.b, 0.45)) : "black" }
            }
        }
        Item {
            x: 40; y: 101; width: 48; height: 24; clip: true
            Rectangle {
                width: 48; height: 48; radius: 24
                gradient: Gradient {
                    GradientStop { position: 0; color: "#ffd800" }
                    GradientStop { position: 0.5; color: root.face ? root.face.accent : "red" }
                }
            }
            Repeater { model: 3; Rectangle { y: 12 + index * 4; width: 48; height: 1 + index * 0.5; color: root.face ? root.face.bg : "black" } }
        }
        Rectangle { y: 125; width: 128; height: 35; color: root.face ? root.face.bg : "black" }
        Repeater {
            model: root.kind === "sunset" ? [125, 128, 133, 140, 150] : []
            Rectangle { y: modelData; width: 128; height: 1; color: root.face.accent; opacity: 0.8 }
        }
        Item {
            y: 125; width: 128; height: 35; clip: true
            Repeater {
                model: root.kind === "sunset" ? 9 : 0
                Rectangle {
                    x: 64 + (index - 4) * 9; width: 1; height: 80
                    transformOrigin: Item.Top; rotation: -(index - 4) * 15; antialiasing: true
                    color: root.face.accent; opacity: 0.6
                }
            }
        }
    }
    Loader {
        anchors.fill: parent; active: root.kind === "rain"
        source: "Rain.qml"
        onLoaded: item.face = Qt.binding(function () { return root.face })
    }
    Item {          // a green hill under a blue sky
        visible: root.kind === "hills"
        anchors.fill: parent; clip: true
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0; color: root.face ? Qt.darker(root.face.bg, 1.2) : "blue" }
                GradientStop { position: 0.7; color: root.face ? Qt.lighter(root.face.bg, 1.6) : "white" }
            }
        }
        Repeater {
            model: [[8, 104, 30, 8], [16, 99, 16, 10], [84, 101, 36, 7], [94, 97, 14, 9]]
            Rectangle { x: modelData[0]; y: modelData[1]; width: modelData[2]; height: modelData[3]; radius: height / 2; color: "white"; opacity: 0.75; antialiasing: true }
        }
        Rectangle { x: 10; y: 112; width: 260; height: 260; radius: 130; color: "#3c8420"; antialiasing: true }
        Rectangle {
            x: -170; y: 106; width: 300; height: 300; radius: 150; antialiasing: true
            gradient: Gradient { GradientStop { position: 0; color: "#80c038" } GradientStop { position: 0.15; color: "#489820" } }
        }
    }
    Repeater {      // three stripes across the bottom
        model: root.kind === "stripes" ? ["#ffa000", "#ff6010", "#c02818"] : []
        Rectangle { y: 139 + index * 7; width: 128; height: 7; color: modelData }
    }
}
