import QtQuick 2.6
// A grey 1990s box: light edge top left, dark edge bottom right; the other way round when sunken.
Rectangle {
    property bool sunken: false
    color: "#c0c0c0"
    Rectangle { width: parent.width; height: 1; color: parent.sunken ? "#808080" : "#ffffff" }
    Rectangle { width: 1; height: parent.height; color: parent.sunken ? "#808080" : "#ffffff" }
    Rectangle { y: parent.height - 1; width: parent.width; height: 1; color: parent.sunken ? "#ffffff" : "#000000" }
    Rectangle { x: parent.width - 1; width: 1; height: parent.height; color: parent.sunken ? "#ffffff" : "#000000" }
}
