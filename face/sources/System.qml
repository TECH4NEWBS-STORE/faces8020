import QtQuick 2.6
// Kernel, uptime, load and memory, straight from /proc. Read only while the screen is lit.
Item {
    id: root
    property bool lit
    property string kernel: ""
    property real uptime: -1        // seconds
    property string load: ""
    property int mem: -1            // percent in use

    function read(path, done) {
        var x = new XMLHttpRequest()
        x.onreadystatechange = function () { if (x.readyState === XMLHttpRequest.DONE && x.responseText) done(x.responseText) }
        x.open("GET", "file://" + path)
        x.send()
    }
    function refresh() {
        read("/proc/sys/kernel/osrelease", function (s) { kernel = (/^[0-9.]*[0-9]/.exec(s) || [""])[0] })
        read("/proc/uptime", function (s) { uptime = parseFloat(s) })
        read("/proc/loadavg", function (s) { load = s.split(" ")[0] })
        read("/proc/meminfo", function (s) {
            var t = /MemTotal:\s+(\d+)/.exec(s), a = /MemAvailable:\s+(\d+)/.exec(s)
            if (t && a) mem = Math.round(100 - 100 * a[1] / t[1])
        })
    }
    Timer { interval: 5000; repeat: true; triggeredOnStart: true; running: root.lit; onTriggered: root.refresh() }
}
