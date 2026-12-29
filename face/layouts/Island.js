.pragma library
// Marooned: a shipwrecked sailor, a crab and too much spare time. Everything is drawn here, 128 x 160: paintBack is the
// scenery, which changes once a minute, paint is whatever moves.
var PAL = { t: "#f0b080", a: "#c85818", v: "#18a878", u: "#286878", j: "#803010",  o: "#ff8830", k: "#182028", c: "#60f0ff", g: "#a8b0b8", r: "#ff3030", y: "#ffd830", p: "#ff50b0", w: "#f0f4f8", b: "#50b0f0", l: "#30a048", n: "#7a4a28",
            s: "#c0c8d0", x: "#e84020", f: "#50d0b0", d: "#3050c0", e: "#e0b060", h: "#303840", m: "#d09848", q: "#90f0a0" }
var PALM = ["   ll   lll   ", " lllll lllll  ", "lll  lll  lll ", "ll  lllll  ll ", "l  ll n ll  l ", "   l  nn l    "]
var BOAT = ["     n     ", "     nww   ", "     nwwww ", "     nww w ", " w   n  w  ", " n   n     ", "nnnn nnnnnn", " mmmkmmmmm ", "  nnkknnn  "]
var CRAB = ["x     x", "xx   xx", " kxxxk ", " xxxxx ", "x x x x"]
var UFO = ["    bbbb    ", "   bbwbbb   ", " ssssssssss ", "syssyssyssys", "  ssssssss  "]
var SHIP = ["     w    ", "    ww  r ", "   www  r ", "  wwww wwww", "hhhhhhhhhhh", " hhhhhhhhh "]
var CATCH = [["  ff   f", " fffff ff", "fkffffff ", " fffff ff", "  ff   f"], ["nnn  ", "nnn  ", "nnn  ", "nnnnn", "kkkkk"], ["ddwwd", "ddwwd", "ddddd", "dwwwd", "dwwwd"], [" yy   ", "xyy   ", "  yyyy", "  yyyy", "   yy "]]
var NOTE = ["  ww", "  w ", "  w ", "www ", "ww  "], ZED = ["www", "  w", " w ", "w  ", "www"], STAR = [" y ", "yyy", " y "], BOLT = ["  y", " yy", "yyy", " y ", "y  "]
var BOTTLE = [" n ", " b ", "bbb", "bwb", "bwb", "bbb"], NUT = [" nn ", "nnnn", "nnnn", " nn "], GULL = ["w     w", " ww ww ", "   w   "]
// 200 ms frames per act
var LENGTH = { fish: 70, castle: 80, coconut: 60, jog: 60, ship: 75, ufo: 80, boat: 70, juggle: 55, swim: 75, sleep: 70, stars: 70, fire: 70, bottle: 60, dance: 60, tired: 60, charge: 60 }
var DAY = ["fish", "castle", "coconut", "jog", "ship", "ufo", "boat", "juggle", "swim"], NIGHT = ["sleep", "stars", "fire", "sleep", "ufo", "fish"]

