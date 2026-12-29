import QtQuick 2.6
// The time with seconds; ticks only while the screen is lit.
Item {
    id: root
    property Item face
    property date now: new Date()
    function read() { now = face && face.sample && face.sample.time ? face.sample.time : new Date() }
    onFaceChanged: read()
    Timer { interval: 1000; repeat: true; triggeredOnStart: true; running: !!root.face && root.face.lit; onTriggered: root.read() }
}
