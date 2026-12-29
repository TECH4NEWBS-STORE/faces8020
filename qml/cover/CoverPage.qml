import QtQuick 2.0
import Sailfish.Silica 1.0
import "../components"

CoverBackground {
    Column {
        anchors { left: parent.left; right: parent.right; margins: Theme.paddingLarge; verticalCenter: parent.verticalCenter }
        spacing: Theme.paddingSmall
        Image {
            anchors.horizontalCenter: parent.horizontalCenter
            source: "../images/faces.png"
            width: 96; height: 96; sourceSize.width: 96; sourceSize.height: 96
        }
        Label { width: parent.width; text: "Faces"; color: Theme.highlightColor; font.pixelSize: Theme.fontSizeSmall; horizontalAlignment: Text.AlignHCenter }
        Label {
            width: parent.width
            text: Faces.all[Faces.indexOf(Faces.activeId)].name
            color: Theme.secondaryColor; font.pixelSize: Theme.fontSizeExtraSmall
            wrapMode: Text.Wrap; horizontalAlignment: Text.AlignHCenter
        }
    }
}
