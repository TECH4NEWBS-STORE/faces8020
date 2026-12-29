import QtQuick 2.0
import Sailfish.Silica 1.0
import "components"
import "pages"
import "Version.js" as V

ApplicationWindow {
    id: app
    initialPage: Component { HomePage {} }
    cover: Qt.resolvedUrl("cover/CoverPage.qml")
    allowedOrientations: Orientation.Portrait
    Component.onCompleted: Faces.moveToThisVersion()

    // Updated while open? This copy is then out of date: say so and close.
    property bool outdated: false
    property int closeAfter: 3500
    function compareVersion(text) {
        var m = /VERSION = "([^"]+)"/.exec(text)
        if (m && m[1] !== V.VERSION) outdated = true
    }
    function checkVersion() {
        var x = new XMLHttpRequest()
        x.onreadystatechange = function () { if (x.readyState === XMLHttpRequest.DONE) app.compareVersion(x.responseText) }
        x.open("GET", Qt.resolvedUrl("Version.js"))
        x.send()
    }
    Connections { target: Qt.application; onActiveChanged: if (Qt.application.active) app.checkVersion() }
    Timer { interval: app.closeAfter; running: app.outdated; onTriggered: Qt.quit() }
    Rectangle {
        objectName: "outdated"
        anchors.fill: parent; z: 1000; visible: app.outdated; color: "black"
        Label { anchors.centerIn: parent; width: parent.width - 2 * Theme.paddingLarge; wrapMode: Text.Wrap; horizontalAlignment: Text.AlignHCenter
                color: Theme.highlightColor; text: qsTr("Faces was updated.\nPlease open it again.") }
    }
}
