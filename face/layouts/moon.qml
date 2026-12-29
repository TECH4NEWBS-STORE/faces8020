import QtQuick 2.6
import "Nerd.js" as N
// Tonight's moon, as it stands (northern hemisphere).
Item {
    id: root
    property Item face
    readonly property real p: face ? N.moon(face.now) : 0.3
    readonly property int r: 27
    StatusRow { face: root.face }
    Item {
        x: 64; y: 51
        Repeater { model: 3; Rectangle { readonly property int q: root.r + 3 + index * 4; x: -q; y: -q; width: 2 * q; height: 2 * q; radius: q; color: root.face ? root.face.accent : "white"; opacity: 0.05 * N.moonLight(root.p) / 60; antialiasing: true } }
        Rectangle { x: -root.r; y: x; width: 2 * root.r; height: width; radius: root.r; color: root.face ? root.face.accent : "white"; opacity: 0.13; antialiasing: true }
        Repeater {      // the lit part, a strip per row
            model: 2 * root.r
            Rectangle {
                readonly property real w: Math.sqrt(root.r * root.r - Math.pow(index - root.r + 0.5, 2))
                readonly property real edge: w * Math.cos(2 * Math.PI * root.p)
                x: root.p < 0.5 ? edge : -w; y: index - root.r
                width: root.p < 0.5 ? w - edge : w - edge; height: 1
                color: root.face ? root.face.accent : "white"; antialiasing: true
            }
        }
        Repeater {      // seas and craters
            model: [[-13, -14, 13], [2, -17, 9], [-19, 0, 10], [6, -4, 12], [-6, 9, 8], [9, 12, 6], [-1, 20, 4], [-12, 15, 4]]
            Rectangle { x: modelData[0]; y: modelData[1]; width: modelData[2]; height: width; radius: width / 2; color: "#000000"; opacity: 0.14; antialiasing: true }
        }
    }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(89 - height / 2); color: root.face ? root.face.accent : "white"; text: N.moonName(root.p) + " " + N.moonLight(root.p) + "%" }
    Clock { face: root.face; cy: 113; maxH: 28 }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(145 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
