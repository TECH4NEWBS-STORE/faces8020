.pragma library
.import "Dungeon.js" as D
// Five small games that play themselves. Characters, levels and rules are made for this project.
// start(game, o) makes a state, tick(s, o) moves it on by a tenth of a second, paint(c, s, o) draws it.
// o: hour, minute, battery, waiting (notifications), day (any number that changes daily)

function art(c, rows, x, y, px, colors, flip) {      // colors: { character: color }
    x = Math.round(x); y = Math.round(y)
    for (var j = 0; j < rows.length; j++) {
        var r = rows[j], i = 0, w = r.length
        while (i < w) {
            var ch = r.charAt(i), s = i
            while (i < w && r.charAt(i) === ch) i++
            if (ch !== " ") { c.fillStyle = colors[ch]; c.fillRect(x + (flip ? w - i : s) * px, y + j * px, (i - s) * px, px) }
        }
    }
}
function box(c, color, x, y, w, h) { if (w > 0 && h > 0) { c.fillStyle = color; c.fillRect(Math.round(x), Math.round(y), Math.round(w) || 1, Math.round(h) || 1) } }
function start(game, o) { return GAMES[game].start(o) }
function tick(game, s, o) { s.n++; GAMES[game].tick(s, o) }
function paint(game, c, s, o) { GAMES[game].paint(c, s, o) }

