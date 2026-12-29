.pragma library
// Levels for the Dungeon face: two rooms and a corridor on 16 x 9 characters.
var W = 16, H = 9
function rng(seed) { var s = (seed * 7919 + 12345) % 2147483647; return function (n) { s = s * 48271 % 2147483647; return Math.floor(s / 7) % n } }
function level(seed, things) {
    var r = rng(seed), g = [], x, y, i
    for (i = 0; i < W * H; i++) g.push(" ")
    function room(x0, y0, w, h) {
        for (var y = 0; y < h; y++) for (var x = 0; x < w; x++)
            g[(y0 + y) * W + x0 + x] = y === 0 || y === h - 1 ? "-" : x === 0 || x === w - 1 ? "|" : "."
        return { x: x0, y: y0, w: w, h: h }
    }
    var aw = 5 + r(3), ah = 5 + r(5), bw = 5 + r(2), bh = 5 + r(5)
    var a = room(r(8 - aw), r(10 - ah), aw, ah), b = room(10 + r(7 - bw), r(10 - bh), bw, bh)
    var ya = a.y + 1 + r(a.h - 2), yb = b.y + 1 + r(b.h - 2), mid = 7 + r(3)
    g[ya * W + a.x + a.w - 1] = "+"; g[yb * W + b.x] = "+"
    for (x = a.x + a.w; x <= mid; x++) g[ya * W + x] = "#"
    for (x = mid; x < b.x; x++) g[yb * W + x] = "#"
    for (y = Math.min(ya, yb); y <= Math.max(ya, yb); y++) g[y * W + mid] = "#"
    function floor(q) { return (q.y + 1 + r(q.h - 2)) * W + q.x + 1 + r(q.w - 2) }
    var start = floor(a), stairs = floor(b), items = {}
    g[stairs] = ">"
    for (i = 0; i < things.length; i++) for (var tries = 0; tries < 60; tries++) {
        var c = floor(i % 2 ? b : a)
        if (c !== start && c !== stairs && !items[c]) { items[c] = things.charAt(i); break }
    }
    return { g: g, at: start, stairs: stairs, items: items, seen: {}, rooms: [a, b] }
}
// The first step of the shortest way to the nearest thing, or to the stairs when nothing is left. -1: none.
function next(l) {
    var hunt = Object.keys(l.items).length > 0, from = {}, q = [l.at], i = 0
    from[l.at] = -1
    while (i < q.length) {
        var c = q[i++]
        if (c !== l.at && (hunt ? l.items[c] : c === l.stairs)) { while (from[c] !== l.at) c = from[c]; return c }
        var x = c % W, y = Math.floor(c / W)
        var n = [x > 0 ? c - 1 : -1, x < W - 1 ? c + 1 : -1, y > 0 ? c - W : -1, y < H - 1 ? c + W : -1]
        for (var k = 0; k < 4; k++) if (n[k] >= 0 && from[n[k]] === undefined && ".+#>".indexOf(l.g[n[k]]) >= 0) { from[n[k]] = c; q.push(n[k]) }
    }
    return -1
}
function look(l) {
    var x = l.at % W, y = Math.floor(l.at / W)
    function see(x0, y0, x1, y1) {
        for (var j = Math.max(0, y0); j <= Math.min(H - 1, y1); j++) for (var i = Math.max(0, x0); i <= Math.min(W - 1, x1); i++) l.seen[j * W + i] = true
    }
    see(x - 1, y - 1, x + 1, y + 1)
    l.rooms.forEach(function (q) {      // rooms are lit: all of it from the door on
        if (x >= q.x && x < q.x + q.w && y >= q.y && y < q.y + q.h) see(q.x, q.y, q.x + q.w - 1, q.y + q.h - 1)
    })
}
// One turn; false when the level is done
function turn(l) {
    look(l)
    if (l.at === l.stairs && Object.keys(l.items).length === 0) return false
    var n = next(l)
    if (n < 0) return false
    if (l.items[n]) delete l.items[n]; else l.at = n      // the first blow, then the step
    look(l)
    return true
}
function view(l) { return l.g.map(function (c, i) { return !l.seen[i] ? " " : i === l.at ? "@" : l.items[i] || c }) }
