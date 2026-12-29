import QtQuick 2.6
// Bridge panel from a 24th century that never needed a keyboard.
Item {
    id: root
    property Item face
    property int tick: 0
    readonly property color a: face ? face.accent : "orange"
    readonly property color back: face ? face.bg : "black"
    Timer { interval: 1200; repeat: true; running: !!root.face && root.face.lit; onTriggered: root.tick++ }

    // top elbow
    Rectangle { x: 3; y: 4; width: 50; height: 38; radius: 16; color: root.a; antialiasing: true }
    Rectangle { x: 3; y: 24; width: 24; height: 18; color: root.a }
    Rectangle { x: 27; y: 16; width: 40; height: 40; radius: 9; color: root.back; antialiasing: true }
    Rectangle { x: 36; y: 16; width: 92; height: 28; color: root.back }
    Rectangle { x: 24; y: 4; width: 34; height: 12; color: root.a }
    Rectangle { x: 60; y: 4; width: 22; height: 12; color: "#a0a0ff" }
    Rectangle { x: 84; y: 4; width: 41; height: 12; radius: 6; color: "#d07050"; antialiasing: true }
    Rectangle { x: 84; y: 4; width: 20; height: 12; color: "#d07050" }
    // side blocks; one of them is always busy
    Repeater {
        model: [[44, 20, "#a0a0ff"], [66, 32, "#d07050"], [100, 16, "#ffe8c0"]]
        Rectangle { x: 3; y: modelData[0]; width: 24; height: modelData[1]; color: modelData[2]; opacity: root.tick % 3 === index ? 0.55 : 1 }
    }
    // bottom elbow
    Rectangle { x: 3; y: 118; width: 50; height: 38; radius: 16; color: root.a; antialiasing: true }
    Rectangle { x: 3; y: 118; width: 24; height: 18; color: root.a }
    Rectangle { x: 27; y: 104; width: 40; height: 40; radius: 9; color: root.back; antialiasing: true }
    Rectangle { x: 36; y: 118; width: 92; height: 26; color: root.back }
    Rectangle { x: 24; y: 144; width: 60; height: 12; color: root.a }
    Rectangle { x: 86; y: 144; width: 39; height: 12; radius: 6; color: "#a0a0ff"; antialiasing: true }
    Rectangle { x: 86; y: 144; width: 20; height: 12; color: "#a0a0ff" }

    StatusRow { face: root.face; x: 34; y: 23; width: 90; color: "#a0a0ff" }
    FitText {
        x: 124 - width; y: 61 - height / 2
        text: root.face ? root.face.hh + ":" + root.face.mm : ""
        measure: "88:88"; maxHeight: 40
        maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 54 : root.face.t.size === "m" ? 72 : 90
        step: root.face ? root.face.clockDef.step : 1
        color: root.face ? root.face.fg : "white"; family: root.face ? root.face.clockFont : ""
    }
    Column {
        x: 34; y: 84; width: 90
        spacing: root.face && root.face.textDef.step === 8 ? 5 : 0
        SmallText { face: root.face; align: Text.AlignRight; color: root.a; text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
        SmallText { face: root.face; align: Text.AlignRight; color: "#a0a0ff"; text: root.face ? root.face.media : "" }
        SmallText { face: root.face; align: Text.AlignRight; color: "#ff7050"; text: root.face ? root.face.notifText : "" }
    }
}