// --- Hedge Maze: a mouse gathers seeds, a cat strolls after it. A new maze every time it is done, or after two minutes: the cat can guard the only way through.
var MW = 17, MH = 17
function lawn(x, y) { return x >= 2 && x <= 14 && y >= 6 && y <= 10 }
function ways(s, i) { return [i - 1, i + 1, i - MW, i + MW].filter(function (k) { return s.open[k] }) }
function distances(s, from) {
    var d = {}, q = [from], i = 0
    d[from] = 0
    while (i < q.length) { var a = q[i++]; ways(s, a).forEach(function (b) { if (d[b] === undefined) { d[b] = d[a] + 1; q.push(b) } }) }
    return d
}
function maze(seed, waiting) {
    var r = D.rng(seed), s = { n: 0, seed: seed, open: {}, food: {}, left: false, catLeft: false }, x, y, i
    var stack = [MW + 1]
    s.open[MW + 1] = true
    function fresh(i, closed) {
        var x = i % MW, y = Math.floor(i / MW), out = []
        ;[[-1, 0], [1, 0], [0, -1], [0, 1]].forEach(function (v) {
            var a = x + 2 * v[0], b = y + 2 * v[1], k = b * MW + a, wall = (y + v[1]) * MW + x + v[0]
            if (a > 0 && b > 0 && a < MW && b < MH && !lawn(a, b) && (closed ? !s.open[k] : !s.open[wall])) out.push([k, wall])
        })
        return out
    }
    while (stack.length) {
        var f = fresh(stack[stack.length - 1], true)
        if (!f.length) { stack.pop(); continue }
        var p = f[r(f.length)]
        s.open[p[0]] = s.open[p[1]] = true; stack.push(p[0])
    }
    for (y = 1; y < MH; y += 2) for (x = 1; x < MW; x += 2) {      // no dead ends to be caught in
        i = y * MW + x
        if (s.open[i] && ways(s, i).length < 2) { var g = fresh(i, false); s.open[g[r(g.length)][1]] = true }
        if (s.open[i]) s.food[i] = 1
    }
    s.mouse = s.was = MW + 1; s.cat = s.catWas = MW * MH - MW - 2
    delete s.food[s.mouse]
    var spots = Object.keys(s.food)
    for (i = 0; i < Math.min(8, waiting); i++) s.food[spots.splice(r(spots.length), 1)[0]] = 2
    return s
}
function mazeTurn(s) {
    s.was = s.mouse; s.turns = (s.turns || 0) + 1
    if (s.turns % 2) {
        s.catWas = s.cat
        var m = distances(s, s.mouse)
        // now and then it loses interest and wanders off, or it would sit on the last seed for good
        if (s.turns % 70 > 35) {
            var spots = Object.keys(s.open), t = distances(s, spots[D.rng(s.seed + 31 * Math.floor(s.turns / 70))(spots.length)])
            ways(s, s.cat).forEach(function (k) { if (t[k] < t[s.cat] && m[k] > 1) s.cat = k })
        }
        else if (m[s.cat] > 2) ways(s, s.cat).forEach(function (k) { if (m[k] < m[s.cat] && m[k] > 1) s.cat = k })
        if (s.cat % MW !== s.catWas % MW) s.catLeft = s.cat % MW < s.catWas % MW
    }
    // the nearest food that isn't past the cat; failing that, away
    var danger = distances(s, s.cat), from = {}, q = [s.mouse], i = 0, goal = -1
    from[s.mouse] = -1
    while (i < q.length && goal < 0) {
        var a = q[i++]
        if (s.food[a]) { goal = a; break }
        ways(s, a).forEach(function (b) { if (from[b] === undefined && danger[b] > 2) { from[b] = a; q.push(b) } })
    }
    if (goal >= 0) { while (from[goal] !== s.mouse && from[goal] !== -1) goal = from[goal]; s.mouse = goal }
    else ways(s, s.mouse).forEach(function (k) { if (danger[k] > danger[s.mouse]) s.mouse = k })
    if (s.mouse % MW !== s.was % MW) s.left = s.mouse % MW < s.was % MW
    delete s.food[s.mouse]
}
var MOUSE = ["  oo  ", " gggg ", "ggggkg", "pgggg "]
var CAT = ["o  o  o", "o  oooo", " ooowko", " oooooo", " o o o "]
function mazePaint(c, s, o) {
    var X = 4, Y = 19, x, y, i, k = (s.n % 3) / 3, k2 = ((s.n % 3) + (s.turns % 2 ? 0 : 3)) / 6
    box(c, "#d8c8a0", X, Y, MW * 7, MH * 7)
    for (y = 0; y < MH; y++) for (x = 0; x < MW; x++) {
        i = y * MW + x
        if (s.open[i] || (lawn(x, y))) continue
        var e = x
        while (e + 1 < MW && !s.open[y * MW + e + 1] && !lawn(e + 1, y)) e++
        box(c, "#1c6c3c", X + x * 7, Y + y * 7, (e - x + 1) * 7, 7)
        for (; x <= e; x++) { box(c, "#38a058", X + x * 7 + (x * 3 + y) % 4, Y + y * 7 + 1 + (x + y) % 2, 2, 1); if ((x * 7 + y * 5) % 9 === 0) box(c, "#ff90c0", X + x * 7 + 3, Y + y * 7 + 3, 2, 2) }
    }
    box(c, "#0c3c24", X + 14, Y + 42, 91, 35)
    for (i in s.food) {
        x = X + (i % MW) * 7; y = Y + Math.floor(i / MW) * 7
        if (s.food[i] === 2) { box(c, "#ffb000", x + 1, y + 2, 5, 4); box(c, "#905000", x + 3, y + 3, 1, 1) } else { box(c, "#704020", x + 3, y + 2, 1, 3) }
    }
    function at(a, b, k) { return [X + ((a % MW) * (1 - k) + (b % MW) * k) * 7, Y + (Math.floor(a / MW) * (1 - k) + Math.floor(b / MW) * k) * 7] }
    var p = at(s.catWas, s.cat, Math.min(1, k2)); art(c, CAT, p[0], p[1] + 1, 1, { o: "#c04810", w: "#ffffff", k: "#000000" }, s.catLeft)
    p = at(s.was, s.mouse, k); art(c, MOUSE, p[0], p[1] + 1, 1, { o: "#ff80a0", g: "#506078", k: "#000000", p: "#ff80a0" }, s.left)
}

// --- Mole Hill: one cell of tunnel a minute, a new burrow every hour.
var MOLE = ["  mmmm  ", " mmmmmm ", "mmmmwkmm", "mmmmmmmp", "mmmmmmm ", " hh  hh "]
var BURIED = [[["  w  ", " w w ", "w w w", " w w ", "  w  "], "#60f0ff"], [["ww   ww", " wwwww ", "ww   ww"], "#f0e8d0"], [[" www ", "ww ww", "w www", "wwww ", " ww  "], "#e0b080"],
              [["w  ww ", "wwwwww", "w wwww", "  wwww"], "#a0e0a0"], [["wwwww", "w www", "w  ww", "wwwww", " www "], "#ffd860"]]
