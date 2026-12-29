import QtQuick 2.6
// A space tug catches drifting jellyfish in bubbles. Pink ones for notifications.
Item {
    property Item face
    property alias n: game.n
    Cabinet { id: game; game: "jellies"; face: parent.face }
    StatusRow { face: parent.face; y: 4 }
    Clock { face: parent.face; cy: 36; maxH: 28 }
    InfoText { face: parent.face; cy: 149 }
}
