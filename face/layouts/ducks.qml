import QtQuick 2.6
// A duck takes her family across four lanes to the pond. One more duckling for every notification.
Item {
    property Item face
    property alias n: game.n
    Cabinet { id: game; game: "ducks"; face: parent.face }
    StatusRow { face: parent.face; y: 4 }
    Clock { face: parent.face; cy: 35; maxH: 28 }
    InfoText { face: parent.face; cy: 151 }
}
