import QtQuick 2.6
// A mole digs one tunnel an hour, a step every minute. A letter in the ground for every notification.
Item {
    property Item face
    property alias n: game.n
    Cabinet { id: game; game: "mole"; face: parent.face }
    StatusRow { face: parent.face; y: 4 }
    Clock { face: parent.face; cy: 36; maxH: 28 }
    InfoText { face: parent.face; cy: 149 }
}
