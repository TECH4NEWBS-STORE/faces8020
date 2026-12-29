import QtQuick 2.6
// A mouse gathers seeds in a hedge maze while a cat strolls after it. Cheese for every notification.
Item {
    property Item face
    property alias n: game.n
    Cabinet { id: game; game: "hedge"; face: parent.face }
    StatusRow { face: parent.face; y: 4 }
    Clock { face: parent.face; cx: 63.5; cy: 78.5; maxW: 84; maxH: 28 }
    InfoText { face: parent.face; cy: 149 }
}
