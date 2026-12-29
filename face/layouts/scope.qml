import QtQuick 2.6
// A two-channel oscilloscope wired to the phone itself: processor and memory, the last ten seconds.
Item {
    id: root
    property Item face
    readonly property var sys: face && face.sample && face.sample.scope ? face.sample.scope : live.item
    readonly property var cpu: sys ? sys.cpu : []
    readonly property var mem: sys ? sys.mem : []
    readonly property var n: live.item ? live.item.count : 0
    readonly property color one: face ? face.accent : "yellow"
    readonly property color two: face ? face.fg : "cyan"
    Loader { id: live; source: "../sources/Cpu.qml"; onLoaded: item.lit = Qt.binding(function () { return !!root.face && root.face.lit && !(root.face.sample && root.face.sample.scope) }) }
    StatusRow { face: root.face; y: 5 }
    Rectangle { x: 2; y: 18; width: 124; height: 66; radius: 4; color: "#04140c"; border.width: 1; border.color: "#607068" }
    Item {
        id: tube
        x: 4; y: 21; width: 120; height: 60; clip: true
        Repeater { model: 9; Rectangle { x: 12 * (index + 1); width: 1; height: 60; color: "#50a080"; opacity: index === 4 ? 0.6 : 0.25 } }
        Repeater { model: 4; Rectangle { y: 12 * (index + 1); width: 120; height: 1; color: "#50a080"; opacity: 0.25 } }
        Repeater {
            model: 2
            Item {
                id: trace
                readonly property var v: index ? root.cpu : root.mem
                readonly property color c: index ? root.one : root.two
                Repeater {
                    model: 40
                    Item {
                        readonly property int k: trace.v.length - 41 + index
                        readonly property real a: k >= 0 ? 57 - trace.v[k] * 0.56 : 0
                        readonly property real b: k >= 0 ? 57 - trace.v[k + 1] * 0.56 : 0
                        visible: k >= 0; x: index * 3; y: Math.round(Math.min(a, b))
                        Rectangle { y: -2; width: 3; height: Math.round(Math.abs(parent.a - parent.b)) + 6; color: trace.c; opacity: 0.2 }
                        Rectangle { y: 0; width: 1; height: Math.round(Math.abs(parent.a - parent.b)) + 2; color: trace.c }
                        Rectangle { y: parent.b > parent.a ? Math.round(parent.b - parent.a) : 0; width: 3; height: 2; color: trace.c }
                    }
                }
            }
        }
    }
    SmallText { face: root.face; x: 3; width: 58; y: Math.round(92 - height / 2); align: Text.AlignLeft; color: root.one; text: root.cpu.length ? "CPU " + Math.round(root.cpu[root.cpu.length - 1]) + "%" : "CPU" }
    SmallText { face: root.face; x: 61; width: 64; y: Math.round(92 - height / 2); align: Text.AlignRight; color: root.two; text: root.mem.length ? "MEM " + Math.round(root.mem[root.mem.length - 1]) + "%" : "MEM" }
    Clock { face: root.face; cy: 112; maxH: 19 }
    SmallText { face: root.face; x: 4; width: 120; y: Math.round(133 - height / 2); opacity: 0.75
                text: root.sys ? ((root.sys.ghz > 0 ? root.sys.ghz.toFixed(1) + "G " : "") + (root.sys.load ? "load " + root.sys.load : "")).trim() : "" }
    SmallText { face: root.face; x: 6; width: 116; y: Math.round(149 - height / 2)
                text: !root.face ? "" : root.face.notifText || root.face.media || (root.face.dateText + "  " + root.face.ampm).trim() }
}
