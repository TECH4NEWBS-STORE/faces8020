import QtQuick 2.6
import Nemo.Configuration 1.0
import "Themes.js" as T
import "layouts"

// The outer display of the Commodore Callback 8020: 128 x 160, 16-bit colour. Lipstick loads this
// file because aux_display_view names it, and sets lit, ringing, callerNumber and callerName.
// Phone data comes in through Loaders, so if an OS update takes a module away only that piece of
// information goes missing instead of the whole screen.
Rectangle {
    id: face

    property bool lit
    property bool ringing
    property string callerNumber
    property string callerName

    // Set by the app's preview: a theme object, and made-up phone data.
    property var previewTheme: null
    property var sample: null

    readonly property var t: previewTheme ? T.complete(previewTheme) : T.parse(active.value)
    readonly property color fg: t.fg
    readonly property color accent: t.accent
    readonly property color bg: t.bg
    readonly property bool lightBg: 0.3 * bg.r + 0.59 * bg.g + 0.11 * bg.b > 0.5
    readonly property color dim: Qt.rgba((fg.r + bg.r) / 2, (fg.g + bg.g) / 2, (fg.b + bg.b) / 2, 1)

    // the text color, for layouts that write on white: too light turns black
    readonly property color ink: 0.3 * fg.r + 0.59 * fg.g + 0.11 * fg.b > 0.6 ? "#000000" : fg

    readonly property var clockDef: T.font(t.font)
    readonly property var textDef: T.font(clockDef.text || t.font)
    readonly property string clockFont: clockLoader.name
    readonly property string textFont: textLoader.name
    readonly property int small: textDef.small

    // time
    readonly property date now: sample && sample.time ? sample.time : (clock.item ? clock.item.time : fallback.time)
    readonly property bool twelve: t.time === "12" || (t.time === "phone" && phoneFormat.value === "12")
    readonly property int hour: now.getHours()
    readonly property string hh: { var h = twelve ? (hour % 12 || 12) : hour; return t.zero ? T.two(h) : "" + h }
    readonly property string mm: T.two(now.getMinutes())
    readonly property string ampm: twelve ? (hour < 12 ? "AM" : "PM") : ""
    readonly property bool monthFirst: {
        var f = Qt.locale().dateFormat(Locale.ShortFormat)
        return f.indexOf("M") < f.indexOf("d")
    }
    readonly property string dateText: T.dateText(now, t.date, monthFirst)

    // battery 0-100 or -1, signal 0-5 or -1 (no network)
    readonly property int battery: sample ? sample.battery : battery_.item ? battery_.item.level : -1
    readonly property bool charging: sample ? !!sample.charging : battery_.item ? battery_.item.charging : false
    readonly property int bars: sample ? sample.signal : signal_.item ? signal_.item.bars : -1
    readonly property int missed: !t.notif ? 0 : sample ? sample.missed : notifs.item ? notifs.item.missed : 0
    readonly property int others: !t.notif ? 0 : sample ? sample.others : notifs.item ? notifs.item.others : 0
    readonly property string media: !t.media ? "" : sample ? (sample.media || "") : media_.item ? media_.item.text : ""
    readonly property string notifText: {
        var a = []
        if (missed > 0) a.push(missed + " missed")
        if (others > 0) a.push(others + " new")
        return a.join(", ")
    }

    readonly property alias layoutItem: layout.item

    width: 128
    height: 160
    color: bg
    clip: true

    ConfigurationValue { id: active; key: T.KEY; defaultValue: "" }
    ConfigurationValue { id: phoneFormat; key: "/sailfish/i18n/lc_timeformat24h"; defaultValue: "24" }

    FontLoader { id: clockLoader; source: "fonts/" + face.clockDef.file }
    FontLoader { id: textLoader; source: "fonts/" + face.textDef.file }

    Loader { id: clock; source: "sources/Clock.qml"; onLoaded: item.lit = Qt.binding(function () { return face.lit }) }
    Loader { id: battery_; active: !face.sample; source: "sources/Battery.qml" }
    Loader { id: signal_; active: !face.sample; source: "sources/Signal.qml" }
    Loader { id: notifs; active: !face.sample && face.t.notif; source: "sources/Notifications.qml"
             onLoaded: item.lit = Qt.binding(function () { return face.lit }) }
    Loader { id: media_; active: !face.sample && face.t.media; source: "sources/Media.qml"
             onLoaded: item.lit = Qt.binding(function () { return face.lit }) }
    Timer {
        id: fallback
        property date time: new Date()
        interval: 1000; repeat: true; triggeredOnStart: true
        running: face.lit && clock.status === Loader.Error
        onTriggered: time = new Date()
    }

    Backdrop { anchors.fill: parent; face: face }

    Loader {
        id: layout
        anchors.fill: parent
        visible: !face.ringing
        source: "layouts/" + (T.find(T.LAYOUTS, face.t.layout) ? face.t.layout : "digital") + ".qml"
        onLoaded: item.face = face
    }

    // A ringing call always takes over, whatever the face looks like.
    Loader {
        anchors.fill: parent
        active: face.ringing
        source: "layouts/CallView.qml"
        onLoaded: item.face = face
    }

    ScanLines { anchors.fill: parent; visible: face.t.pattern === "scanlines" }
}
