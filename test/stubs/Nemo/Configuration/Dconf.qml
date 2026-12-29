pragma Singleton
import QtQuick 2.0
// The fake dconf database, shared by the app and the face like the real one.
QtObject { property var db: ({}); function set(k, v) { var o = {}; for (var i in db) o[i] = db[i]; o[k] = v; db = o } }
