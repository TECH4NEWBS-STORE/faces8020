import QtQuick 2.6
// A camper van on a desert road at dusk, with a bag on the roof for every notification.
Item {
    property Item face
    property alias n: game.n
    Cabinet { id: game; game: "roadtrip"; face: parent.face }
    StatusRow { face: parent.face; y: 4 }
    Clock { face: parent.face; cy: 36; maxH: 30 }
    InfoText { face: parent.face; cy: 149 }
}
