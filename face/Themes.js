.pragma library
// Everything a face can be. A face ("theme") is a small flat object, stored as JSON in dconf.
// Shared by the outer display (Face.qml, inside lipstick) and the Faces app.

var KEY = "/apps/faces8020/active"
var MINE_KEY = "/apps/faces8020/mine"
var VIEW_KEY = "/desktop/lipstick-jolla-home/aux_display_view"
var OUR_PREFIX = "/usr/share/harbour-faces8020/"
var STOCK_VIEW = "/usr/share/feature-commodore/auxdisplay/AuxDisplay.qml"

// step: pixel fonts only look right at multiples of their grid
var FONTS = [
    { id: "clean",    name: "Clean",       file: "Poppins.ttf",         step: 1,  small: 13 },
    { id: "thin",     name: "Thin",        file: "LatoLight.ttf",       step: 1,  small: 14, text: "clean" },
    { id: "tall",     name: "Tall",        file: "BarlowCondensed.ttf", step: 1,  small: 16 },
    { id: "lcd",      name: "LCD digits",  file: "DSEG7.ttf",           step: 1,  small: 14, text: "mono" },
    { id: "terminal", name: "Terminal",    file: "VT323.ttf",           step: 16, small: 16 },
    { id: "8bit",     name: "8-bit",       file: "PressStart2P.ttf",    step: 8,  small: 8 },
    { id: "pixel",    name: "Pixel",       file: "Silkscreen.ttf",      step: 8,  small: 8 },
    { id: "mono",     name: "Mono",        file: "ShareTechMono.ttf",   step: 1,  small: 14 },
    { id: "future",   name: "Future",      file: "Audiowide.ttf",       step: 1,  small: 12 },
    { id: "seventies",name: "Seventies",   file: "Righteous.ttf",       step: 1,  small: 14 },
    { id: "deco",     name: "Art deco",    file: "Limelight.ttf",       step: 1,  small: 13 },
    { id: "desktop",  name: "Desktop",     file: "Jersey10.ttf",        step: 16, small: 16 }
]

var LAYOUTS = [
    { id: "digital",  name: "Classic" },
    { id: "minimal",  name: "Time only" },
    { id: "stack",    name: "Stacked" },
    { id: "watch",    name: "LCD watch" },
    { id: "terminal", name: "Computer" },
    { id: "flip",     name: "Flip clock" },
    { id: "analog",   name: "Hands" },
    { id: "words",    name: "In words" },
    { id: "ring",     name: "Battery ring" },
    { id: "orbit",    name: "Orbit" },
    { id: "bsd",      name: "BSD console" },
    { id: "win98",    name: "Windows 98" },
    { id: "xp",       name: "Windows XP" },
    { id: "arcade",   name: "Arcade" },
    { id: "nixie",    name: "Nixie tubes" },
    { id: "guru",     name: "Guru Meditation" },
    { id: "starship", name: "Starship" },
    { id: "onebit",   name: "1984 desktop" },
    { id: "xbox", name: "Green X" },
    { id: "ring360", name: "Ring of light" },
    { id: "crossbar", name: "Crossbar" },
    { id: "handheld", name: "Game handheld" },
    { id: "channels", name: "Channels" },
    { id: "pong", name: "Pong" },
    { id: "snake", name: "Snake" },
    { id: "clickwheel", name: "Click wheel" },
    { id: "amp", name: "Desktop player" },
    { id: "swirl", name: "Swirl" },
    { id: "fetch", name: "System fetch" },
    { id: "blinken", name: "Blinkenlights" },
    { id: "moon", name: "Moon phase" },
    { id: "life", name: "Game of Life" },
    { id: "epoch", name: "Unix time" },
    { id: "dungeon", name: "Dungeon" },
    { id: "daylight", name: "World daylight" },
    { id: "defrag", name: "Day defrag" },
    { id: "scope", name: "Oscilloscope" },
    { id: "punchcard", name: "Punch card" },
    { id: "resistor", name: "Resistor" },
    { id: "cassette", name: "Cassette" },
    { id: "teletext", name: "Teletext" },
    { id: "orrery", name: "Orrery" },
    { id: "calendar", name: "Month" },
    { id: "morse", name: "Morse lamp" },
    { id: "blocks", name: "Falling blocks" },
    { id: "lander", name: "Moon lander" },
    { id: "marooned", name: "Marooned" },
    { id: "aquarium", name: "Aquarium" },
    { id: "departures", name: "Departures" },
    { id: "sonar", name: "Sonar" },
    { id: "editor", name: "Text editor" },
    { id: "hedge", name: "Hedge maze" },
    { id: "mole", name: "Mole hill" },
    { id: "roadtrip", name: "Road trip" },
    { id: "ducks", name: "Duck crossing" },
    { id: "jellies", name: "Jelly nebula" }
]

