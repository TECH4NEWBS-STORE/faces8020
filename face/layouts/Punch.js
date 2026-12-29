.pragma library
// Hollerith code as the IBM 029 card punch made it. Rows from the top: 12, 11, 0, 1 ... 9 are 0 ... 11 here.
function holes(c) {
    var n = "0123456789".indexOf(c)
    if (c === "" || c === " ") return []
    if (n >= 0) return [n + 2]
    if (c === ":") return [4, 10]
    n = "ABCDEFGHI".indexOf(c); if (n >= 0) return [0, n + 3]
    n = "JKLMNOPQR".indexOf(c); if (n >= 0) return [1, n + 3]
    n = "STUVWXYZ".indexOf(c); if (n >= 0) return [2, n + 4]
    return []
}
