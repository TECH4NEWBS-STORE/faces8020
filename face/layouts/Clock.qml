import QtQuick 2.6
// The time, centered on cx, cy and never larger than maxW x maxH at the "large" setting.
FitText {
    property Item face
    property real cx: 64
    property real cy: 60
    property real maxW: 116
    property real maxH: 40
    readonly property real k: !face ? 1 : face.t.size === "s" ? 0.6 : face.t.size === "m" ? 0.8 : 1
    x: cx - width / 2; y: cy - height / 2
    text: face ? face.hh + ":" + face.mm : ""
    measure: "88:88"
    maxWidth: maxW * k; maxHeight: maxH * k
    step: face ? face.clockDef.step : 1
    color: face ? face.fg : "white"
    family: face ? face.clockFont : ""
}