var LETTER = ["wwwwwww", "wrwwwrw", "wwrwrww", "wwwrwww", "wwwwwww"]
function burrow(o) {
    var r = D.rng(o.day * 24 + o.hour + 3), path = [], x = 1 + r(2), left = false, y, end
    for (y = 0; y < 9; y += 2) {
        end = left ? 1 + r(2) : 13 + r(2)
        for (; x !== end; x += left ? -1 : 1) path.push([x, y])
        path.push([x, y]); path.push([x, y + 1]); left = !left
    }
    if (o.hour % 2) path = path.map(function (p) { return [15 - p[0], p[1]] })
    var things = []
    for (var i = 0; i < 4; i++) things.push([12 + i * 28 + r(12), 73 + 16 * i, r(BURIED.length)])
    return { n: 0, key: o.day * 24 + o.hour, path: path.slice(0, 60), things: things }
}
function molePaint(c, s, o) {
    var light = o.hour >= 7 && o.hour < 19, dusk = !light && (o.hour === 6 || o.hour === 19), i, p
    var sky = light ? ["#3080d0", "#4898dc", "#68b0e8"] : dusk ? ["#403070", "#804880", "#d07060"] : ["#080c28", "#101840", "#1c2858"]
    for (i = 0; i < 3; i++) box(c, sky[i], 0, i * 20, 128, 20)
    if (!light) for (i = 0; i < 14; i++) box(c, "#c0c8f0", (i * 47 + 9) % 128, (i * 23 + 3) % 50, 1, 1)
    for (i = 0; i < 6; i++) box(c, ["#584070", "#4c3868", "#403060", "#342854", "#2c2248", "#241c3c"][i], 0, 60 + i * 17, 128, 17)
    box(c, "#50b048", 0, 58, 128, 4); for (i = 0; i < 32; i++) box(c, "#50b048", i * 4 + i % 3, 56, 1, 2)
    for (i = 0; i < 60; i++) box(c, i % 2 ? "#705488" : "#201838", (i * 53 + 7) % 126, 65 + (i * 37) % 92, 2, 1)
    s.things.forEach(function (t) { art(c, BURIED[t[2]][0], t[0], t[1], 1, { w: BURIED[t[2]][1] }) })
    for (i = 0; i < Math.min(8, o.waiting); i++) art(c, LETTER, 6 + i * 15, 73 + (i * 3 % 4) * 16, 1, { w: "#ffffff", r: "#e04040" })
    var head = Math.min(59, o.minute)
    function at(k) { return [s.path[k][0] * 8, 64 + s.path[k][1] * 8] }
    p = at(0); box(c, "#140e24", p[0], 57, 8, 8)
    art(c, ["   dd   ", " dddddd ", "dddddddd"], p[0] - 9, 55, 1, { d: "#806098" })
    for (i = 0; i <= head; i++) { p = at(i); box(c, "#140e24", p[0], p[1], 8, 8) }
    p = at(head)
    var q = head ? at(head - 1) : [p[0], p[1] - 8], dig = s.n % 8 < 4 ? 0 : 1, flip = p[0] < q[0] || (p[0] === q[0] && p[0] > 64)
    art(c, MOLE, p[0] + (flip ? dig : -dig), p[1] + 2 - (s.n % 4 < 2 ? 0 : 1), 1, { m: "#a8a0b0", w: "#ffffff", k: "#000000", p: "#ff80a0", h: "#ffb0b0" }, flip)
    for (i = 0; i < 3; i++) box(c, "#c098d8", p[0] + (flip ? -1 - (s.n + i * 3) % 6 : 8 + (s.n + i * 3) % 6), p[1] + 1 + (s.n * 2 + i * 3) % 6, 1, 1)
    if (head > 6) {      // a worm on its evening walk
        var w = Math.abs((s.n >> 2) % (2 * head - 6) - (head - 3))
        for (i = 0; i < 3; i++) { p = at(Math.max(0, Math.min(head - 2, w + i))); box(c, "#ff90a0", p[0] + 1, p[1] + 5 + (s.n + i * 2) % 4 / 2, 7, 2) }
    }
}