// What to do next. n counts up; the same n on the same kind of moment gives the same act.
function choose(n, o) {
    if (o.music) return "dance"
    if (o.battery >= 0 && o.battery <= 15 && !o.charging) return "tired"
    if (o.waiting > 0 && n % 3 === 0) return "bottle"
    if (o.charging && n % 3 === 1) return "charge"
    var list = o.hour >= 21.5 || o.hour < 6 ? NIGHT : DAY
    return list[(n * 5 + Math.floor(n / list.length) * 2) % list.length]
}
function spr(c, rows, x, y, px, flip) {
    x = Math.round(x); y = Math.round(y)
    for (var j = 0; j < rows.length; j++) {
        var s = rows[j], i = 0
        while (i < s.length) {
            var ch = s.charAt(i), a = i
            while (i < s.length && s.charAt(i) === ch) i++
            if (ch !== " ") { c.fillStyle = PAL[ch]; c.fillRect(x + (flip ? s.length - i : a) * px, y + j * px, (i - a) * px, px) }
        }
    }
}
// The sailor, 15 x 13 squares
function sailor(o) {
    var g = [], i
    for (i = 0; i < 13; i++) g.push("               ".split(""))
    function put(x, y, s) { for (var k = 0; k < s.length; k++) if (s.charAt(k) !== " ") g[y][x + k] = s.charAt(k) }
    var sit = o.legs === "sit", down = sit ? 2 : 0
    // brow, eyes and mouth
    var face = { open: ["ttttt", "tktkt", "aataa"], blink: ["ttttt", "tjtjt", "aataa"], sleep: ["ttttt", "jjtjj", "aakaa"], happy: ["ttttt", "tktkt", "awwwa"],
                 sad: ["jtttj", "tktkt", "aajaa"], dizzy: ["wwtww", "wktkw", "aakaa"] }[o.eyes || "open"]
    put(5, down, "vvvvv"); put(4, 1 + down, "vvvvvvvv")                 // bandana with its knot
    for (i = 0; i < 3; i++) put(4, 2 + i + down, "a" + face[i] + "a")
    put(4, 5 + down, "aaaaaaa"); put(5, 6 + down, "raaar")              // beard
    put(5, 7 + down, "wwwww"); put(5, 8 + down, "rrrrr")                // striped shirt
    var a = o.arms || "down"
    for (i = 0; i < 3; i++) {
        if (a === "down" || a === "right") put(3, 7 + i + down, i ? "t" : "r")
        if (a === "down" || a === "left") put(11, 7 + i + down, i ? "t" : "r")
        if (a === "up" || a === "left") put(2, 4 + i + down, "t")
        if (a === "up" || a === "right") put(12, 4 + i + down, "t")
        if (a === "out") { put(1 + i, 7 + down, i === 2 ? "r" : "t"); put(11 + i, 7 + down, i === 0 ? "r" : "t") }
    }
    if (a === "up" || a === "left") put(3, 7 + down, "r")
    if (a === "up" || a === "right") put(11, 7 + down, "r")
    if (sit) { put(5, 11, "uuuuuut"); put(5, 12, "uuuuutttt") }
    else {
        put(5, 9, "uuuuu")
        if (o.legs === "run") { put(4, 10, "uu   uu"); put(3, 11, "t      t"); put(2, 12, "tt     tt") }
        else { put(5, 10, "uu uu"); put(6, 11, "t t"); put(5, 12, "tt tt") }
    }
    if (o.phones) { put(4, down, "ppppppp"); for (i = 0; i < 3; i++) { put(3, 2 + i + down, "p"); put(11, 2 + i + down, "p") } }
    if (o.hat) { put(5, down, "rrrrrrw"); put(4, 1 + down, "wwwwwww ") }
    return g.map(function (r) { return r.join("") })
}
function mix(a, b, t) { return "rgb(" + [0, 1, 2].map(function (i) { return Math.round(a[i] + (b[i] - a[i]) * t) }).join(",") + ")" }
var SKY = [[0, [8, 14, 44], [24, 32, 84]], [5, [8, 14, 44], [24, 32, 84]], [6.5, [70, 90, 170], [240, 150, 110]], [8, [40, 116, 204], [110, 180, 236]], [17, [40, 116, 204], [110, 180, 236]],
           [19, [90, 70, 150], [240, 130, 80]], [20.5, [8, 14, 44], [24, 32, 84]], [24.1, [8, 14, 44], [24, 32, 84]]]
function dark(h) { return h < 5.8 || h > 19.8 }

