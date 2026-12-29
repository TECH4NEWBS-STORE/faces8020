.pragma library
// The sums behind the nerdier faces.

// Moon: 0 new, 0.25 first quarter, 0.5 full, 0.75 last quarter. Mean phase, within about 14 hours of the true one.
function moon(d) {
    var p = (d.getTime() - 947182440000) / 86400000 / 29.530588853
    return p - Math.floor(p)
}
function moonName(p) {
    return ["New moon", "Waxing crescent", "First quarter", "Waxing gibbous", "Full moon", "Waning gibbous", "Last quarter", "Waning crescent"][Math.floor(p * 8 + 0.5) % 8]
}
function moonLight(p) { return Math.round(50 * (1 - Math.cos(2 * Math.PI * p))) }

function dayNumber(y, m, d) { return Math.round(Date.UTC(y, m, d) / 86400000) }
function dayOfYear(d) { return dayNumber(d.getFullYear(), d.getMonth(), d.getDate()) - dayNumber(d.getFullYear(), 0, 0) }
// ISO 8601: the week belongs to the year its Thursday is in
function isoWeek(d) {
    var n = dayNumber(d.getFullYear(), d.getMonth(), d.getDate()), thu = n - (d.getDay() + 6) % 7 + 3
    var y = new Date(thu * 86400000).getUTCFullYear()
    return Math.floor((thu - dayNumber(y, 0, 1)) / 7) + 1
}
function daysTo2038(d) { return Math.max(0, Math.floor((2147483647000 - d.getTime()) / 86400000)) }

function upText(s) {
    if (s < 0) return ""
    var m = Math.floor(s / 60), h = Math.floor(m / 60), d = Math.floor(h / 24)
    return d > 0 ? d + "d " + (h % 24) + "h" : h > 0 ? h + "h " + (m % 60) + "m" : m + "m"
}

// Conway's Game of Life on a W x H board whose edges meet. Cells: 0 dead, 1 alive, 2 just born.
var W = 42, H = 26
var GLYPHS = {
    "0": ["###", "# #", "# #", "# #", "###"], "1": [" # ", "## ", " # ", " # ", "###"], "2": ["###", "  #", "###", "#  ", "###"],
    "3": ["###", "  #", "###", "  #", "###"], "4": ["# #", "# #", "###", "  #", "  #"], "5": ["###", "#  ", "###", "  #", "###"],
    "6": ["###", "#  ", "###", "# #", "###"], "7": ["###", "  #", "  #", "  #", "  #"], "8": ["###", "# #", "###", "# #", "###"],
    "9": ["###", "# #", "###", "  #", "###"], ":": ["   ", " # ", "   ", " # ", "   "]
}
function seed(text) {
    var b = [], i, x, y
    for (i = 0; i < W * H; i++) b.push(0)
    var left = Math.floor((W - (text.length * 8 - 2)) / 2), top = Math.floor((H - 10) / 2)
    for (i = 0; i < text.length; i++) {
        var g = GLYPHS[text.charAt(i)]
        if (g) for (y = 0; y < 10; y++) for (x = 0; x < 6; x++)
            if (g[y >> 1].charAt(x >> 1) === "#") b[(top + y) * W + left + i * 8 + x] = 1
    }
    // two gliders keep things lively
    var glider = [[1, 0], [2, 1], [0, 2], [1, 2], [2, 2]]
    glider.forEach(function (c) { b[(1 + c[1]) * W + 1 + c[0]] = 1; b[(H - 2 - c[1]) * W + W - 2 - c[0]] = 1 })
    return b
}
function step(b) {
    var o = []
    for (var y = 0; y < H; y++) {
        var u = ((y + H - 1) % H) * W, m = y * W, d = ((y + 1) % H) * W
        for (var x = 0; x < W; x++) {
            var l = (x + W - 1) % W, r = (x + 1) % W
            var n = (b[u + l] ? 1 : 0) + (b[u + x] ? 1 : 0) + (b[u + r] ? 1 : 0) + (b[m + l] ? 1 : 0) + (b[m + r] ? 1 : 0)
                  + (b[d + l] ? 1 : 0) + (b[d + x] ? 1 : 0) + (b[d + r] ? 1 : 0)
            o.push(b[m + x] ? (n === 2 || n === 3 ? 1 : 0) : n === 3 ? 2 : 0)
        }
    }
    return o
}
function key(b) { return b.map(function (c) { return c ? 1 : 0 }).join("") }
