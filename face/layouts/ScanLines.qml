import QtQuick 2.6
Item {
    Repeater { model: parent.visible ? 80 : 0; Rectangle { y: index * 2 + 1; width: 128; height: 1; color: "#000000"; opacity: 0.35 } }
}