function checker(c, x, y, w) { for (var i = 0; i < w; i += 2) { c.fillRect(x + i, y, 1, 1); c.fillRect(x + i + 1, y + 1, 1, 1) } }
function paintBack(c, o) {
    var i = 0, y, night = dark(o.hour)
    while (SKY[i + 1][0] <= o.hour) i++
    var t = (o.hour - SKY[i][0]) / (SKY[i + 1][0] - SKY[i][0])
    function at(k, u) { return [0, 1, 2].map(function (j) { return SKY[k][1][j] + (SKY[k][2][j] - SKY[k][1][j]) * u }) }
    // few colors, dithered into each other as on a 16-color screen
    for (y = 0; y < 7; y++) { c.fillStyle = mix(at(i, y / 6), at(i + 1, y / 6), t); c.fillRect(0, y * 15, 128, 15); if (y) { checker(c, 0, y * 15 - 2, 128); checker(c, 0, y * 15 - 5, 128) } }
    if (night) for (i = 0; i < 26; i++) { c.fillStyle = i % 4 ? "#a0a8d0" : "#ffffff"; c.fillRect((i * 53 + 9) % 128, (i * 31 + 3) % 98, 1, 1) }
    var a = night ? ((o.hour + 5) % 24) / 10 : (o.hour - 6) / 13, sx = Math.round(8 + 112 * a), sy = Math.round(92 - 26 * Math.sin(Math.PI * a)), r = 7
    for (i = -r; i <= r; i++) {
        var w = Math.round(Math.sqrt(r * r - i * i)); if (w < 1) continue
        if (!night) { c.fillStyle = "#ffe050"; c.fillRect(sx - w, sy + i, 2 * w, 1); continue }
        var e = Math.round(w * Math.cos(2 * Math.PI * o.moon)); if (w - e < 1) continue
        c.fillStyle = "#f4ecd0"; c.fillRect(o.moon < 0.5 ? sx + e : sx - w, sy + i, w - e, 1)
    }
    var S = night ? ["#183070", "#142860", "#102050", "#0c1840"] : ["#2888c8", "#2078b8", "#1868a8", "#145890"]
    for (i = 0; i < 4; i++) { c.fillStyle = S[i]; c.fillRect(0, 104 + i * 14, 128, 14); if (i) { checker(c, 0, 102 + i * 14, 128); checker(c, 0, 99 + i * 14, 128) } }
    c.fillStyle = night ? "#4060a0" : "#a8e0f8"; checker(c, 0, 104, 128)
    ;[[34, 60], [24, 80], [18, 92], [14, 100], [12, 104], [16, 96]].forEach(function (r, i) { c.fillStyle = i < 4 ? "#f0d890" : "#d0b068"; c.fillRect(r[0], 109 + i * 2, r[1], 2) })
    c.fillStyle = "#d0b068"; checker(c, 22, 115, 84); c.fillStyle = "#fff0c0"; checker(c, 44, 110, 34)
}
function around(c, o) {     // what always moves
    var night = dark(o.hour), i
    if (!night) for (i = 0; i < 2; i++) { var cx = Math.round((o.f * 0.12 + i * 80) % 170 - 34); c.fillStyle = "#ffffff"; c.fillRect(cx, 64 + i * 10, 26, 4); c.fillRect(cx + 5, 61 + i * 10, 14, 4); c.fillRect(cx + 9, 59 + i * 10, 7, 3); c.fillStyle = "#b0c8e0"; checker(c, cx + 2, 66 + i * 10, 22) }
    if (o.fireworks) for (i = 0; i < 3; i++) {
        var k = (o.f + i * 9) % 27, fx = 20 + ((i * 47 + Math.floor((o.f + i * 9) / 27) * 31) % 90), fy = 62 + i * 8
        c.fillStyle = ["#ff5080", "#ffe050", "#60f0ff"][i]
        if (k > 6 && k < 20) for (var q = 0; q < 10; q++) c.fillRect(Math.round(fx + Math.cos(q * 0.628) * (k - 6) * 1.4), Math.round(fy + Math.sin(q * 0.628) * (k - 6) * 1.4 + (k - 6) * 0.3), 2, 2)
    }
    c.fillStyle = night ? "#4060a0" : "#80c8f0"
    for (i = 0; i < 14; i++) c.fillRect((i * 37 + Math.round(3 * Math.sin(o.f * 0.12 + i)) + 128) % 128, 122 + (i * 13) % 36, 5 + i % 4, 1)
    c.fillStyle = "#e8f8ff"; i = Math.round(Math.sin(o.f * 0.15)); c.fillRect(10 - i, 118, 8, 1); c.fillRect(20, 121 + (i > 0 ? 1 : 0), 88, 1); c.fillRect(110 + i, 118, 8, 1)
    c.fillStyle = PAL.n; for (i = 0; i < 10; i++) c.fillRect(103 - Math.round(i * i * 0.08), 108 - i * 3, 4, 4)
    c.fillStyle = PAL.e; for (i = 1; i < 10; i += 2) c.fillRect(103 - Math.round(i * i * 0.08), 108 - i * 3, 4, 1)
    spr(c, PALM, 83, 70, 2)
    spr(c, BOAT, 15, 95, 2)
}
function tri(t) { t = t % 2; return t < 1 ? t : 2 - t }

