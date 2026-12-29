import QtQuick 2.6
import Nemo.DBus 2.0
// "Artist - Title" of the first MPRIS player that is playing; empty otherwise.
Item {
    id: root
    property bool lit
    property string text: ""
    property int _run: 0

    DBusInterface { id: bus; bus: DBus.SessionBus; service: "org.freedesktop.DBus"; path: "/org/freedesktop/DBus"; iface: "org.freedesktop.DBus" }
    DBusInterface { id: player; bus: DBus.SessionBus; path: "/org/mpris/MediaPlayer2"; iface: "org.freedesktop.DBus.Properties" }

    function poll() {
        var run = ++_run
        bus.call("ListNames", [], function (names) {
            var p = []
            for (var i = 0; i < names.length; i++)
                if (names[i].indexOf("org.mpris.MediaPlayer2.") === 0) p.push(names[i])
            ask(run, p, 0)
        }, function () { text = "" })
    }
    function ask(run, p, i) {
        if (run !== _run) return
        if (i >= p.length) { text = ""; return }
        player.service = p[i]
        player.call("Get", ["org.mpris.MediaPlayer2.Player", "PlaybackStatus"], function (s) {
            if (run !== _run) return
            if (s !== "Playing") { ask(run, p, i + 1); return }
            player.service = p[i]
            player.call("Get", ["org.mpris.MediaPlayer2.Player", "Metadata"], function (m) {
                if (run !== _run) return
                var title = m ? String(m["xesam:title"] || "") : "", artist = m ? m["xesam:artist"] : ""
                if (artist && typeof artist !== "string") artist = artist.length ? artist[0] : ""
                text = title && artist ? artist + " - " + title : title
            }, function () { text = "" })
        }, function () { ask(run, p, i + 1) })
    }
    Timer { interval: 5000; repeat: true; triggeredOnStart: true; running: root.lit; onTriggered: root.poll() }
}
