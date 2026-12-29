.pragma library
// Where the sun is, and what time it is elsewhere.
var RAD = Math.PI / 180

// [latitude, longitude] the sun is straight above (Astronomical Almanac's short formula, good to 0.01 degree or so)
function sun(d) {
    var n = d.getTime() / 86400000 - 10957.5, g = (357.528 + 0.9856003 * n) * RAD, L = 280.460 + 0.9856474 * n
    var l = (L + 1.915 * Math.sin(g) + 0.020 * Math.sin(2 * g)) * RAD, e = (23.439 - 0.0000004 * n) * RAD
    var ra = Math.atan2(Math.cos(e) * Math.sin(l), Math.cos(l)) / RAD
    var utc = (d.getTime() % 86400000) / 3600000
    var lon = -15 * (utc - 12) - (L - ra - 360 * Math.round((L - ra) / 360))
    return [Math.asin(Math.sin(e) * Math.sin(l)) / RAD, lon - 360 * Math.round(lon / 360)]
}
function altitude(s, lat, lon) {
    return Math.asin(Math.sin(lat * RAD) * Math.sin(s[0] * RAD) + Math.cos(lat * RAD) * Math.cos(s[0] * RAD) * Math.cos((lon - s[1]) * RAD)) / RAD
}
// Per map column the rows [first, count] where the sun is lower than alt
function shade(s, alt, cols, rows) {
    var out = []
    for (var x = 0; x < cols; x++) {
        var a = -1, b = -1
        for (var y = 0; y < rows; y++)
            if (altitude(s, 90 - (y + 0.5) * 180 / rows, (x + 0.5) * 360 / cols - 180) < alt) { if (a < 0) a = y; b = y }
        out.push(a < 0 ? [0, 0] : [a, b - a + 1])
    }
    return out
}

var CITIES = [["San Francisco", -8, "us"], ["New York", -5, "us"], ["London", 0, "eu"], ["Berlin", 1, "eu"], ["Tokyo", 9, ""], ["Sydney", 10, "au"]]
// UTC moment of the nth (or, n = 0, the last) Sunday of a month, at an hour UTC
function sunday(y, m, n, hour) {
    var last = new Date(Date.UTC(y, m + 1, 0)), first = new Date(Date.UTC(y, m, 1))
    var day = n ? 1 + (7 - first.getUTCDay()) % 7 + 7 * (n - 1) : last.getUTCDate() - last.getUTCDay()
    return Date.UTC(y, m, day, hour)
}
function offset(city, d) {
    var t = d.getTime(), y = d.getUTCFullYear(), o = city[1], on = false
    if (city[2] === "us") on = t >= sunday(y, 2, 2, 2 - o) && t < sunday(y, 10, 1, 1 - o)
    else if (city[2] === "eu") on = t >= sunday(y, 2, 0, 1) && t < sunday(y, 9, 0, 1)
    else if (city[2] === "au") on = t < sunday(y, 3, 1, 2 - o) || t >= sunday(y, 9, 1, 2 - o)
    return o + (on ? 1 : 0)
}
function two(n) { return n < 10 ? "0" + n : "" + n }
// i = 0 is UTC, then the cities
function clock(i, d, twelve) {
    var c = i % (CITIES.length + 1), t = new Date(d.getTime() + (c ? offset(CITIES[c - 1], d) : 0) * 3600000), h = t.getUTCHours()
    return (c ? CITIES[c - 1][0] : "UTC") + " " + (twelve ? (h % 12 || 12) + ":" + two(t.getUTCMinutes()) + (h < 12 ? "a" : "p") : two(h) + ":" + two(t.getUTCMinutes()))
}
