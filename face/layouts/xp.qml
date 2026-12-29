import QtQuick 2.6
// A desktop from 2001: rounded blue window, green start button.
Item {
    id: root
    property Item face
    readonly property color blue: face ? face.accent : "blue"
    Rectangle {
        x: 5; y: 8; width: 118; height: 92; radius: 6; color: root.blue
        Rectangle {
            width: parent.width; height: 20; radius: 6
            gradient: Gradient {
                GradientStop { position: 0; color: Qt.lighter(root.blue, 1.5) }
                GradientStop { position: 0.25; color: root.blue }
                GradientStop { position: 1; color: Qt.darker(root.blue, 1.15) }
            }
        }
        SmallText { face: root.face; x: 7; width: 88; y: Math.round(10 - height / 2); align: Text.AlignLeft; color: "white"
                    text: root.face && root.face.media ? root.face.media : "Clock" }
        Rectangle {
            x: 99; y: 3; width: 14; height: 14; radius: 3; color: "#e04818"; border.color: "white"; border.width: 1
            Repeater { model: [45, -45]; Rectangle { anchors.centerIn: parent; width: 9; height: 2; rotation: modelData; antialiasing: true; color: "white" } }
        }
        Rectangle {
            x: 3; y: 20; width: 112; height: 69; color: "#f0ecdc"
            FitText {
                anchors.horizontalCenter: parent.horizontalCenter
                y: 24 - height / 2
                text: root.face ? root.face.hh + ":" + root.face.mm : ""
                measure: "88:88"; maxHeight: 34
                maxWidth: !root.face ? 1 : root.face.t.size === "s" ? 62 : root.face.t.size === "m" ? 82 : 102
                step: root.face ? root.face.clockDef.step : 1
                color: root.face ? root.face.ink : "black"; family: root.face ? root.face.clockFont : ""
            }
            SmallText { face: root.face; x: 4; width: 104; anchors.bottom: parent.bottom; anchors.bottomMargin: 3; color: "#404040"
                        text: root.face ? (root.face.dateText + "  " + root.face.ampm).trim() : "" }
        }
    }
    Rectangle {     // notification balloon
        visible: !!root.face && root.face.notifText !== ""
        x: 24; y: 107; width: 99; height: 24; radius: 5; color: "#ffffe1"; border.color: "#606060"; border.width: 1
        Rectangle { x: 78; y: 20; width: 7; height: 7; rotation: 45; color: "#ffffe1"; antialiasing: true }
        SmallText { face: root.face; x: 5; width: 89; anchors.verticalCenter: parent.verticalCenter; text: root.face ? root.face.notifText : ""; color: "black" }
    }
    Rectangle {
        y: 140; width: 128; height: 20
        gradient: Gradient {
            GradientStop { position: 0; color: Qt.lighter(root.blue, 1.6) }
            GradientStop { position: 0.2; color: root.blue }
            GradientStop { position: 1; color: Qt.darker(root.blue, 1.3) }
        }
        Rectangle {
            x: -6; width: 46; height: 20; radius: 7
            gradient: Gradient {
                GradientStop { position: 0; color: "#70c860" }
                GradientStop { position: 0.3; color: "#389830" }
                GradientStop { position: 1; color: "#287020" }
            }
            SmallText { face: root.face; x: 7; width: 38; anchors.verticalCenter: parent.verticalCenter; text: "start"; color: "white" }
        }
        Tray { face: root.face; anchors.right: parent.right; anchors.rightMargin: 4; anchors.verticalCenter: parent.verticalCenter }
    }
}
