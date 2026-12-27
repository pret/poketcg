#!/usr/bin/env python3
"""Copy a card's art and put a small "ex" badge in its bottom-right corner.

    add_ex_badge.py src/gfx/cards/chansey.png src/gfx/cards/chanseyex.png

Works on the 64x48, 4-color card art: the badge uses the art's own darkest
and lightest colors, so the palette doesn't change.
"""
import sys
from PIL import Image

E = [".##.", "#..#", "####", "#...", ".###"]
X = ["#..#", "#..#", ".##.", "#..#", "#..#"]


def lum(c):
    return .3 * c[0] + .59 * c[1] + .11 * c[2]


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    im = Image.open(sys.argv[1]).copy()
    if im.mode != "P" or im.size != (64, 48):
        sys.exit("Expected a 64x48 indexed card picture.")
    pal = im.getpalette()[:12]
    cols = [tuple(pal[i * 3:i * 3 + 3]) for i in range(4)]
    light = max(range(4), key=lambda i: lum(cols[i]))
    dark = min(range(4), key=lambda i: lum(cols[i]))
    px = im.load()
    w, h = im.size
    x0, y0 = w - 12, h - 8
    for y in range(y0, h):
        for x in range(x0, w):
            px[x, y] = light if x == x0 or y == y0 else dark  # light edge, dark box
    for r in range(5):
        for c in range(4):
            if E[r][c] == "#":
                px[x0 + 2 + c, y0 + 2 + r] = light
            if X[r][c] == "#":
                px[x0 + 7 + c, y0 + 2 + r] = light
    im.save(sys.argv[2])


if __name__ == "__main__":
    main()
