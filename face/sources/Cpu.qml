import QtQuick 2.6
// Processor and memory use over the last ten seconds, from /proc. Read only while the screen is lit.
Item {
    id: root
    property bool lit
    property var cpu: []            // percent, newest last
    property var mem: []
    property string load: ""
    property real ghz: 0
    property var last: null
    property int count: 0

    function read(path, done) {
        var x = new XMLHttpRequest()
        x.onreadystatechange = function () { if (x.readyState === XMLHttpRequest.DONE && x.responseText) done(x.responseText) }
        x.open("GET", "file://" + path)
        x.send()
    }
    function push(list, v) { return list.slice(-40).concat([Math.max(0, Math.min(100, v))]) }
    onLitChanged: last = null       // do not average over the time in the dark
    Timer {
        interval: 250; repeat: true; triggeredOnStart: true; running: root.lit
        onTriggered: {
            root.read("/proc/stat", function (s) {
                var f = s.split("\n")[0].split(/\s+/).slice(1, 9).map(Number), all = f.reduce(function (a, b) { return a + b }, 0), idle = f[3] + f[4]
                if (root.last && all > root.last[0]) root.cpu = root.push(root.cpu, 100 - 100 * (idle - root.last[1]) / (all - root.last[0]))
                root.last = [all, idle]
            })
            root.read("/proc/meminfo", function (s) {
                var t = /MemTotal:\s+(\d+)/.exec(s), a = /MemAvailable:\s+(\d+)/.exec(s)
                if (t && a) root.mem = root.push(root.mem, 100 - 100 * a[1] / t[1])
            })
            if (root.count++ % 8 === 0) {
                root.read("/proc/loadavg", function (s) { root.load = s.split(" ")[0] })
                root.read("/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq", function (s) { root.ghz = parseInt(s, 10) / 1e6 || 0 })
            }
        }
    }
}
