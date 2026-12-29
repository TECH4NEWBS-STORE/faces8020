import QtQuick 2.6
// Signal and battery, as they sit at the right end of a taskbar.
Row {
    property Item face
    property color color: "white"
    spacing: 4
    Bars { face: parent.face; color: parent.color; width: 19 }
    Battery { face: parent.face; color: parent.color }
}
