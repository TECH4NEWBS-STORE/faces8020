import QtQuick 2.6
// The time, a hairline that is the battery, and nothing else unless something needs you.
Item {
    id: root
    property Item face
    FitText {
        id: clock
        anchors.centerIn: parent; anchors.verticalCenterOffset: -6
        text: root.face ? root.face.hh + ":" + root.face.mm : ""
        measure: "88:88"
        maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 70 : root.face.t.size === "m" ? 94 : 116
        maxHeight: 60; step: root.face ? root.face.clockDef.step : 1
        color: root.face ? root.face.fg : "white"
        family: root.face ? root.face.clockFont : ""
    }
    Bars { face: root.face; x: 6; y: 6; color: root.face ? root.face.dim : "grey" }
    SmallText { face: root.face; x: 6; width: 116; y: 26; text: root.face ? root.face.dateText : ""; color: root.face ? root.face.dim : "grey" }
    Item {
        visible: !!root.face && root.face.t.batt !== "none"
        x: 34; y: 108; width: 60; height: 2
        Rectangle { anchors.fill: parent; color: root.face ? root.face.accent : "grey"; opacity: 0.4 }
        Rectangle { height: 2; width: root.face ? parent.width * Math.max(0, root.face.battery) / 100 : 0
                    color: !root.face ? "white" : root.face.battery <= 15 ? "#ff2020" : root.face.fg }
    }
    InfoLines { face: root.face; x: 6; anchors.bottom: parent.bottom; anchors.bottomMargin: 6 }
}
