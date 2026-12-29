import QtQuick 2.6
// One line in the face's text font. Too wide: it shrinks a little, then scrolls while lit.
Item {
    id: root
    property Item face
    property string text
    property color color: face ? face.fg : "white"
    property int size: face ? face.small : 12
    property int align: Text.AlignHCenter
    readonly property bool over: label.implicitWidth > width + 0.5
    width: parent ? parent.width : 0
    height: visible ? label.implicitHeight : 0
    visible: text !== ""
    clip: over
    Text {
        id: label
        x: root.over ? 0 : root.align === Text.AlignLeft ? 0 : root.align === Text.AlignRight ? root.width - implicitWidth
                                                             : Math.round((root.width - implicitWidth) / 2)
        text: root.text
        color: root.color
        font.family: root.face ? root.face.textFont : ""
        font.pixelSize: root.size
        renderType: Text.NativeRendering
        transform: Translate { id: shift }
    }
    onOverChanged: if (!over) shift.x = 0
    onTextChanged: shift.x = 0
    SequentialAnimation {
        running: root.over && root.visible && !!root.face && root.face.lit
        loops: Animation.Infinite
        PropertyAction { target: shift; property: "x"; value: 0 }
        PauseAnimation { duration: 1500 }
        NumberAnimation { target: shift; property: "x"; to: root.width - label.implicitWidth
                          duration: Math.max(800, (label.implicitWidth - root.width) * 45) }
        PauseAnimation { duration: 1500 }
    }
}
