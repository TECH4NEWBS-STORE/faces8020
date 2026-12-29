import QtQuick 2.0
QtObject {
    property int bus; property string service; property string path; property string iface
    function call(m, args, ok, err) {
        if (m === "ListNames") ok(["org.x", "org.mpris.MediaPlayer2.a", "org.mpris.MediaPlayer2.b"])
        else if (args[1] === "PlaybackStatus") ok(service.slice(-1) === "b" ? "Playing" : "Paused")
        else ok({ "xesam:title": "Ocean Loader", "xesam:artist": ["Martin Galway"] })
    }
}
