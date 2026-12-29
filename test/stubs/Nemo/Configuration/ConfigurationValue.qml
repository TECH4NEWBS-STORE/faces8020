import QtQuick 2.0
import "."
QtObject {
    id: c
    property string key
    property var defaultValue
    property var value
    property var stored: Dconf.db[key]
    property bool ready: false
    function pull() { var v = stored === undefined ? defaultValue : stored; if (value !== v) value = v }
    onStoredChanged: pull()
    onDefaultValueChanged: pull()
    onValueChanged: if (ready && value !== Dconf.db[key]) Dconf.set(key, value)
    Component.onCompleted: { pull(); ready = true }
}
