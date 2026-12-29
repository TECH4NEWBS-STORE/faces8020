#!/usr/bin/env python3
"""World map for the Daylight face, from Natural Earth's public-domain 1:110m land:  make_world.py land.geojson > face/layouts/World.js"""
import json, sys
from PIL import Image, ImageDraw
W, H, K = 128, 64, 8
im = Image.new("L", (W * K, H * K)); d = ImageDraw.Draw(im)
for f in json.load(open(sys.argv[1]))["features"]:
    g = f["geometry"]
    for poly in ([g["coordinates"]] if g["type"] == "Polygon" else g["coordinates"]):
        for i, ring in enumerate(poly):
            d.polygon([((x + 180) / 360 * W * K, (90 - y) / 180 * H * K) for x, y, *_ in ring], fill=0 if i else 255)
im = im.resize((W, H), Image.BOX); runs = []
for y in range(H):
    x = 0
    while x < W:
        if im.getpixel((x, y)) > 115:
            s = x
            while x < W and im.getpixel((x, y)) > 115: x += 1
            runs.append([s, y, x - s])
        else: x += 1
print(".pragma library\n// Land as [x, y, width] on a 128 x 64 map. Made by tools/make_world.py from Natural Earth (public domain).\nvar LAND = " + json.dumps(runs, separators=(",", ":")))
