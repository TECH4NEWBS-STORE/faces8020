.pragma library
// Resistor bands, Morse and month grids.
var BANDS = ["#101010", "#8a4a20", "#e02020", "#ff8010", "#ffe020", "#20a040", "#2050e0", "#a040d0", "#808080", "#ffffff"]
// Four digits as a resistor: three figures and a multiplier
function ohms(s) {
    var v = parseInt(s.substring(0, 3), 10) * Math.pow(10, parseInt(s.charAt(3), 10)), u = ["", "k", "M", "G"], i = 0
    while (v >= 1000 && i < 3) { v /= 1000; i++ }
    return parseFloat(v.toPrecision(3)) + u[i]
}
function morse(digit) { var n = +digit, s = ""; for (var i = 1; i <= 5; i++) s += n <= 5 ? (i <= n ? "." : "-") : (i <= n - 5 ? "-" : "."); return s }
// One entry per time unit: -1 off, or the number of the digit being sent. Dot 1, dash 3, between digits 3, at the end 7.
function keying(text) {
    var out = []
    for (var d = 0; d < text.length; d++) {
        var m = morse(text.charAt(d))
        for (var i = 0; i < 5; i++) { for (var k = m.charAt(i) === "-" ? 3 : 1; k > 0; k--) out.push(d); out.push(-1) }
        out.push(-1, -1)
    }
    return out.concat([-1, -1, -1, -1])
}
// 42 cells: the day of the month or 0. first: 0 = weeks start on Sunday, 1 = Monday
function month(y, m, first) {
    var lead = (new Date(y, m, 1).getDay() - first + 7) % 7, days = new Date(y, m + 1, 0).getDate(), out = []
    for (var i = 0; i < 42; i++) out.push(i < lead || i >= lead + days ? 0 : i - lead + 1)
    return out
}