// o: act, f (frame), n, hour, moon, battery, charging, music, waiting, hat, fireworks
function paint(c, o) {
    var f = o.f, x = 62, y = 113, lift = 0, b = { eyes: f % 19 === 7 ? "blink" : "open", hat: o.hat }, after = [], before = [], hide = false, lying = false, i
    function add(rows, px, py, s, flip) { after.push([rows, px, py, s || 2, flip]) }
    switch (o.act) {
    case "fish":
        x = 82; b.legs = "sit"; b.arms = "right"
        if (f < 46) after.push(["line", 96, 98, 118, 88], ["line", 118, 88, 119, 118 + (f % 6 < 3 ? 0 : 1) + (f > 40 ? 3 : 0)]); else { add(CATCH[o.n % 4], 104, 82, 2); b.arms = "up"; b.eyes = o.n % 4 === 0 ? "happy" : f < 54 ? "dizzy" : o.n % 4 === 1 ? "sad" : "happy" }
        break
    case "castle":
        x = 48; i = Math.min(4, Math.floor(f / 9)); b.legs = "sit"; b.arms = f < 38 && f % 4 < 2 ? "right" : "down"
        var tall = f < 58 ? i : Math.max(0, 4 - Math.floor((f - 58) / 2))
        if (tall) add([" x  x  x ", " e  e  e ", "eee e eee", "eeeeeeeee", "eeekkkeee"].slice(5 - tall - (tall === 4 ? 1 : 0)), 66, 113 - 2 * (tall + (tall === 4 ? 1 : 0)))
        if (f > 40) add(CRAB, 116 - (f - 40) * 1.6, 105, 2)
        b.eyes = f > 58 ? "sad" : f > 34 ? "happy" : b.eyes
        break
    case "coconut":
        x = 86; if (f < 12) add(NUT, 88, 82); else if (f < 16) { add(NUT, 88, 82 + (f - 12) * 2); b.eyes = "open" }
        else if (f < 36) { b.eyes = "dizzy"; add(NUT, 98, 105); for (i = 0; i < 3; i++) add(STAR, 85 + 13 * Math.cos(f * 0.5 + i * 2.1), 82 + 3 * Math.sin(f * 0.5 + i * 2.1), 1) }
        else { b.eyes = "happy"; b.arms = "right"; add(NUT, 98, 88) }
        break
    case "jog":
        x = 48 + 40 * tri(f / 15); b.legs = f % 2 ? "run" : "stand"; b.arms = f % 2 ? "left" : "right"; lift = f % 2 ? 2 : 0; b.eyes = f > 45 ? "dizzy" : "happy"
        break
    case "ship":
        before.push([SHIP, -14 + f * 2.2, 98, 1])
        if (f > 5 && f < 52) { b.arms = f % 4 < 2 ? "up" : "out"; lift = f % 4 < 2 ? 5 : 0; b.eyes = "happy" } else if (f >= 52) { b.eyes = "sad"; b.legs = "sit" }
        break
    case "ufo":
        i = f < 15 ? f : f < 55 ? 15 : Math.max(0, 70 - f)
        var ux = 50, uy = 44 + i * 1.4 - 24 * (1 - i / 15), up = f < 18 ? 0 : f < 30 ? (f - 18) * 3 : f < 44 ? 36 : Math.max(0, 36 - (f - 44) * 4)
        if (f > 16 && f < 55) before.push(["beam", ux + 12, uy + 10]); after.push([UFO, ux, uy, 2]); lift = up; hide = f >= 30 && f < 44
        b.arms = f > 16 && f < 54 ? "up" : "down"; b.eyes = f > 16 && f < 30 ? "dizzy" : f >= 54 ? "happy" : "open"
        if (f >= 54) add([" ww ", "wwww", " kk "].map(function (s) { return s.replace(/w/g, "q") }), 78, 88)
        break
    case "boat":
        x = 52; if (f < 40) { b.arms = f % 4 < 2 ? "left" : "down"; if (f % 4 === 2) add(STAR, 38, 100, 1) }
        else if (f < 48) { b.arms = "up"; b.eyes = "happy"; after.push(["puff", 27, 96 - (f - 40), 4 + (f - 40)]) }
        else { after.push(["puff", 27, 86 - (f - 48), 12 - (f - 48) * 0.5]); b.eyes = "sad"; b.legs = "sit" }
        break
    case "juggle":
        b.arms = f % 2 ? "up" : "out"; b.eyes = f > 44 ? "dizzy" : "happy"
        for (i = 0; i < 3; i++) { var k = (f * 0.09 + i / 3) % 1; if (f < 44) add(NUT, 46 + 26 * k, 88 - 26 * Math.sin(Math.PI * k), 2); else if (i < f - 43) add(NUT, 44 + i * 14, 105) }
        break
    case "swim":
        x = 30 + 30 * tri(f / 40); y = 146 + (f % 8 < 4 ? 0 : 1); b.arms = "out"; b.eyes = f > 40 && f < 60 ? "dizzy" : "happy"
        after.push(["water"], ["ring", x, 137 + (f % 8 < 4 ? 0 : 1)]); if (f > 24 && f < 62) add(["  h ", " hh ", "hhh ", "hhhh"], 128 - (f - 24) * 1.7, 128)
        break
    case "bottle":
        if (f < 22) { add(BOTTLE, 122 - f * 1.3, 116 + (f % 6 < 3 ? 0 : 1)); x = 62 + Math.min(20, f); b.legs = f % 2 ? "run" : "stand" }
        else { x = 82; b.arms = "right"; b.eyes = "happy"; add(BOTTLE, 97, 85); after.push(["sign", 24, 70, "" + Math.min(99, o.waiting)]) }
        break
    case "sleep": case "tired":
        lying = true; b.eyes = "sleep"
        for (i = 0; i < 2; i++) { k = (f + i * 10) % 20; add(o.act === "tired" && i ? BOLT : ZED, 80 + k * 0.6 + i * 3, 96 - k * 1.2, 1 + i) }
        break
    case "stars":
        x = 54; b.legs = "sit"; add(["       hh", "     hhhh", "   ssss  ", " ssss    ", "ss h     ", "  h h    ", " h   h   "], 68, 99)
        k = f % 35; if (k < 9) { c0(k); b.eyes = "happy" }
        break
    case "fire":
        x = 50; b.legs = "sit"; b.arms = "right"; b.eyes = f > 50 ? "happy" : b.eyes
        add(f % 2 ? ["  y  ", " yx  ", " xyx ", "xyyxx", "nnnnn"] : ["   y ", "  xy ", " xyx ", "xxyyx", "nnnnn"], 72, 103); after.push(["line", 64, 100, 76, 97]); add(["ww", "ww"], 75, 94 + (f > 40 ? 1 : 0))
        break
    case "charge":
        b.legs = "sit"; b.eyes = "happy"; after.push(["line", 70, 110, 88, 112]); add(["dbdbd", "bdbdb", "dbdbd", " hh  "], 84, 105); if (f % 6 < 3) add(BOLT, 59, 74, 2)
        break
    case "dance":
        b.phones = true; b.eyes = "happy"; k = Math.floor(f / 12) % 3; i = f % 4 < 2
        x = 62 + (k === 1 ? 10 * Math.sin(f * 0.5) : i ? -2 : 2); b.arms = k === 0 ? (i ? "left" : "right") : k === 1 ? (i ? "up" : "out") : (i ? "up" : "down"); lift = k === 2 && i ? 4 : 0; b.legs = k === 2 && i ? "run" : "stand"
        for (i = 0; i < 3; i++) { k = (f + i * 9) % 27; add(NOTE, 38 + i * 21 + 3 * Math.sin(k * 0.5), 88 - k, i === 1 ? 2 : 1) }
        add(["   h ", "kkkkk", "kskyk", "kkkkk"], 40, 106); add(CRAB, 74 + (f % 4 < 2 ? 0 : 2), 105 - (f % 4 < 2 ? 1 : 0), 1)
        break
    }
    function c0(k) { before.push(["line", 20 + k * 9, 62 + k * 2, 8 + k * 9, 59 + k * 2]) }
    function item(p) {
        if (typeof p[0] !== "string") { spr(c, p[0], p[1], p[2], p[3], p[4]); return }
        var i, s
        if (p[0] === "line") { c.fillStyle = "#e8e8e0"; s = Math.max(Math.abs(p[3] - p[1]), Math.abs(p[4] - p[2]), 1); for (i = 0; i <= s; i++) c.fillRect(Math.round(p[1] + (p[3] - p[1]) * i / s), Math.round(p[2] + (p[4] - p[2]) * i / s), 1, 1) }
        else if (p[0] === "beam") for (i = 0; i < 9; i++) { c.fillStyle = "rgba(180,255,190,0.35)"; s = Math.ceil((113 - p[2]) / 9); c.fillRect(Math.round(p[1] - 5 - i), Math.round(p[2] + i * s), 10 + 2 * i, s) }
        else if (p[0] === "puff") { c.fillStyle = "rgba(90,94,100,0.85)"; s = Math.round(p[3]); if (s > 0) { c.fillRect(p[1] - s, Math.round(p[2] - s / 2), 2 * s, s); c.fillRect(p[1] - Math.round(s * 0.6), Math.round(p[2] - s), Math.round(1.2 * s), 2 * s) } }
        else if (p[0] === "water") { c.fillStyle = dark(o.hour) ? "#102050" : "#1868a8"; c.fillRect(Math.round(x) - 18, 138, 36, 10) }
        else if (p[0] === "ring") { for (i = 0; i < 7; i++) { c.fillStyle = i % 2 ? "#ffffff" : "#ff4040"; c.fillRect(Math.round(p[1]) - 14 + i * 4, p[2], 4, 4) } }
        else if (p[0] === "sign") { c.fillStyle = "#ffffff"; c.fillRect(p[1] + 18, p[2] + 2, 26, 15); c.fillRect(p[1] + 42, p[2] + 16, 4, 3); c.fillStyle = "#182028"
            for (var d = 0; d < p[3].length; d++) DIG[+p[3].charAt(d)].forEach(function (r, j) { for (var q = 0; q < 3; q++) if (r.charAt(q) === "#") c.fillRect(p[1] + 31 - p[3].length * 4 + d * 8 + q * 2, p[2] + 5 + j * 2, 2, 2) }) }
    }
    around(c, o); before.forEach(item)
    var rows = sailor(b)
    if (lying) { var t = []; for (i = 0; i < 15; i++) { t.push(""); for (var j = 12; j >= 0; j--) t[i] = rows[j].charAt(i) + t[i] } ; rows = t.slice(2, 13); spr(c, rows, 48, 93, 2) }
    else if (!hide) spr(c, rows, x - 15, y - 26 - lift, 2)
    after.forEach(item)
    if (o.act !== "bottle" && o.act !== "castle" && o.act !== "dance" && o.f % 40 < 20) spr(c, CRAB, 34 + (o.f % 40) * 0.4, 114, 1)
    if (!dark(o.hour)) spr(c, o.f % 6 < 3 ? GULL : ["       ", "wwwwwww", "   w   "], 128 - (o.f * 1.1) % 200, 58, 1)
}
var DIG = [["###", "# #", "# #", "# #", "###"], [" # ", "## ", " # ", " # ", "###"], ["###", "  #", "###", "#  ", "###"], ["###", "  #", "###", "  #", "###"], ["# #", "# #", "###", "  #", "  #"],
           ["###", "#  ", "###", "  #", "###"], ["###", "#  ", "###", "# #", "###"], ["###", "  #", "  #", "  #", "  #"], ["###", "# #", "###", "# #", "###"], ["###", "# #", "###", "  #", "###"]]
