import QtQuick 2.6
import org.nemomobile.lipstick 0.1
// Counts what is in the notification list. Only works inside lipstick.
Item {
    id: root
    property bool lit
    property int missed: 0
    property int others: 0

    function refresh() {
        var m = 0, o = 0
        for (var i = 0; i < list.itemCount; i++) {
            var n = list.get(i)
            if (!n) continue
            var c = n.category || ""
            if (c.indexOf("x-nemo.system-update") === 0 || c.indexOf("x-nemo.transfer") === 0) continue
            var k = Math.max(1, n.itemCount || 1)
            if (c.indexOf("x-nemo.call.missed") === 0) m += k; else o += k
        }
        missed = m; others = o
    }
    onLitChanged: refresh()
    Component.onCompleted: refresh()
    NotificationListModel { id: list; onItemCountChanged: root.refresh() }
    Timer { interval: 10000; repeat: true; running: root.lit; onTriggered: root.refresh() }
}
