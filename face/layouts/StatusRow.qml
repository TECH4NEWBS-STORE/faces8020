import QtQuick 2.6
Item {
    id: root
    property Item face
    property color color: face ? face.fg : "white"
    x: 6; y: 6
    width: 116; height: 11
    Bars { face: root.face; color: root.color }
    Battery { face: root.face; color: root.color; anchors.right: parent.right }
}