// --- Road Trip: a camper van at dusk. A bag on the roof for everything that waits.
var CACTUS = ["  g  ", "g g  ", "g g g", "ggg g", "  ggg", "  g  ", "  g  "]
var SIGN = ["yyyyy", "ykkky", "yyyyy", "  k  ", "  k  "]
var VAN = ["  wwwwwwwwwwwwww  ", " wwwwwwwwwwwwwwww ", " wbbbbbbbbbbbbbbw ", " wbbbbbbbbbbbbbbw ", " wbbbbbbbbbbbbbbw ", " wwwwwwwwwwwwwwww ", "tttttttttttttttttt", "trrttttttttttttrrt", "trrtttwwwwwwtttrrt",
           "tttttttttttttttttt", "ssssssssssssssssss", " kkk          kkk ", " kkk          kkk "]
function bend(n) { return 26 * Math.sin(n * 0.021) + 12 * Math.sin(n * 0.008 + 2) }
function roadPaint(c, s, o) {
    var n = s.n, i, y, z, cv = bend(n), pan = Math.round(n * 0.05 + 8 * Math.sin(n * 0.01))
    for (i = 0; i < 7; i++) box(c, ["#281848", "#3c2058", "#582868", "#803470", "#b04868", "#e06858", "#ff9850"][i], 0, i * 10, 128, 10)
    for (i = 0; i < 12; i++) box(c, "#d0c0ff", (i * 43 + 5) % 128, (i * 17 + 2) % 30, 1, 1)
    for (i = 0; i < 9; i++) box(c, "#fff0b0", 92 + (i < 2 || i > 6 ? 3 : i < 3 || i > 5 ? 1 : 0), 57 + i, i < 2 || i > 6 ? 5 : i < 3 || i > 5 ? 9 : 11, 1)
    for (i = 0; i < 6; i++) { var mx = ((i * 37 - pan) % 170 + 170) % 170 - 36; box(c, "#482050", mx, 63 - i % 3 * 3, 22 + i % 2 * 9, 10); box(c, "#482050", mx - 5, 67, 38, 4) }
    function mid(y) { z = (y - 69) / 67; return 64 + cv * (1 - z) * (1 - z) }
    for (y = 70; y < 137; y += 2) {
        z = (y - 68) / 68; var d = 9 / z + n * 0.9, band = Math.floor(d / 2) % 2, w = 3 + 52 * z, m = mid(y)
        box(c, band ? "#a05840" : "#90503c", 0, y, 128, 2)
        box(c, band ? "#f0e0c0" : "#b08870", m - w - 1 - 3 * z, y, 2 * w + 2 + 6 * z, 2)
        box(c, "#484058", m - w, y, 2 * w, 2)
        if (Math.floor(d / 3) % 2) box(c, "#ffe070", m - 2 * z, y, 4 * z, 2)
    }
    for (i = 5; i >= 0; i--) {      // the roadside, far things first
        var dist = i * 14 + 14 - (n * 0.9) % 14, id = i + Math.floor(n * 0.9 / 14), k = 9 / dist
        if (k > 1.1) continue
        y = 68 + 68 * k; var side = id % 2 ? 1 : -1, px = Math.max(1, Math.round(4 * k)), a = id % 5 === 0 ? SIGN : CACTUS
        art(c, a, mid(y) + side * (14 + 72 * k) - 2.5 * px, y - a.length * px, px, { g: "#287850", y: "#ffe070", k: "#302030" })
    }
    var vx = 46 - Math.round(cv * 0.25), vy = 107 + (n % 6 < 3 ? 0 : 1)
    box(c, "#30283c", vx - 1, vy + 24, 38, 3)
    for (i = 0; i < Math.min(8, o.waiting); i++) box(c, ["#ffd040", "#ff6080", "#60d0ff", "#90e060"][i % 4], vx + 3 + i % 4 * 8, vy - 5 - (i >> 2) * 5, 7, 5)
    art(c, VAN, vx, vy, 2, { w: "#f8f0e0", b: "#405878", t: "#18a098", r: "#ff3030", s: "#c0c0c8", k: "#181018" })
}

