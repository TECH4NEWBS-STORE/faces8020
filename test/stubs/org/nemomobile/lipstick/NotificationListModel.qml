import QtQuick 2.0
QtObject { property int itemCount: 3; function get(i) { return [{category: "x-nemo.call.missed", itemCount: 2}, {category: "x-nemo.email"}, {category: "x-nemo.transfer.done"}][i] } }
