import QtQuick 2.0
import Sailfish.Silica 1.0
import "../components"
import "../Themes.js" as T

// Up/Down picks a setting, Left/Right changes it, and the preview follows. Saved as you go.
Page {
    id: page
    property string title: "Customize"
    property var face
    property Item home
    property int previewMode: 0
    property bool sureDelete: false
    readonly property bool mine: Faces.isMine(face.id)
    readonly property bool inUse: face.id === Faces.activeId

    allowedOrientations: Orientation.Portrait

    readonly property var settings: [
        { key: "layout",  name: qsTr("Layout"),        list: T.LAYOUTS },
        { key: "font",    name: qsTr("Font"),          list: T.FONTS },
        { key: "size",    name: qsTr("Clock size"),    list: T.SIZES },
        { key: "fg",      name: qsTr("Text color"),   list: T.COLORS, color: true },
        { key: "accent",  name: qsTr("Second color"), list: T.COLORS, color: true },
        { key: "bg",      name: qsTr("Background"),    list: T.BACKGROUNDS, color: true },
        { key: "pattern", name: qsTr("Backdrop"),      list: T.PATTERNS },
        { key: "time",    name: qsTr("Time"),          list: T.TIMES },
        { key: "zero",    name: qsTr("Leading zero"),  list: T.ONOFF },
        { key: "date",    name: qsTr("Date"),          list: T.DATES },
        { key: "batt",    name: qsTr("Battery"),       list: T.BATTERIES },
        { key: "signal",  name: qsTr("Signal bars"),   list: T.ONOFF },
        { key: "notif",   name: qsTr("Notifications"), list: T.ONOFF },
        { key: "media",   name: qsTr("Music playing"), list: T.ONOFF },
        { key: "",        name: qsTr("Use on front screen"), action: "use" },
        { key: "",        name: qsTr("Delete this face"),    action: "delete" }
    ]
    function at(s) {
        for (var i = 0; i < s.list.length; i++) if ((s.color ? s.list[i].v : s.list[i].id) === face[s.key]) return i
        return 0
    }
    function valueText(s) {
        if (s.action === "use") return inUse ? qsTr("In use") : ""
        if (s.action === "delete") return !mine ? qsTr("Built in") : sureDelete ? qsTr("OK again") : ""
        return s.list[at(s)].name
    }
    function change(s, d) {
        if (s.action) return
        var o = T.complete(face), e = s.list[(at(s) + d + s.list.length) % s.list.length]
        o[s.key] = s.color ? e.v : e.id
        face = Faces.save(o)
        home.show(face.id)
    }
    function activate(s) {
        if (s.action === "use") { Faces.use(face); toast.show(qsTr("Close the phone to see it")) }
        else if (s.action === "delete") {
            if (!mine) toast.show(qsTr("Built-in faces stay"))
            else if (!sureDelete) sureDelete = true
            else { var id = face.id; Faces.remove(id); home.show(Faces.activeId); pageStack.pop() }
        }
        else change(s, 1)
    }
    // Sailfish may handle Back too: wait a moment and only leave if it hasn't
    function goBack() { if (!backTimer.running) backTimer.start() }
    Timer {
        id: backTimer
        interval: 200
        onTriggered: if (page.status === PageStatus.Active && !pageStack.busy && pageStack.currentPage === page) pageStack.pop()
    }
    onStatusChanged: if (status === PageStatus.Active) list.forceActiveFocus()

    FacePreview { id: preview; anchors.horizontalCenter: parent.horizontalCenter; y: 10; zoom: 2; face: page.face; mode: page.previewMode }

    ListView {
        id: list
        property alias rows: list.model
        anchors { top: preview.bottom; topMargin: 10; left: parent.left; right: parent.right; bottom: parent.bottom }
        clip: true
        focus: true
        model: page.settings.length
        highlightMoveDuration: 70
        highlight: Rectangle { color: Theme.highlightBackgroundColor; opacity: 0.4 }
        onCurrentIndexChanged: page.sureDelete = false
        delegate: BackgroundItem {
            id: row
            readonly property var s: page.settings[index]
            readonly property bool on: ListView.isCurrentItem
            width: list.width; height: 58
            onClicked: { list.currentIndex = index; page.activate(s) }
            Rectangle { width: 6; height: parent.height; color: Theme.highlightColor; visible: row.on }
            Label {
                anchors { left: parent.left; leftMargin: 24; verticalCenter: parent.verticalCenter }
                text: row.s.name
                font.pixelSize: 28; font.bold: row.on
                color: row.on ? Theme.highlightColor : Theme.primaryColor
            }
            Row {
                anchors { right: parent.right; rightMargin: 20; verticalCenter: parent.verticalCenter }
                spacing: 10
                Label { visible: row.on && !row.s.action; text: "\u2039"; font.pixelSize: 28; color: Theme.highlightColor }
                Rectangle { visible: !!row.s.color; width: 26; height: 26; radius: 13; anchors.verticalCenter: parent.verticalCenter
                            color: row.s.color ? page.face[row.s.key] : "black"; border.color: "#80ffffff"; border.width: 1 }
                Label { text: page.valueText(row.s); font.pixelSize: 26; color: row.on ? Theme.highlightColor : Theme.secondaryColor }
                Label { visible: row.on && !row.s.action; text: "\u203a"; font.pixelSize: 28; color: Theme.highlightColor }
            }
        }
        Keys.onPressed: {
            var k = event.key, s = page.settings[currentIndex]
            event.accepted = true
            if (k === Qt.Key_Down) currentIndex = currentIndex < count - 1 ? currentIndex + 1 : event.isAutoRepeat ? currentIndex : 0
            else if (k === Qt.Key_Up) currentIndex = currentIndex > 0 ? currentIndex - 1 : event.isAutoRepeat ? 0 : count - 1
            else if (k === Qt.Key_Right) page.change(s, 1)
            else if (k === Qt.Key_Left) page.change(s, -1)
            else if (event.isAutoRepeat) return
            else if (k === Qt.Key_Return || k === Qt.Key_Enter || k === Qt.Key_Select || k === Qt.Key_Space) page.activate(s)
            else if (k === Qt.Key_1) currentIndex = 0
            else if (k === Qt.Key_5) page.previewMode = (page.previewMode + 1) % 3
            else if (k === Qt.Key_Escape || k === Qt.Key_Back || k === Qt.Key_Backspace) return    // on release
            else event.accepted = false
        }
        Keys.onReleased: {
            var k = event.key
            if (k === Qt.Key_Escape || k === Qt.Key_Back || k === Qt.Key_Backspace) { event.accepted = true; if (!event.isAutoRepeat) page.goBack() }
        }
    }
    Toast { id: toast }
}
