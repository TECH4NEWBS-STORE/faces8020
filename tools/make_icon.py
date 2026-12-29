# Faces8020 launcher icon in the stock Sailfish OS style (like the other 8020 apps):
# a circle with one square corner, soft diagonal gradient, pale inner disc and a
# muted, flat glyph (closed flip phone with a clock) on violet. Drawn large, scaled down.
# Writes icons/<size>.png, qml/images/faces.png (cover) and logo-preview.png.
import os
import sys
from PIL import Image, ImageDraw, ImageChops

OUT = sys.argv[1] if len(sys.argv) > 1 else "."
S = 1032            # 86 * 12
K = S / 86.0        # template units -> pixels

OUTER_TL = (214, 170, 255)
OUTER_BR = (122, 66, 200)
INNER_TL = (250, 244, 255)
INNER_BR = (232, 214, 250)
GLYPH = (84, 60, 120)
GLYPH_SHADE = (60, 40, 92)
ARROW = (246, 238, 255)


def gradient(size, c0, c1):
    w, h = size
    g = Image.new("RGB", (w, h))
    px = g.load()
    for y in range(h):
        for x in range(w):
            t = (x + y) / float(w + h - 2)
            px[x, y] = tuple(int(c0[i] + (c1[i] - c0[i]) * t) for i in range(3))
    return g


def shape_mask():
    """Circle with the top-right corner left square."""
    m = Image.new("L", (S, S), 0)
    d = ImageDraw.Draw(m)
    d.ellipse([0, 0, S - 1, S - 1], fill=255)
    d.rounded_rectangle([S // 2, 0, S - 1, S // 2], radius=int(3 * K), fill=255)
    d.rectangle([S // 2, int(3 * K), S - 1, S // 2], fill=255)
    d.rectangle([S // 2, 0, S - int(3 * K), S // 2], fill=255)
    return m


def main():
    small = 258
    outer = gradient((small, small), OUTER_TL, OUTER_BR).resize((S, S), Image.BICUBIC)
    icon = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    icon.paste(outer, (0, 0), shape_mask())

    r = int(33 * K)
    cx, cy = S // 2, S // 2
    inner = gradient((small, small), INNER_TL, INNER_BR).resize((2 * r, 2 * r), Image.BICUBIC)
    dm = Image.new("L", (2 * r, 2 * r), 0)
    ImageDraw.Draw(dm).ellipse([0, 0, 2 * r - 1, 2 * r - 1], fill=255)
    icon.paste(inner, (cx - r, cy - r), dm)

    d = ImageDraw.Draw(icon)
    u = K * 1.1
    # closed flip phone with a little front screen showing clock hands
    for col, dy in ((GLYPH_SHADE, 1.4 * u), (GLYPH, 0)):
        d.rounded_rectangle([cx - 13 * u, cy - 20 * u + dy, cx + 13 * u, cy + 20 * u + dy], radius=int(4 * u), fill=col)
    d.rectangle([cx - 13 * u, cy + 13 * u, cx + 13 * u, cy + 14.2 * u], fill=GLYPH_SHADE)
    d.rounded_rectangle([cx - 9.5 * u, cy - 16 * u, cx + 9.5 * u, cy + 8.5 * u], radius=int(1.5 * u), fill=ARROW)
    mx, my = cx, cy - 4 * u
    d.ellipse([mx - 7.5 * u, my - 7.5 * u, mx + 7.5 * u, my + 7.5 * u], outline=GLYPH, width=int(1.5 * u))
    d.line([mx, my, mx, my - 5 * u], fill=GLYPH, width=int(1.6 * u))
    d.line([mx, my, mx + 3.6 * u, my + 2 * u], fill=GLYPH, width=int(1.6 * u))

    alpha = ImageChops.multiply(icon.split()[3], shape_mask())
    icon.putalpha(alpha)

    os.makedirs(os.path.join(OUT, "icons"), exist_ok=True)
    for size in (86, 108, 128, 172, 256):
        icon.resize((size, size), Image.LANCZOS).save(os.path.join(OUT, "icons", "%d.png" % size))
    os.makedirs(os.path.join(OUT, "qml", "images"), exist_ok=True)
    icon.resize((172, 172), Image.LANCZOS).save(os.path.join(OUT, "qml", "images", "faces.png"))
    icon.resize((256, 256), Image.LANCZOS).save(os.path.join(OUT, "logo-preview.png"))
    print("icons written to", os.path.join(OUT, "icons"))


if __name__ == "__main__":
    main()