var COLORS = [
    { name: "Off-white",  v: "#e8ecf0" },
    { name: "White",      v: "#ffffff" }, { name: "Silver",    v: "#a8b0b8" },
    { name: "Grey",       v: "#606870" }, { name: "Cream",     v: "#ffe8c0" },
    { name: "Yellow",     v: "#ffd800" }, { name: "Amber",     v: "#ffa000" },
    { name: "Orange",     v: "#ff6010" }, { name: "Red",       v: "#ff2020" },
    { name: "Pink",       v: "#ff50a8" }, { name: "Purple",    v: "#a860ff" },
    { name: "Light blue", v: "#8080f8" }, { name: "Blue",      v: "#2080ff" },
    { name: "Cyan",       v: "#20e0ff" }, { name: "Lavender",   v: "#a0a0ff" }, { name: "Mint",      v: "#60ffc0" },
    { name: "Green",      v: "#30e040" }, { name: "Lime",       v: "#a0e040" }, { name: "Leaf",      v: "#80c828" },
    { name: "Ice blue",   v: "#30b8e8" }, { name: "Pale blue", v: "#a0c8ff" },
    { name: "Matrix",     v: "#00ff41" }, { name: "Olive",     v: "#889830" },
    { name: "Moss",       v: "#405010" }, { name: "Dark green", v: "#203008" },
    { name: "Navy",       v: "#000080" }, { name: "Window blue", v: "#0058e0" },
    { name: "Ink",        v: "#101810" }, { name: "Black",      v: "#000000" }
]
var BACKGROUNDS = [
    { name: "Black",      v: "#000000" }, { name: "Charcoal",  v: "#181c20" },
    { name: "Navy",       v: "#081030" }, { name: "Retro blue",v: "#4038a0" },
    { name: "Purple",     v: "#200838" }, { name: "Wine",      v: "#380810" },
    { name: "Brown",      v: "#301808" }, { name: "Forest",    v: "#062010" },
    { name: "Teal",       v: "#008080" }, { name: "Sky",       v: "#4890e8" },
    { name: "Console blue", v: "#0000a0" },
    { name: "LCD grey",   v: "#a8b498" }, { name: "Pea green", v: "#98a818" },
    { name: "Cream",      v: "#f0e4c8" }, { name: "Midnight",  v: "#103060" },
    { name: "Light grey", v: "#e8ecf0" }, { name: "White",     v: "#ffffff" }
]
var PATTERNS = [
    { id: "none", name: "Plain" }, { id: "gradient", name: "Glow" }, { id: "scanlines", name: "Scan lines" },
    { id: "grid", name: "Grid" }, { id: "stars", name: "Stars" }, { id: "sunset", name: "Sunset" },
    { id: "stripes", name: "Retro stripes" }, { id: "rain", name: "Digital rain" }, { id: "hills", name: "Green hill" }
]
var TIMES = [ { id: "phone", name: "Same as phone" }, { id: "12", name: "12-hour" }, { id: "24", name: "24-hour" } ]
var DATES = [
    { id: "phone", name: "Same as phone" },
    { id: "dmy", name: "Mon 28 Dec" }, { id: "mdy", name: "Mon, Dec 28" }, { id: "long", name: "28 December" },
    { id: "longmdy", name: "December 28" }, { id: "day", name: "Monday" }, { id: "slashdmy", name: "28/12/2026" },
    { id: "slashmdy", name: "12/28/2026" }, { id: "dots", name: "28.12.2026" }, { id: "iso", name: "2026-12-28" },
    { id: "none", name: "Off" }
]
var BATTERIES = [
    { id: "both", name: "Icon and %" }, { id: "icon", name: "Icon" }, { id: "percent", name: "Percent" },
    { id: "blocks", name: "Blocks" }, { id: "none", name: "Off" }
]
var SIZES = [ { id: "s", name: "Small" }, { id: "m", name: "Medium" }, { id: "l", name: "Large" } ]
var ONOFF = [ { id: true, name: "On" }, { id: false, name: "Off" } ]

var DEFAULTS = {
    id: "", name: "", layout: "digital", font: "clean", size: "l",
    fg: "#ffffff", accent: "#20e0ff", bg: "#000000", pattern: "none",
    time: "phone", zero: false, date: "phone", batt: "both", signal: true, notif: true, media: true
}

