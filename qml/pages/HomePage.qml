import QtQuick 2.0
import Sailfish.Silica 1.0
import "../components"

// One big preview at a time. Left/Right (or Up/Down) browse, * and # jump five, OK puts the face on the front
// screen, 0 or Options customizes it, 5 shows it with music and with a call, Back closes the app.
Page {
    id: page
    property string title: "Faces"
    property int current: 0
    property int previewMode: 0
    readonly property int total: Faces.all.length
    readonly property var face: Faces.all[Math.min(current, total - 1)]
    readonly property bool inUse: face.id === Faces.activeId

    allowedOrientations: Orientation.Portrait

    function step(d) { current = (current + d + total) % total }
    function show(id) { current = Faces.indexOf(id) }
    function use() {
        Faces.use(face)
        toast.show(qsTr("Close the phone to see it"))
    }
    function customize() {
        if (face.id === "stock") toast.show(qsTr("The original can't be changed. Pick another face."))
        else pageStack.push(Qt.resolvedUrl("CustomizePage.qml"), { face: face, home: page })
    }
    Component.onCompleted: show(Faces.activeId === "stock" ? "breadbin" : Faces.activeId)
    onStatusChanged: if (status === PageStatus.Active) keys.forceActiveFocus()

    Item {
        id: keys
        anchors.fill: parent
        focus: true
        Keys.onPressed: {
            var k = event.key
            // Back is left alone, so Sailfish closes the app
            if (k === Qt.Key_Escape || k === Qt.Key_Back || k === Qt.Key_Backspace) { event.accepted = false; return }
            event.accepted = true
            if (k === Qt.Key_Right || k === Qt.Key_Down) page.step(1)
            else if (k === Qt.Key_Left || k === Qt.Key_Up) page.step(-1)
            else if (k === Qt.Key_NumberSign) page.step(5)
            else if (k === Qt.Key_Asterisk) page.step(-5)
            else if (event.isAutoRepeat) return
            else if (k === Qt.Key_Return || k === Qt.Key_Enter || k === Qt.Key_Select || k === Qt.Key_Space) page.use()
            else if (k === Qt.Key_5) page.previewMode = (page.previewMode + 1) % 3
            else if (k === Qt.Key_1) page.current = 0
            else if (k === Qt.Key_0 || k === Qt.Key_Menu || k === Qt.Key_Option || k === Qt.Key_Settings
                     || (k >= Qt.Key_Context1 && k <= Qt.Key_Context4) || (k >= Qt.Key_F1 && k <= Qt.Key_F4)) page.customize()
            else event.accepted = false
        }

        FacePreview {
            id: preview
            objectName: "preview"
            anchors.horizontalCenter: parent.horizontalCenter
            y: 8
            // whatever the name and the key hints leave over (the page is shorter than 640 on the phone)
            zoom: Math.min(3, Math.max(1, (nameLabel.y - 16) / 160))
            face: page.face
            mode: page.previewMode
        }
        MouseArea {
            anchors.fill: preview
            property real from: 0
            onPressed: from = mouse.x
            onReleased: {
                var d = mouse.x - from
                if (Math.abs(d) > 60) page.step(d < 0 ? 1 : -1); else page.use()
            }
        }
        Label {
            anchors { left: parent.left; leftMargin: 6; verticalCenter: preview.verticalCenter }
            text: "\u2039"; font.pixelSize: 64; color: Theme.highlightColor
        }
        Label {
            anchors { right: parent.right; rightMargin: 6; verticalCenter: preview.verticalCenter }
            text: "\u203a"; font.pixelSize: 64; color: Theme.highlightColor
        }

        Label {
            id: nameLabel
            objectName: "name"
            anchors { bottom: useHint.top; bottomMargin: 8; left: parent.left; leftMargin: 24; right: countLabel.left; rightMargin: 12 }
            text: page.face.name
            font.pixelSize: 36
            color: Theme.highlightColor
            truncationMode: TruncationMode.Fade
        }
        Label {
            id: countLabel
            anchors { right: parent.right; rightMargin: 24; verticalCenter: nameLabel.verticalCenter }
            text: page.inUse ? qsTr("In use") : (page.current + 1) + " / " + page.total
            font.pixelSize: 28
            color: page.inUse ? Theme.highlightColor : Theme.secondaryColor
        }
        Label {
            id: useHint
            objectName: "hint"
            anchors { left: nameLabel.left; bottom: parent.bottom; bottomMargin: 10 }
            text: qsTr("OK use it")
            font.pixelSize: 26; color: Theme.primaryColor
        }
        Label {
            anchors { right: parent.right; rightMargin: 24; baseline: useHint.baseline }
            visible: page.face.id !== "stock"
            text: qsTr("0 customize")
            font.pixelSize: 26; color: Theme.primaryColor
            MouseArea { anchors.fill: parent; anchors.margins: -16; onClicked: page.customize() }
        }
    }
    Toast { id: toast; anchors.bottomMargin: 160 }
}
