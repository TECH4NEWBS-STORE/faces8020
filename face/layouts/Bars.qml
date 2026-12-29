import QtQuick 2.6
// Signal strength; a small x when there is no network.
Item {
    id: root
    property Item face
    property color color: face ? face.fg : "white"
    visible: !!face && face.t.signal
    width: 18; height: 11
    Repeater {
        model: 5
        Rectangle {
            x: index * 4; width: 3; height: 3 + index * 2; y: 11 - height
            color: root.color
            opacity: root.face && root.face.bars > index ? 1 : 0.3
        }
    }
    Repeater {
        model: root.face && root.face.bars < 0 ? 5 : 0
        Item {
            Rectangle { x: index; y: index; width: 1; height: 1; color: root.color }
            Rectangle { x: 4 - index; y: index; width: 1; height: 1; color: root.color }
        }
    }
}
