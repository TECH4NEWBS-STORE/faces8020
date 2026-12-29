#!/usr/bin/env python3
"""Cuts the digits of the Blocks face into four-square pieces that can really be dropped in:  make_blocks.py > face/layouts/Blocks.js"""
import json, random
G = ["### # ## ## ####", " # ##  #  # ###", "###  #####  ###", "###  ####  ####", "# ## ####  #  #", "####  ###  ####", "####  #### ####", "###  #  #  #  #", "#### ##### ####", "#### ####  ####"]
G[0] = "#### ## ## ####"
BASE = {"I": [(0,0),(1,0),(2,0),(3,0)], "O": [(0,0),(1,0),(0,1),(1,1)], "T": [(0,0),(1,0),(2,0),(1,1)], "S": [(1,0),(2,0),(0,1),(1,1)], "Z": [(0,0),(1,0),(1,1),(2,1)], "J": [(0,0),(0,1),(1,1),(2,1)], "L": [(2,0),(0,1),(1,1),(2,1)]}
def norm(c):
    y0 = min(y for x, y in c); x0 = min(x for x, y in c if y == y0)
    return tuple(sorted((x - x0, y - y0) for x, y in c))
SH = set()
for k, c in BASE.items():
    for _ in range(4):
        c = [(-y, x) for x, y in c]; SH.add((k, norm(c)))
SH = sorted(SH)
def tile(left):
    if not left: return []
    x, y = min(left, key=lambda p: (p[1], p[0]))
    for k, c in sorted(SH, key=lambda s: random.random() + (s[0] == "O") * 0.8):
        cells = {(x + a, y + b) for a, b in c}
        if cells <= left:
            r = tile(left - cells)
            if r is not None: return [(k, sorted(cells))] + r
    return None
def order(ps):
    out, rest = [], list(ps)
    while rest:
        # may land when nothing still to come lies below it in any of its columns
        ok = [p for p in rest if not any(q is not p and any(a == c and b > d for a, b in q[1] for c, d in p[1]) for q in rest)]
        if not ok: return None
        p = max(ok, key=lambda p: max(y for x, y in p[1])); out.append(p); rest.remove(p)
    return out
random.seed(8020); res = []
for g in G:
    assert len(g) == 15
    cells = {(2 * (i % 3) + a, 2 * (i // 3) + b) for i, c in enumerate(g) if c == "#" for a in (0, 1) for b in (0, 1)}
    best = None
    for _ in range(300):
        o = order(tile(frozenset(cells)))
        if o and (best is None or len({k for k, c in o}) > len({k for k, c in best})): best = o
    res.append([[k, [v for c in cs for v in c]] for k, cs in best])
print(".pragma library\n// Digits, 6 x 10, as pieces in the order they fall: [shape, [x, y, x, y ...]]. Made by tools/make_blocks.py.\nvar DIGITS = " + json.dumps(res, separators=(",", ":")) +
 '\nvar COLORS = { I: "#20e0ff", O: "#ffd800", T: "#a860ff", S: "#30e040", Z: "#ff2020", J: "#2080ff", L: "#ff8010" }')
