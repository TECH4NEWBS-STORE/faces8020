import QtQuick 2.6
// Text as large as fits in maxWidth x maxHeight, in whole steps for pixel fonts. Digits are
// measured as 8s, so the size doesn't change from minute to minute.
Text {
    id: root
    property real maxWidth: 116
    property real maxHeight: 60
    property int step: 1
    property string family      // apart from font, or size and font would depend on each other
    font.family: family
    property string measure: text.replace(/[0-9]/g, "8")
    readonly property real _raw: Math.min(100 * maxWidth / Math.max(1, m.advanceWidth), 100 * maxHeight / Math.max(1, m.tightBoundingRect.height))
    font.pixelSize: Math.max(8, Math.floor(_raw / step) * step)
    renderType: Text.NativeRendering
    TextMetrics { id: m; font.family: root.family; font.pixelSize: 100; text: root.measure || "8" }
}
