import QtQuick 2.6
import QtTest 1.0
import "app/qml/Themes.js" as T
import Nemo.Configuration 1.0
import "app/face/test/layouts/Nerd.js" as N
import "app/face/test/layouts/Sky.js" as Sky
import "app/face/test/layouts/Dungeon.js" as D
import "app/face/test/layouts/Punch.js" as P
import "app/face/test/layouts/Codes.js" as C
import "app/face/test/layouts/Island.js" as I
import "app/face/test/layouts/Planets.js" as Pl
import "app/face/test/layouts/Blocks.js" as B
import "app/face/test/layouts/Cabinet.js" as G
// Every face, every font in every layout, calls, and the face as lipstick would run it (no sample data).
Item {
    id: root
    width: 1056; height: 2624
    property var cells: []
    Grid {
        columns: 8; spacing: 4
        Repeater {
            model: root.cells
            Loader {
                source: "app/face/test/Face.qml"
                onLoaded: { item.previewTheme = modelData.t; item.sample = modelData.s; item.lit = true
                            item.callerName = modelData.name || ""; item.callerNumber = modelData.num || ""; item.ringing = !!modelData.ring }
            }
        }
    }
    Loader { id: live; x: 900; y: 500; active: false; source: "app/face/test/Face.qml" }
    TestCase {
        name: "gallery"; when: windowShown
        function wave(a, b, f) { var o = []; for (var i = 0; i < 41; i++) o.push(a + b * Math.sin(i * f) * Math.sin(i * 0.31 + 1)); return o }
        property var scope: ({ cpu: wave(38, 34, 0.9), mem: wave(62, 2, 0.4), load: "0.42", ghz: 1.8 })
        property var plain: ({ scope: scope, sys: { kernel: "6.1.99", uptime: 273900, load: "0.42", mem: 46 }, battery: 80, signal: 4, missed: 0, others: 2, media: "", time: new Date(2026, 11, 28, 10, 42) })
        property var busy: ({ scope: scope, sys: { kernel: "6.1.99", uptime: 273900, load: "0.42", mem: 46 }, battery: 12, signal: -1, missed: 1, others: 13, media: "Rob Hubbard - Monty on the Run", time: new Date(2026, 8, 23, 20, 38), charging: false })
        property var charge: ({ scope: scope, sys: { kernel: "6.1.99", uptime: 273900, load: "0.42", mem: 46 }, battery: 100, signal: 5, missed: 0, others: 0, media: "", time: new Date(2026, 8, 23, 0, 0), charging: true })
        function snap(n, c) {
            root.cells = c; wait(250)
            var ok = false
            root.grabToImage(function (r) { r.saveToFile("/out/" + n + ".png"); ok = true })
            tryCompare({ get v() { return ok } }, "v", true, 5000)
        }
        function mk(o, extra) { var x = T.complete(o); for (var k in extra) x[k] = extra[k]; return x }
        function test_presets() {
            var c = []
            T.PRESETS.forEach(function (p) { c.push({ t: p, s: plain }) })
            T.PRESETS.forEach(function (p) { c.push({ t: mk(p, { time: "12" }), s: busy }) })
            snap("presets", c)
            c = []
            T.PRESETS.forEach(function (p) { c.push({ t: mk(p, { date: "long" }), s: charge }) })
            T.PRESETS.forEach(function (p, i) { c.push({ t: p, s: plain, ring: true, name: i % 3 ? "Ada Lovelace" : "", num: i % 3 === 2 ? "" : "+15551234567" }) })
            snap("presets2", c)
            c = []
            for (var i = 0; i < 12; i++) c.push({ t: T.PRESETS[6], s: { battery: 50, signal: 3, missed: 0, others: i % 2, time: new Date(2026, 0, 1, 11, i * 5) } })
            T.PATTERNS.forEach(function (p) { c.push({ t: { pattern: p.id, bg: "#081030" }, s: plain }) })
            T.BATTERIES.forEach(function (p) { c.push({ t: { batt: p.id, size: "s", signal: false, date: "none" }, s: charge }) })
            ;[2, 20, 50, 58].forEach(function (x) { c.push({ t: { layout: "lander", font: "terminal", accent: "#30e040" }, s: { battery: 50, signal: 3, missed: 0, others: 0, sec: x, time: new Date(2026, 0, 1, 11, 7) } }) })
            ;[12, 30, 48, 66].forEach(function (x) { c.push({ t: { layout: "blocks", font: "8bit" }, s: { battery: 50, signal: 3, missed: 0, others: 0, step: x, time: new Date(2026, 0, 1, 12, 38) } }) })
            snap("words", c)
        }
        function test_fontsa() { fonts(0, 3) }
        function test_fontsb() { fonts(3, 6) }
        function test_fontsc() { fonts(6, 11) }
        function fonts(from, to) {
            for (var part = from; part < to; part++) {
                var c = []
                T.LAYOUTS.forEach(function (l, li) { T.FONTS.forEach(function (f, fi) {
                    if (Math.floor((li * T.FONTS.length + fi) / 64) === part) c.push({ t: mk({ layout: l.id, font: f.id, time: "12" }), s: li % 2 ? busy : plain }) }) })
                snap("fonts" + part, c)
            }
        }
        function test_live() {
            root.cells = []
            Dconf.set(T.KEY, JSON.stringify(T.PRESETS[3]))
            live.active = true
            live.item.lit = true
            tryCompare(live.item, "battery", 67)
            compare(live.item.bars, 4); compare(live.item.missed, 2); compare(live.item.others, 1)
            tryCompare(live.item, "media", "Martin Galway - Ocean Loader")
            compare(live.item.hh + ":" + live.item.mm, "10:42")
            Dconf.set("/sailfish/i18n/lc_timeformat24h", "12")
            compare(live.item.ampm, "AM")
            Dconf.set(T.KEY, JSON.stringify(T.PRESETS[5])); compare(live.item.t.id, "flip")
            Dconf.set(T.KEY, "garbage"); compare(live.item.t.id, "breadbin")
        }
        function test_choices() {     // every built-in face only uses values the customize screen offers
            var lists = { layout: T.LAYOUTS, font: T.FONTS, size: T.SIZES, fg: T.COLORS, accent: T.COLORS, bg: T.BACKGROUNDS,
                          pattern: T.PATTERNS, time: T.TIMES, date: T.DATES, batt: T.BATTERIES }
            T.PRESETS.map(T.complete).forEach(function (p) { for (var k in lists)
                verify(lists[k].some(function (e) { return (e.v || e.id) === p[k] }), p.id + "." + k + "=" + p[k]) })
            compare(T.dateText(new Date(2026, 11, 28), "phone", true), "Mon, Dec 28")
            compare(T.dateText(new Date(2026, 11, 28), "phone", false), "Mon 28 Dec")
        }
        function test_ink() {        // a light text color must not vanish on the Windows layouts
            root.cells = [{ t: { layout: "win98" }, s: plain }, { t: { layout: "xp", fg: "#000080" }, s: plain }]
            live.active = true; live.item.previewTheme = { layout: "xp", fg: "#ffd800" }
            compare(String(live.item.ink), "#000000"); live.item.previewTheme = { fg: "#000080" }; compare(String(live.item.ink), "#000080")
            live.active = false
        }
        function moves(f, item, p, name) {
            f.lit = true
            var first = item[p], ms = 0
            while (String(item[p]) === String(first) && ms < 4000) { wait(50); ms += 50 }
            verify(String(item[p]) !== String(first), name + " moves")
            f.lit = false; wait(30)
            var still = item[p]
            wait(["guru", "starship", "epoch", "blinken", "teletext"].indexOf(name) >= 0 ? 1300 : 700)
            compare(String(item[p]), String(still), name + " stops")
        }
        function test_motion() {     // things move while the screen is lit and stand still when it is dark
            root.cells = []
            live.active = true; var f = live.item, what = { hedge: "n", mole: "n", roadtrip: "n", ducks: "n", jellies: "n", pong: "n", snake: "n", amp: "n", swirl: "turn", arcade: "tick", starship: "tick", guru: "on", life: "n", epoch: "unix", blinken: "tick", dungeon: "n", defrag: "n", scope: "n", daylight: "n", cassette: "n", teletext: "tick", orrery: "n", morse: "n", lander: "t", marooned: "f", aquarium: "n", departures: "n", sonar: "n", editor: "n" }
            for (var l in what) { f.previewTheme = { layout: l }; compare(f.t.layout, l); moves(f, f.layoutItem, what[l], l) }
            f.previewTheme = { layout: "crossbar" }; moves(f, findChild(f, "wave"), "t", "PS3 wave")
            f.previewTheme = { layout: "handheld" }; moves(f, findChild(f, "wave"), "t", "PSP wave")
            f.previewTheme = { pattern: "rain" }; moves(f, findChild(f, "rain"), "tick", "rain")
            live.active = false
        }
        function test_nerd() {
            // known moons: eclipse 2024-04-08 (new), 2024-04-23 (full), eclipse 2026-08-12 (new)
            function m(y, mo, d, h) { return N.moonName(N.moon(new Date(Date.UTC(y, mo, d, h)))) }
            compare(m(2024, 3, 8, 18), "New moon"); compare(m(2024, 3, 23, 23), "Full moon"); compare(m(2026, 7, 12, 17), "New moon")
            compare(m(2024, 3, 15, 19), "First quarter"); verify(N.moonLight(N.moon(new Date(Date.UTC(2024, 3, 23, 23)))) > 98)
            compare(N.isoWeek(new Date(2026, 11, 28)), 53); compare(N.isoWeek(new Date(2027, 0, 1)), 53)
            compare(N.isoWeek(new Date(2024, 11, 30)), 1); compare(N.isoWeek(new Date(2026, 0, 1)), 1)
            compare(N.dayOfYear(new Date(2026, 11, 31)), 365); compare(N.dayOfYear(new Date(2024, 11, 31)), 366)
            compare(N.daysTo2038(new Date(2147483647000)), 0); compare(N.upText(273900), "3d 4h"); compare(N.upText(59), "0m")
            // Life: a blinker blinks, a glider moves one cell down and right in four steps
            function board(cells) { var b = []; for (var i = 0; i < N.W * N.H; i++) b.push(0); cells.forEach(function (c) { b[c[1] * N.W + c[0]] = 1 }); return b }
            compare(N.key(N.step(board([[5, 5], [6, 5], [7, 5]]))), N.key(board([[6, 4], [6, 5], [6, 6]])))
            var g = board([[1, 0], [2, 1], [0, 2], [1, 2], [2, 2]]); for (var i = 0; i < 4; i++) g = N.step(g)
            compare(N.key(g), N.key(board([[2, 1], [3, 2], [1, 3], [2, 3], [3, 3]])))
        }
        function test_sky() {
            function u(y, m, d, h, mi) { return new Date(Date.UTC(y, m, d, h, mi || 0)) }
            var s = Sky.sun(u(2026, 2, 20, 14, 46)); fuzzyCompare(s[0], 0, 0.05)       // equinox
            s = Sky.sun(u(2026, 5, 21, 8, 24)); fuzzyCompare(s[0], 23.44, 0.02)       // solstices
            s = Sky.sun(u(2026, 11, 21, 20, 50)); fuzzyCompare(s[0], -23.44, 0.02)
            fuzzyCompare(Sky.sun(u(2026, 10, 3, 12))[1], -4.1, 0.1)                   // the sun runs 16.4 minutes early in November
            fuzzyCompare(Sky.sun(u(2026, 1, 11, 12))[1], 3.55, 0.1)                   // and 14.2 late in February
            verify(Sky.altitude(Sky.sun(u(2026, 5, 21, 12)), 51.5, 0) > 60); verify(Sky.altitude(Sky.sun(u(2026, 5, 21, 0)), 51.5, 0) < -14)
            var c = Sky.shade(Sky.sun(u(2026, 5, 21, 12)), 0, 64, 64); compare(c.length, 64)
            compare(c[32][0] + c[32][1], 64); verify(c[32][1] < 14); compare(c[0][0] + c[0][1], 64); verify(c[0][1] > 45)
            function t(name, d) { for (var i = 0; i < 7; i++) { var x = Sky.clock(i, d); if (x.indexOf(name) === 0) return x.substring(name.length + 1) } }
            compare(t("UTC", u(2026, 11, 28, 10, 42)), "10:42"); compare(t("New York", u(2026, 11, 28, 10, 42)), "05:42"); compare(t("Tokyo", u(2026, 11, 28, 20)), "05:00")
            compare(t("New York", u(2026, 2, 8, 6, 59)), "01:59"); compare(t("New York", u(2026, 2, 8, 7)), "03:00")
            compare(t("San Francisco", u(2026, 10, 1, 8, 59)), "01:59"); compare(t("San Francisco", u(2026, 10, 1, 9)), "01:00")
            compare(t("London", u(2026, 2, 29, 1)), "02:00"); compare(t("Berlin", u(2026, 9, 25, 1)), "02:00"); compare(t("Berlin", u(2026, 9, 25, 0, 59)), "02:59")
            compare(t("Sydney", u(2026, 3, 4, 15, 59)), "02:59"); compare(t("Sydney", u(2026, 3, 4, 16)), "02:00"); compare(t("Sydney", u(2026, 9, 3, 16)), "03:00")
            compare(Sky.clock(0, u(2026, 0, 1, 0, 5), true), "UTC 12:05a")
        }
        function test_island() {
            // every frame of every act draws something, with real numbers, in every kind of light
            var calls = 0, bad = "", c = { fillStyle: "", fillRect: function (x, y, w, h) { calls++; if (!(isFinite(x) && isFinite(y) && w > 0 && h > 0) || !this.fillStyle || String(this.fillStyle).indexOf("NaN") >= 0) bad = [x, y, w, h, this.fillStyle].join() } }
            for (var act in I.LENGTH) for (var f = 0; f < I.LENGTH[act]; f++) {
                calls = 0; var o = { act: act, f: f, n: f, hour: f % 24 + 0.5, moon: f / 80 % 1, battery: 50, waiting: 12, hat: f % 2, fireworks: true }; I.paint(c, o)
                verify(calls > 60 && calls < 900, act + " " + calls); I.paintBack(c, o); compare(bad, "", act + " " + f)
            }
            var seen = {}, day = { battery: 80, hour: 12, waiting: 0 }
            for (f = 0; f < 60; f++) { act = I.choose(f, day); verify(I.LENGTH[act] > 0); seen[act] = true }
            compare(Object.keys(seen).length, I.DAY.length)
            compare(I.choose(4, { battery: 80, hour: 12, music: true }), "dance"); compare(I.choose(4, { battery: 9, hour: 12 }), "tired"); compare(I.choose(3, { battery: 80, hour: 12, waiting: 2 }), "bottle")
            verify(I.NIGHT.indexOf(I.choose(5, { battery: 80, hour: 23 })) >= 0)
            var cells = [], k = 0
            for (act in I.LENGTH) [0.12, 0.45, 0.9].forEach(function (u) {
                var night = ["sleep", "stars", "fire"].indexOf(act) >= 0
                cells.push({ t: { layout: "marooned", batt: "icon" }, s: { act: act, f: Math.floor(I.LENGTH[act] * u), n: k++, battery: act === "tired" ? 9 : 80, charging: act === "charge", signal: 4, missed: 0, others: act === "bottle" ? 3 : 0,
                             media: act === "dance" ? "Rob Hubbard - Commando" : "", time: new Date(2026, u > 0.8 && act === "stars" ? 11 : 6, u > 0.8 && act === "stars" ? 31 : 9, night ? 23 : act === "juggle" ? 19 : act === "jog" ? 6 : 13, 20) } }) })
            snap("island", cells)
            // music starting makes him dance at once
            live.active = true; live.item.previewTheme = { layout: "marooned" }; live.item.sample = { battery: 80, signal: 4, missed: 0, others: 0, media: "", time: new Date(2026, 6, 9, 13, 0) }
            verify(live.item.layoutItem.act !== "dance"); live.item.sample = { battery: 80, signal: 4, missed: 0, others: 0, media: "A - B", time: new Date(2026, 6, 9, 13, 0) }
            compare(live.item.layoutItem.act, "dance"); live.active = false
        }
        function test_hedge() { game("hedge") }
        function test_mole() { game("mole") }
        function test_roadtrip() { game("roadtrip") }
        function test_ducks() { game("ducks") }
        function test_jellies() {
            game("jellies")
            for (var i = 0; i < 600; i++) { var t = G.shot(i + 50); if (t.m === 23) verify(G.jelly(t.i, i + 51)[2] && !G.jelly(t.i, i + 50)[2], "bubble meets jelly " + i) }
        }
        function game(g) {
            var calls = 0, most = 0, bad = "", c = { fillStyle: "", fillRect: function (x, y, w, h) { calls++; if (!(isFinite(x) && isFinite(y) && w > 0 && h > 0) || !this.fillStyle) bad = [x, y, w, h, this.fillStyle].join() } }
            {
                for (var run = 0; run < 24; run++) {
                    var o = { hour: run, minute: run * 7 % 60, day: 40 + run, battery: 50, waiting: run % 3 * 5 }, s = G.start(g, o), done = 0, seed = s.seed, duck = s.duck
                    for (var f = 0; f < 1500; f++) {
                        if (f % 25 === 0) o.minute = (o.minute + 1) % 60
                        G.tick(g, s, o)
                        if (f % 10 === 0) { calls = 0; G.paint(g, c, s, o); most = Math.max(most, calls); verify(calls > 30 && calls < 1100, g + " " + calls); compare(bad, "", g + " " + f) }
                        if (g === "hedge") { verify(s.open[s.mouse] && s.open[s.cat] && s.mouse !== s.cat, "caught in " + s.seed); if (s.seed !== seed) { done++; seed = s.seed } }
                        if (g === "ducks") {
                            if (s.duck !== duck) { done++; duck = s.duck }
                            for (var i = 0; i <= duck.kids; i++) { var p = duck.p - i * 8, at = G.where(p, duck.x); if (p < 0 || p >= 80) continue
                                s.cars.forEach(function (a) { var l = G.LANES[a.lane]; verify(!(at[1] - 1 > l.y + 3 && at[1] - 1 < l.y + 12 && a.x < at[0] + 4 && a.x + G.RIDES[l.kind].w > at[0]), "duck " + i + " hit in lane " + a.lane + " run " + run + " f " + f) }) }
                        }
                    }
                    if (g === "hedge" || g === "ducks") verify(done > 0, g + " " + run + " gets there")
                }
            }
        }
        function test_cabinet() {
            var cells = []
            ;["hedge", "mole", "roadtrip", "ducks", "jellies"].forEach(function (g) { var p = T.PRESETS.filter(function (p) { return p.id === g })[0]
                ;[1, 60, 130, 210, 300, 420, 555, 700].forEach(function (n, i) { cells.push({ t: p, s: { n: n, battery: 80, signal: 4, missed: 0, others: i, media: i === 5 ? "Ada - Long song title here" : "", time: new Date(2026, 6, 9, 5 + i * 2, i * 8) } }) }) })
            snap("cabinet", cells)
        }
        function test_codes() {
            compare(C.ohms("1042"), "10.4k"); compare(C.ohms("0000"), "0"); compare(C.ohms("2359"), "235G"); compare(C.ohms("0007"), "0"); compare(C.ohms("0120"), "12"); compare(C.ohms("1003"), "100k")
            compare([0,1,2,3,4,5,6,7,8,9].map(C.morse).join(" "), "----- .---- ..--- ...-- ....- ..... -.... --... ---.. ----.")
            compare(C.keying("5").length, 5 + 5 + 2 + 4); compare(C.keying("0").filter(function (x) { return x === 0 }).length, 15)
            var m = C.month(2026, 11, 1); compare(m[0], 0); compare(m[1], 1); compare(m[31], 31); compare(m[32], 0)      // Tuesday 1 December
            m = C.month(2026, 11, 0); compare(m[2], 1); m = C.month(2028, 1, 1); compare(m.filter(Boolean).length, 29)
            m = C.month(2026, 7, 1); compare(m[5], 1); compare(m[35], 31)                                              // six weeks
        }
        function test_planets() {
            function lon(i, y, mo, d, h) { return Pl.where(i, new Date(Date.UTC(y, mo, d, h || 0)))[0] }
            function apart(a, b) { var x = Math.abs(a - b) % 360; return Math.min(x, 360 - x) }
            verify(apart(lon(2, 2026, 2, 20, 15), 180) < 0.6)                  // Earth at the equinox
            verify(apart(lon(2, 2026, 2, 20, 15) + 180, Sky.sun(new Date(Date.UTC(2026, 2, 20, 15)))[0]) < 1)
            verify(apart(lon(2, 2025, 0, 16), lon(3, 2025, 0, 16)) < 1.5)       // Mars at opposition
            verify(apart(lon(2, 2024, 11, 7, 21), lon(4, 2024, 11, 7, 21)) < 1) // Jupiter too
            verify(apart(lon(2, 2025, 8, 21, 6), lon(5, 2025, 8, 21, 6)) < 1)   // and Saturn
            verify(apart(lon(2, 2012, 5, 6, 1), lon(1, 2012, 5, 6, 1)) < 0.5)   // Venus in front of the sun
            verify(apart(lon(2, 2019, 10, 11, 15), lon(0, 2019, 10, 11, 15)) < 0.5)     // Mercury too
            fuzzyCompare(Pl.delay(3, new Date(Date.UTC(2025, 0, 12))), 5.35, 0.1)       // Mars 0.642 AU away
        }
        function test_blocks() {     // the pieces make the digit, and each can fall into place
            B.DIGITS.forEach(function (ps, d) {
                var full = {}, cells = 0
                ps.forEach(function (p) {
                    verify(B.COLORS[p[0]] !== undefined); compare(p[1].length, 8)
                    for (var i = 0; i < 8; i += 2) for (var y = 0; y <= p[1][i + 1]; y++) verify(!full[p[1][i] + "," + y], "digit " + d)
                    for (i = 0; i < 8; i += 2) { full[p[1][i] + "," + p[1][i + 1]] = true; cells++ }
                })
                var g = N.GLYPHS["" + d]
                for (var y = 0; y < 10; y++) for (var x = 0; x < 6; x++) compare(!!full[x + "," + y], g[y >> 1].charAt(x >> 1) === "#", "digit " + d)
                verify(ps.length * 6 + 6 + 20 <= 110)
            })
            live.active = true; live.item.sample = null; live.item.previewTheme = { layout: "blocks" }; var f = live.item.layoutItem
            live.item.lit = false; live.item.lit = true; compare(f.n, 0)
            for (var ms = 0; ms < 9000 && f.n < f.done; ms += 50) wait(50)
            compare(f.n, f.done)
            live.active = false
        }
        function test_punch() {
            function h(c) { return P.holes(c).join() }
            compare(h("0"), "2"); compare(h("9"), "11"); compare(h("A"), "0,3"); compare(h("I"), "0,11"); compare(h("J"), "1,3"); compare(h("R"), "1,11")
            compare(h("S"), "2,4"); compare(h("Z"), "2,11"); compare(h(":"), "4,10"); compare(h(" "), "")
        }
        function test_dungeon() {    // every level can be finished
            for (var s = 0; s < 1500; s++) {
                var things = ["$$$", "D", "DDkkkk", "k"][s % 4], l = D.level(s, things), turns = 0
                compare(Object.keys(l.items).length, things.length, "things on level " + s)
                while (turns < 300 && D.turn(l)) turns++
                verify(turns < 300 && l.at === l.stairs && Object.keys(l.items).length === 0, "level " + s)
            }
        }
        function test_scopelive() {
            live.active = true; live.item.sample = null; live.item.previewTheme = { layout: "scope" }; live.item.lit = true
            var f = live.item.layoutItem, ms = 0
            while (ms < 4000 && !(f.cpu.length > 3 && f.mem.length > 3)) { wait(50); ms += 50 }
            verify(f.cpu.length > 3); f.cpu.forEach(function (v) { verify(v >= 0 && v <= 100) }); verify(f.mem[0] > 0 && f.mem[0] < 100)
            live.item.previewTheme = { layout: "punchcard" }; f = live.item.layoutItem
            live.item.lit = false; live.item.lit = true; compare(f.shown, 0)
            for (ms = 0; ms < 4000 && f.shown < 13; ms += 50) wait(50)
            compare(f.shown, 13)
            live.active = false
        }
        function test_sysinfo() {    // the live reader, not the sample
            live.active = true; live.item.sample = null; live.item.previewTheme = { layout: "fetch" }; live.item.lit = true
            var sys = null, ms = 0
            while (ms < 3000 && !(sys && sys.mem >= 0 && sys.kernel)) { wait(50); ms += 50; sys = live.item.layoutItem.sys }
            verify(sys.mem > 0 && sys.mem <= 100); verify(sys.uptime > 0); verify(/^\d+\.\d+/.test(sys.kernel))
            live.item.previewTheme = T.PRESETS.filter(function (p) { return p.id === "life" })[0]
            var gen0 = N.key(live.item.layoutItem.board); wait(3500)
            verify(live.item.layoutItem.n > 8); verify(N.key(live.item.layoutItem.board) !== gen0, "life evolves")
            var saved = false; live.item.grabToImage(function (r) { r.saveToFile("/out/life.png"); saved = true })
            for (ms = 0; !saved && ms < 2000; ms += 50) wait(50)
            verify(saved)
            live.active = false
        }
        function test_words() {
            function w(h, m) { return T.words(new Date(2026, 0, 1, h, m)).join(" ") }
            compare(w(15, 58), "four o'clock"); compare(w(0, 1), "twelve o'clock"); compare(w(4, 10), "ten past four")
            compare(w(23, 45), "quarter to twelve"); compare(w(12, 35), "twenty five to one"); compare(w(6, 30), "half past six")
        }
    }
}
