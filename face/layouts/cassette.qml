import QtQuick 2.6
// A mixtape. What is left on the left reel is what is left in the battery.
Item {
    id: root
    property Item face
    property int n: 0
    readonly property real level: face && face.battery >= 0 ? face.battery / 100 : 0.5
    Timer { interval: 100; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.n = (root.n + 1) % 360 }
    StatusRow { face: root.face; y: 5 }
    Rectangle { x: 4; y: 20; width: 120; height: 74; radius: 5; color: "#34383e"; border.width: 1; border.color: "#70767e"; antialiasing: true }
    Rectangle { x: 11; y: 25; width: 106; height: 56; radius: 3; color: "#f4ecd8" }
    Repeater { model: ["#ffa000", "#ff6010", "#c02818"]; Rectangle { x: 11; y: 66 + index * 5; width: 106; height: 5; color: modelData } }
    SmallText { face: root.face; x: 15; width: 98; y: Math.round(34 - height / 2); color: "#302820"; text: root.face ? root.face.media || root.face.dateText || "Side A" : "" }
    Rectangle { x: 23; y: 43; width: 82; height: 27; radius: 13; color: "#202226"; antialiasing: true }
    Item {
        x: 50; y: 46; width: 28; height: 21; clip: true
        Rectangle { anchors.fill: parent; color: "#485058" }
        Rectangle { readonly property real r: 11 + 15 * Math.sqrt(root.level); x: -13 - r; y: 10.5 - r; width: 2 * r; height: 2 * r; radius: r; color: "#5a3420"; antialiasing: true }
        Rectangle { readonly property real r: 11 + 15 * Math.sqrt(1 - root.level); x: 41 - r; y: 10.5 - r; width: 2 * r; height: 2 * r; radius: r; color: "#5a3420"; antialiasing: true }
    }
    Repeater {
        model: [37, 91]
        Item {
            x: modelData; y: 56.5; rotation: -root.n * 6
            Rectangle { x: -9; y: -9; width: 18; height: 18; radius: 9; color: "#f0f0ec"; antialiasing: true }
            Rectangle { x: -6; y: -6; width: 12; height: 12; radius: 6; color: "#202226"; antialiasing: true }
            Repeater { model: 6; Item { rotation: index * 60; Rectangle { x: -1; y: -7; width: 2; height: 4; color: "#f0f0ec"; antialiasing: true } } }
        }
    }
    Repeater { model: [30, 46, 78, 94]; Rectangle { x: modelData; y: 86; width: 4; height: 4; radius: 2; color: "#101214" } }
    Clock { face: root.face; cy: 114; maxH: 30 }
    InfoText { face: root.face; cy: 145 }
}
