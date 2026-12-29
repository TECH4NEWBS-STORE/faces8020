import QtQuick 2.6
// The last line of a face: what is waiting, else what is playing, else the date.
SmallText {
    property real cy: 147
    x: 6; width: 116; y: Math.round(cy - height / 2)
    text: !face ? "" : face.notifText || face.media || (face.dateText + "  " + face.ampm).trim()
}