var PRESETS = [
    { id: "breadbin", name: "Breadbin",     layout: "terminal", font: "8bit", fg: "#a0a0ff", accent: "#8080f8", bg: "#4038a0", zero: true },
    { id: "minimal",  name: "Minimal",      layout: "minimal",  font: "thin", fg: "#ffffff", accent: "#606870", batt: "icon", signal: false },
    { id: "watch",    name: "Digital Watch",layout: "watch",    font: "lcd",  fg: "#101810", accent: "#2080ff", bg: "#a8b498", batt: "icon" },
    { id: "synth",    name: "Synthwave",    layout: "digital",  font: "future", fg: "#ffffff", accent: "#ff50a8", bg: "#200838", pattern: "sunset", batt: "icon" },
    { id: "phosphor", name: "Phosphor",     layout: "terminal", font: "terminal", fg: "#30e040", accent: "#30e040", bg: "#000000", pattern: "scanlines", zero: true },
    { id: "flip",     name: "Flip Clock",   layout: "flip",     font: "tall", fg: "#ffe8c0", accent: "#ffa000", bg: "#181c20", zero: true },
    { id: "words",    name: "In Words",     layout: "words",    font: "clean", fg: "#ffffff", accent: "#ffa000", batt: "percent" },
    { id: "stack",    name: "Big Stack",    layout: "stack",    font: "tall", fg: "#ffffff", accent: "#ff6010", zero: true, batt: "percent" },
    { id: "seventies",name: "Seventies",    layout: "digital",  font: "seventies", fg: "#ffe8c0", accent: "#ff6010", bg: "#301808", pattern: "stripes" },
    { id: "handheld", name: "Handheld",     layout: "digital",  font: "8bit", fg: "#203008", accent: "#405010", bg: "#98a818", pattern: "grid", batt: "blocks" },
    { id: "ring",     name: "Battery Ring", layout: "ring",     font: "clean", fg: "#ffffff", accent: "#60ffc0", bg: "#000000", batt: "percent" },
    { id: "deco",     name: "Gentleman",    layout: "analog",   font: "deco", fg: "#ffe8c0", accent: "#ff2020", bg: "#081030", pattern: "gradient", batt: "percent" },
    { id: "matrix",   name: "Matrix",       layout: "digital",  font: "terminal", fg: "#00ff41", accent: "#00ff41", bg: "#000000", pattern: "rain", zero: true, batt: "percent" },
    { id: "openbsd",  name: "OpenBSD",      layout: "bsd",      font: "terminal", fg: "#ffffff", accent: "#ffd800", bg: "#0000a0", zero: true },
    { id: "winxp",    name: "Windows XP",   layout: "xp",       font: "clean", fg: "#000000", accent: "#0058e0", bg: "#4890e8", pattern: "hills", batt: "icon" },
    { id: "win98",    name: "Windows 98",   layout: "win98",    font: "desktop", fg: "#000000", accent: "#000080", bg: "#008080", batt: "icon" },
    { id: "orbit",    name: "Orbit",        layout: "orbit",    font: "thin", fg: "#ffffff", accent: "#ffffff", bg: "#000000", batt: "none", signal: false, date: "none", media: false },
    { id: "arcade",   name: "Arcade",       layout: "arcade",   font: "8bit", fg: "#ffffff", accent: "#30e040", bg: "#000000", zero: true, batt: "blocks" },
    { id: "nixie",    name: "Nixie",        layout: "nixie",    font: "clean", fg: "#ff6010", accent: "#ffa000", bg: "#000000", zero: true, batt: "percent" },
    { id: "guru",     name: "Guru Meditation", layout: "guru",  font: "terminal", fg: "#ffffff", accent: "#ff2020", bg: "#000000", zero: true },
    { id: "starship", name: "Starship",     layout: "starship", font: "tall", fg: "#ffe8c0", accent: "#ffa000", bg: "#000000", zero: true, batt: "percent" },
    { id: "onebit",   name: "1984",         layout: "onebit",   font: "desktop", fg: "#000000", accent: "#000000", bg: "#ffffff", batt: "icon" },
    { id: "xbox", name: "Xbox", layout: "xbox", font: "future", fg: "#ffffff", accent: "#a0e040", bg: "#000000", batt: "icon" },
    { id: "x360", name: "Xbox 360", layout: "ring360", font: "clean", fg: "#606870", accent: "#80c828", bg: "#e8ecf0", batt: "percent" },
    { id: "ps3", name: "PlayStation 3", layout: "crossbar", font: "thin", fg: "#ffffff", accent: "#a0c8ff", bg: "#103060", batt: "icon" },
    { id: "wii", name: "Nintendo Wii", layout: "channels", font: "clean", fg: "#606870", accent: "#30b8e8", bg: "#ffffff", batt: "icon" },
    { id: "psp", name: "PSP", layout: "handheld", font: "clean", fg: "#ffffff", accent: "#a0c8ff", bg: "#4890e8", batt: "icon" },
    { id: "pong", name: "Pong", layout: "pong", font: "8bit", fg: "#ffffff", accent: "#ffffff", bg: "#000000", zero: true, batt: "icon" },
    { id: "snake", name: "Snake", layout: "snake", font: "terminal", fg: "#203008", accent: "#405010", bg: "#98a818", zero: true, batt: "blocks" },
    { id: "clickwheel", name: "Click Wheel", layout: "clickwheel", font: "clean", fg: "#101810", accent: "#2080ff", bg: "#ffffff", batt: "icon" },
    { id: "amp", name: "Amp", layout: "amp", font: "lcd", fg: "#30e040", accent: "#ffd800", bg: "#000000", batt: "percent" },
    { id: "swirl", name: "Swirl", layout: "swirl", font: "seventies", fg: "#606870", accent: "#ff6010", bg: "#ffffff", batt: "icon" },
    { id: "fetch", name: "Penguin Fetch", layout: "fetch", font: "terminal", fg: "#e8ecf0", accent: "#20e0ff", bg: "#181c20", zero: true },
    { id: "blinken", name: "Blinkenlights", layout: "blinken", font: "terminal", fg: "#ffe8c0", accent: "#ff2020", bg: "#103060", batt: "icon", signal: false },
    { id: "moon", name: "Moonlight", layout: "moon", font: "thin", fg: "#ffffff", accent: "#ffe8c0", bg: "#081030", pattern: "stars", batt: "icon" },
    { id: "life", name: "Game of Life", layout: "life", font: "mono", fg: "#30e040", accent: "#ffd800", bg: "#000000", zero: true, batt: "percent" },
    { id: "epoch", name: "Epoch", layout: "epoch", font: "mono", fg: "#ffffff", accent: "#ffa000", bg: "#200838", zero: true, batt: "percent" },
    { id: "dungeon", name: "Dungeon", layout: "dungeon", font: "terminal", fg: "#e8ecf0", accent: "#ffa000", bg: "#000000", zero: true },
    { id: "daylight", name: "Daylight", layout: "daylight", font: "clean", fg: "#ffffff", accent: "#60ffc0", bg: "#103060", batt: "icon" },
    { id: "defrag", name: "Defrag", layout: "defrag", font: "terminal", fg: "#ffffff", accent: "#20e0ff", bg: "#0000a0", zero: true, batt: "percent" },
    { id: "scope", name: "Scope", layout: "scope", font: "mono", fg: "#20e0ff", accent: "#ffd800", bg: "#181c20", zero: true, batt: "percent" },
    { id: "punchcard", name: "Punch Card", layout: "punchcard", font: "terminal", fg: "#ffe8c0", accent: "#ffe8c0", bg: "#062010", zero: true, batt: "percent" },
    { id: "resistor", name: "Resistor", layout: "resistor", font: "clean", fg: "#ffffff", accent: "#ffd800", bg: "#062010", batt: "icon" },
    { id: "cassette", name: "Mixtape", layout: "cassette", font: "seventies", fg: "#ffe8c0", accent: "#ff6010", bg: "#301808", batt: "percent" },
    { id: "teletext", name: "Teletext", layout: "teletext", font: "terminal", fg: "#ffffff", accent: "#ffd800", bg: "#000000", zero: true, batt: "percent" },
    { id: "orrery", name: "Orrery", layout: "orrery", font: "thin", fg: "#ffffff", accent: "#a0c8ff", bg: "#000000", pattern: "stars", batt: "icon" },
    { id: "calendar", name: "Calendar", layout: "calendar", font: "clean", fg: "#000000", accent: "#ff2020", bg: "#ffffff", batt: "icon" },
    { id: "morse", name: "Morse", layout: "morse", font: "deco", fg: "#ffe8c0", accent: "#ffa000", bg: "#380810", batt: "icon" },
    { id: "blocks", name: "Blocks", layout: "blocks", font: "8bit", fg: "#ffffff", accent: "#20e0ff", bg: "#181c20", zero: true, batt: "icon" },
    { id: "lander", name: "Lander", layout: "lander", font: "terminal", fg: "#ffffff", accent: "#30e040", bg: "#000000", zero: true, batt: "percent" },
    { id: "marooned", name: "Marooned", layout: "marooned", font: "clean", fg: "#ffffff", accent: "#ff6010", bg: "#4890e8", batt: "icon" },
    { id: "aquarium", name: "Aquarium", layout: "aquarium", font: "clean", fg: "#ffffff", accent: "#ffa000", bg: "#081030", batt: "percent" },
    { id: "departures", name: "Departures", layout: "departures", font: "mono", fg: "#ffffff", accent: "#ffd800", bg: "#181c20", zero: true, batt: "percent" },
    { id: "sonar", name: "Sonar", layout: "sonar", font: "mono", fg: "#ffffff", accent: "#30e040", bg: "#000000", zero: true, batt: "icon" },
    { id: "editor", name: "Editor", layout: "editor", font: "terminal", fg: "#e8ecf0", accent: "#ffd800", bg: "#181c20", zero: true, batt: "percent" },
    { id: "hedge", name: "Hedge Maze", layout: "hedge", font: "pixel", fg: "#ffe8c0", accent: "#ffa000", bg: "#062010", zero: true, batt: "icon" },
    { id: "mole", name: "Mole Hill", layout: "mole", font: "seventies", fg: "#ffffff", accent: "#ff50a8", bg: "#200838", batt: "icon" },
    { id: "roadtrip", name: "Road Trip", layout: "roadtrip", font: "future", fg: "#ffe8c0", accent: "#ff6010", bg: "#200838", batt: "percent" },
    { id: "ducks", name: "Duck Crossing", layout: "ducks", font: "clean", fg: "#ffffff", accent: "#ffd800", bg: "#062010", batt: "icon" },
    { id: "jellies", name: "Jelly Nebula", layout: "jellies", font: "8bit", fg: "#ffffff", accent: "#60ffc0", bg: "#081030", zero: true, batt: "blocks" }
]