// --- Duck Crossing: a duck takes her family to the pond. Everybody stops for them.
var LANES = [{ y: 68, v: 1.1, kind: "bike" }, { y: 82, v: -1.7, kind: "van" }, { y: 96, v: 1.4, kind: "tram" }, { y: 110, v: -0.9, kind: "bike" }]
var RIDES = {
    bike: { w: 15, art: ["     hh        ", "     hh        ", "    ccc        ", "    cccccc     ", "    cc  s      ", " ks ss sss sk  ", "k sksssss k sk ", "k  sk    k   k ", " kkk      kkk  "] },
    van: { w: 24, art: ["  cccccccccccccccccc    ", " ccccccccccccccccccbbb  ", " cwwwwwwwwwccccccccbbbb ", " cwpwpwpwpwcccccccccbbb ", " cwwwwwwwwwccccccccccccc", " ccccccccccccccccccccccy", " cckkkcccccccccccckkkccc", "   kkk            kkk   "] },
    tram: { w: 46, art: ["                     ss                       ", "  cccccccccccccccccccccccccccccccccccccccccc  ", " cbbbbbbcbbbbbbcwwwwcbbbbbbcwwwwcbbbbbbcbbbbc ", " cbbbbbbcbbbbbbcwwwwcbbbbbbcwwwwcbbbbbbcbbbbc ",
                         " cccccccccccccccwwwwcccccccwwwwccccccccccccccc", " wwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwy", " cccccccccccccccccccccccccccccccccccccccccccc ", "    kkk  kkk                    kkk  kkk      "] }
}
var DUCK = ["  www ", "  wkwy", "w www ", "wwwww ", " www  "], DUCKLING = [" yy ", "ykyo", "yyy "]
function where(p, x) {      // p: steps from the reeds; first up, then away across the pond
    return p < 80 ? [x + 2 * Math.sin(p / 9), 140 - p] : [x + 2 * Math.sin(80 / 9) + p - 80, 60 + 1.4 * Math.sin(p / 5)]
}
function family(o, seed) { var r = D.rng(seed + 11); return { seed: seed, p: 0, x: 30 + r(50), kids: 2 + Math.min(6, o.waiting) } }
function ducksIn(s, l) {
    for (var i = 0; i <= s.duck.kids; i++) { var p = s.duck.p - i * 8; if (p < 0 || p >= 80) continue; var y = where(p, s.duck.x)[1]; if (y > l.y - 5 && y < l.y + 18) return true }
    return false
}
function duckStart(o) {
    var s = { n: 0, duck: family(o, o.day * 1440 + o.hour * 60 + o.minute), cars: [] }
    LANES.forEach(function (l, i) { for (var k = 0; k < 2; k++) s.cars.push({ lane: i, x: k * 98 + i * 27 - 40, c: (i * 2 + k) % 5 }) })
    return s
}
function duckTick(s, o) {
    var d = s.duck, zone = [d.x - 7, d.x + 11], y = where(d.p + 6, d.x)[1]
    s.cars.forEach(function (a) {
        var l = LANES[a.lane], w = RIDES[l.kind].w, x = a.x + l.v
        a.held = ducksIn(s, l) && (l.v > 0 ? a.x + w <= zone[0] - 4 && x + w > zone[0] - 6 : a.x >= zone[1] + 4 && x < zone[1] + 6)
        s.cars.forEach(function (b) { if (b !== a && b.lane === a.lane && (l.v > 0 ? b.x > a.x && b.x - a.x < w + 6 : b.x < a.x && a.x - b.x < w + 6)) a.held = true })
        if (!a.held) a.x = l.v > 0 && x > 140 ? x - 196 : l.v < 0 && x < -56 ? x + 196 : x
    })
    // she waits at the edge of a lane until nothing is in the way
    var go = d.p >= 80 || !LANES.some(function (l) {
        return y > l.y - 6 && y < l.y + 14 && where(d.p, d.x)[1] >= l.y + 12 && s.cars.some(function (a) { return LANES[a.lane] === l && a.x < zone[1] + 2 && a.x + RIDES[l.kind].w > zone[0] - 2 })
    })
    d.walks = go
    if (go) d.p += 0.8
    if (where(Math.max(80, d.p - d.kids * 8), d.x)[0] > 134) s.duck = family(o, d.seed + 1)
}
function duckPaint(c, s, o) {
    var i, d = s.duck
    box(c, "#286840", 0, 0, 128, 54); for (i = 0; i < 26; i++) box(c, "#388850", (i * 41 + 3) % 126, (i * 19) % 52, 2, 1)
    box(c, "#2878b8", 0, 54, 128, 11); for (i = 0; i < 9; i++) box(c, "#68b8e8", (i * 31 + (s.n >> 2)) % 134 - 6, 56 + i * 5 % 8, 6, 1)
    box(c, "#c8c0b0", 0, 65, 128, 3); box(c, "#c8c0b0", 0, 124, 128, 3)
    LANES.forEach(function (l) { box(c, l.kind === "bike" ? "#a04840" : l.kind === "van" ? "#505860" : "#687078", 0, l.y, 128, 14)
        if (l.kind === "tram") { box(c, "#b0b8c0", 0, l.y + 9, 128, 1); box(c, "#b0b8c0", 0, l.y + 12, 128, 1) } else for (var i = 0; i < 8; i++) box(c, "#e0d8d0", i * 16 + 4, l.y + 13, 7, 1) })
    box(c, "#286840", 0, 127, 128, 33); for (i = 0; i < 12; i++) box(c, "#388850", (i * 41 + 9) % 126, 129 + i * 5 % 8, 2, 1)
    for (i = d.kids; i >= 0; i--) {
        var p = d.p - i * 8; if (p < 0) continue
        var at = where(p, d.x), hop = d.walks && p < 80 && (s.n + i) % 4 < 2 ? 1 : 0
        if (at[0] < 128) art(c, i ? DUCKLING : DUCK, at[0] - (i ? 0 : 1), at[1] - 3 - hop, 1, { w: "#ffffff", k: "#000000", y: i ? "#ffe040" : "#ffa020", o: "#ff8020" }, p < 80 && Math.cos(p / 9) < 0)
        if (p >= 80 && at[0] < 126) box(c, "#b0e0ff", at[0] - 2, at[1] + (i ? 0 : 2), i ? 5 : 8, 1)
    }
    s.cars.forEach(function (a) {
        var l = LANES[a.lane], r = RIDES[l.kind], col = ["#ff80b0", "#40c0ff", "#ffc030", "#a0e060", "#c890ff"][a.c]
        if (a.x > -r.w && a.x < 128) art(c, r.art, a.x, l.y + 13 - r.art.length, 1, { c: l.kind === "tram" ? "#e8b830" : col, h: "#ffd0a0", k: "#101418", s: "#c0c8d0", b: "#a0d8f0", w: "#fff8f0", p: "#ff6090", y: "#ffffa0" }, l.v < 0)
    })
    for (i = 0; i < 32; i++) box(c, i % 3 ? "#48a058" : "#64b868", i * 4 + (i * 7) % 3, 133 + (i * 5) % 4, 2, 8)      // reeds
    box(c, "#184028", 0, 140, 128, 20)
}

