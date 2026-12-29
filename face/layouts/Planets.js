.pragma library
// Planets around the sun from JPL's approximate elements (Standish, 1800-2050), orbits taken as flat. Good to about a degree.
// name, a (AU), eccentricity, mean longitude + per century, perihelion + per century, color
var P = [
    ["Mercury", 0.38710, 0.20564, 252.25032, 149472.67411, 77.45780, 0.16048, "#b0a090"],
    ["Venus", 0.72334, 0.00678, 181.97910, 58517.81539, 131.60247, 0.00268, "#ffe0a0"],
    ["Earth", 1.00000, 0.01671, 100.46457, 35999.37245, 102.93768, 0.32327, "#40a0ff"],
    ["Mars", 1.52371, 0.09339, -4.55343, 19140.30268, -23.94363, 0.44441, "#ff5030"],
    ["Jupiter", 5.20289, 0.04839, 34.39644, 3034.74613, 14.72848, 0.21253, "#e0b080"],
    ["Saturn", 9.53668, 0.05386, 49.95424, 1222.49362, 92.59888, -0.41897, "#f0d890"],
    ["Uranus", 19.18916, 0.04726, 313.23810, 428.48203, 170.95428, 0.40805, "#90e8e8"],
    ["Neptune", 30.06992, 0.00859, -55.12003, 218.45945, 44.96476, -0.32241, "#5070ff"]
]
// [longitude in degrees, distance from the sun in AU]
function where(i, d) {
    var T = (d.getTime() / 86400000 - 10957.5) / 36525, p = P[i], r = Math.PI / 180
    var w = p[5] + p[6] * T, M = ((p[3] + p[4] * T - w) % 360) * r, E = M
    for (var k = 0; k < 8; k++) E -= (E - p[2] * Math.sin(E) - M) / (1 - p[2] * Math.cos(E))
    var v = 2 * Math.atan2(Math.sqrt(1 + p[2]) * Math.sin(E / 2), Math.sqrt(1 - p[2]) * Math.cos(E / 2)) / r
    return [((v + w) % 360 + 360) % 360, p[1] * (1 - p[2] * Math.cos(E))]
}
// Minutes a radio signal takes from Earth
function delay(i, d) {
    var a = where(2, d), b = where(i, d), r = Math.PI / 180
    return Math.sqrt(a[1] * a[1] + b[1] * b[1] - 2 * a[1] * b[1] * Math.cos((a[0] - b[0]) * r)) * 8.3167
}
function delayText(i, d) { var m = delay(i, d); return P[i][0] + " " + (m < 60 ? Math.round(m) + " min" : Math.floor(m / 60) + "h " + Math.round(m % 60) % 60 + "m") }
