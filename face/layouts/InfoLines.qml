import QtQuick 2.6
// What is playing, and what is waiting.
Column {
    id: root
    property Item face
    property int align: Text.AlignHCenter
    width: 116
    spacing: face && face.textDef.step === 8 ? 4 : 1
    SmallText { face: root.face; align: root.align; text: root.face ? root.face.media : ""; color: root.face ? root.face.fg : "white" }
    SmallText { face: root.face; align: root.align; text: root.face ? root.face.notifText : ""; color: root.face ? root.face.accent : "white" }
}