// --- Jelly Nebula: a space tug wraps drifting jellyfish in bubbles and sends them home.
var JELLY = [["  jjj  ", " jjjjj ", "jkjjjkj", "jjjjjjj", " l l l ", " l l l ", "l l l  "], ["  jjj  ", " jjjjj ", "jkjjjkj", "jjjjjjj", " l l l ", "  l l l", "  l l l"]]
var TUG = ["     rr      ", "     rr      ", "   yyyyyy    ", "   ybbbby    ", " ooooooooooo ", "ooooooooooooo", " ooowowowooo ", "   ooooooo   "]
var CREW = 10, BEAT = 24, LIFE = CREW * BEAT
function berth(i) { return [10 + (i * 3 % CREW) * 11.2, 78 + 12 * Math.sin((i * 3 % CREW) * 0.75)] }
function jelly(i, n) {      // where jelly i is: [x, y, in a bubble]
    var a = (n + i * BEAT) % LIFE, b = berth(i), k
    if (a < 60) { k = 1 - a / 60; var turn = k * 7 + i, r = 80 * k; return [b[0] + r * Math.sin(turn) , b[1] - 30 * k + r * 0.4 * Math.cos(turn), false] }
    if (a < LIFE - 50) return [b[0] + 2 * Math.sin(n * 0.08), b[1] + 2 * Math.sin(n * 0.11 + i), false]
    k = a - (LIFE - 50); return [b[0] + 4 * Math.sin(k * 0.2), b[1] - k * k * 0.05, true]
}
// The next one to be caught is the one whose bubble starts soonest.
function shot(n) { var m = (n + 50) % BEAT, i = (CREW - Math.ceil((n + 50) / BEAT) % CREW) % CREW; return { i: i, m: m } }
function tugX(n) {
    var t = shot(n), to = berth(t.i)[0], from = berth((t.i + 1) % CREW)[0], k = Math.min(1, t.m / 10)
    return from + (to - from) * k * k * (3 - 2 * k)
}
function jellyPaint(c, s, o) {
    var n = s.n + 600, i, p
    for (i = 0; i < 30; i++) box(c, ["#585090", "#9088d0", "#e0d8ff"][i % 3], (i * 47 + 11) % 128, (i * 31 + n * (1 + i % 3) * 0.2) % 138, 1, 1)
    for (i = 0; i < CREW; i++) {
        p = jelly(i, n)
        if (p[1] < 52 || p[1] > 112 || p[0] < -8 || p[0] > 128) continue      // the clock keeps its sky
        var mail = i < o.waiting
        art(c, JELLY[(n >> 2) + i & 1], p[0], p[1], 1, { j: mail ? "#ff70b0" : i % 2 ? "#50e0d0" : "#a890ff", l: mail ? "#ffb0d8" : "#d0f0ff", k: "#100820" })
        if (p[2]) [[2, -3, 3, 1], [-1, -2, 3, 1], [5, -2, 3, 1], [-3, 0, 1, 7], [9, 0, 1, 7], [-1, 9, 3, 1], [5, 9, 3, 1], [2, 10, 3, 1], [-2, -1, 1, 1], [8, -1, 1, 1], [-2, 8, 1, 1], [8, 8, 1, 1]].forEach(function (q) { box(c, "#ffffff", p[0] + q[0], p[1] + q[1], q[2], q[3]) })
    }
    var t = shot(n), x = tugX(n), b = berth(t.i)
    if (t.m >= 12) { var y = 118 + (b[1] + 6 - 118) * (t.m - 12) / 12; box(c, "#c0f0ff", b[0] + 2, y, 3, 1); box(c, "#c0f0ff", b[0] + 2, y + 4, 3, 1); box(c, "#c0f0ff", b[0] + 1, y + 1, 1, 3); box(c, "#c0f0ff", b[0] + 5, y + 1, 1, 3) }
    art(c, TUG, x - 3, 122, 1, { r: "#ff5050", y: "#ffe080", b: "#204060", o: "#ff9030", w: "#fff0c0" })
    box(c, "#80d0ff", x + 1, 130, 1, 2 + n % 3); box(c, "#80d0ff", x + 5, 130, 1, 2 + (n + 1) % 3)
}

var GAMES = {
    hedge: { start: function (o) { return maze(o.day * 1440 + o.hour * 60 + o.minute, o.waiting) }, paint: mazePaint,
             tick: function (s, o) { if (s.n % 3) return; if (Object.keys(s.food).length && !(s.turns > 400)) mazeTurn(s); else { var f = maze(s.seed + 1, o.waiting); for (var k in f) if (k !== "n") s[k] = f[k]; s.turns = 0 } } },
    mole: { start: burrow, paint: molePaint, tick: function (s, o) { if (s.key !== o.day * 24 + o.hour) { var f = burrow(o); s.key = f.key; s.path = f.path; s.things = f.things } } },
    roadtrip: { start: function () { return { n: 0 } }, paint: roadPaint, tick: function () {} },
    ducks: { start: duckStart, paint: duckPaint, tick: duckTick },
    jellies: { start: function () { return { n: 0 } }, paint: jellyPaint, tick: function () {} }
}