function complete(t) {
    var o = {}, k
    for (k in DEFAULTS) o[k] = t && t[k] !== undefined ? t[k] : DEFAULTS[k]
    return o
}
function parse(json) {
    try { return complete(JSON.parse(json)) } catch (e) { return complete(PRESETS[0]) }
}
function parseList(json) {
    try { var a = JSON.parse(json); return a instanceof Array ? a.map(complete) : [] } catch (e) { return [] }
}
function find(list, id) {
    for (var i = 0; i < list.length; i++) if (list[i].id === id) return list[i]
    return null
}
function font(id) { return find(FONTS, id) || FONTS[0] }

function two(n) { return n < 10 ? "0" + n : "" + n }
var DAYS = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
var MONTHS = ["January", "February", "March", "April", "May", "June", "July", "August", "September",
              "October", "November", "December"]
// mdy: the phone's language puts the month first
function dateText(d, f, mdy) {
    if (f === "phone") f = mdy ? "mdy" : "dmy"
    var day = d.getDate(), mon = d.getMonth(), y = d.getFullYear()
    var wd = DAYS[d.getDay()], m = MONTHS[mon]
    switch (f) {
    case "none": return ""
    case "mdy": return wd.substring(0, 3) + ", " + m.substring(0, 3) + " " + day
    case "long": return day + " " + m
    case "longmdy": return m + " " + day
    case "day": return wd
    case "slashdmy": return two(day) + "/" + two(mon + 1) + "/" + y
    case "slashmdy": return two(mon + 1) + "/" + two(day) + "/" + y
    case "dots": return two(day) + "." + two(mon + 1) + "." + y
    case "iso": return y + "-" + two(mon + 1) + "-" + two(day)
    }
    return wd.substring(0, 3) + " " + day + " " + m.substring(0, 3)
}

var HOURS = ["twelve", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven"]
var MINS = ["", "five", "ten", "quarter", "twenty", "twenty five", "half"]
// To the nearest five minutes: ["ten past", "four"]
function words(d) {
    var step = Math.round(d.getMinutes() / 5), h = d.getHours()
    if (step > 6) h++
    if (step === 12) step = 0
    var hour = HOURS[h % 12]
    if (step === 0) return [hour, "o'clock"]
    if (step <= 6) return [MINS[step] + " past", hour]
    return [MINS[12 - step] + " to", hour]
}
