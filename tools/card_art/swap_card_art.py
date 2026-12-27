#!/usr/bin/env python3
"""Replace placeholder card art in your own copy of the game with the printed cards' art.

    pip install requests beautifulsoup4 pillow numpy
    python tools/card_art/swap_card_art.py                      all cards in card_art.csv
    python tools/card_art/swap_card_art.py --only aron lairon
    python tools/card_art/swap_card_art.py --convert in.jpg aron.png
    python tools/card_art/swap_card_art.py --full               full color, full size

Downloads each card once through cardart.py (kept in art-cache/, which git ignores), clips the art,
converts it to the game's format (64x48, 4 Game Boy Color colors, light to dark)
and writes it over the file of the same name in src/gfx/cards/.

With --full the game isn't touched: the clipped art is saved in full color and at the largest size the
site has, under the same file names as src/gfx/cards/, in tools/card_art/full-art/ (git ignores it too).
Art that is already there is skipped, so you can stop and carry on later. Delete a file to get it again.

The art belongs to The Pokemon Company and its partners: keep the result on your
own computer, and don't commit or push it. Undo with:  git checkout -- src/gfx/cards
"""
import argparse
import csv
import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import quote

import numpy as np
from PIL import Image, ImageEnhance, ImageOps

import cardart

HERE = Path(__file__).resolve().parent
SIZE = (64, 48)
BAYER = (np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) + 0.5) / 16 - 0.5
LUMA = np.array([0.30, 0.59, 0.11])


def gbc(colors):
    """Snap colors to what the Game Boy Color can show (5 bits per channel)."""
    five = np.clip(np.round(np.asarray(colors) * 31 / 255), 0, 31).astype(int)
    return (five << 3) | (five >> 2)


def four_colors(px):
    """Four distinct colors that suit the picture, ordered light to dark."""
    flat = px.reshape(-1, 3)
    weight = np.sqrt(LUMA)
    order = np.argsort(flat @ LUMA)
    centers = np.array([flat[part].mean(axis=0) for part in np.array_split(order, 4)])
    for _ in range(30):
        near = (((flat[:, None] - centers) * weight) ** 2).sum(axis=2).argmin(axis=1)
        centers = np.array([flat[near == i].mean(axis=0) if (near == i).any() else centers[i]
                            for i in range(4)])
    centers = centers[np.argsort(-(centers @ LUMA))]
    # Stretch the ends a little: averages come out duller than the picture.
    mid = centers.mean(axis=0)
    centers[0] += (centers[0] - mid) * 0.15
    centers[3] += (centers[3] - mid) * 0.15
    pal = gbc(np.clip(centers, 0, 255))
    seen = set()
    for i in range(4):                      # flat pictures can repeat a color
        while tuple(pal[i]) in seen:
            v = pal[i] >> 3
            v = v - 1 if v.min() > 0 else np.minimum(v + 1, 31)
            pal[i] = (v << 3) | (v >> 2)
        seen.add(tuple(pal[i]))
    return pal[np.argsort(-(pal @ LUMA), kind="stable")]


def convert(art, focus=50, dither=0.5):
    """Turn a picture into a 64x48 indexed image with exactly four colors."""
    art = ImageOps.fit(art.convert("RGB"), SIZE, Image.LANCZOS, centering=(focus / 100, 0.5))
    art = ImageEnhance.Contrast(ImageOps.autocontrast(art, cutoff=1, preserve_tone=True)).enhance(1.1)
    px = np.asarray(art).astype(float)
    pal = four_colors(px)
    step = np.abs(np.diff(pal @ LUMA)).mean()
    tiled = np.tile(BAYER, (SIZE[1] // 4, SIZE[0] // 4))[..., None]
    noisy = px + tiled * step * dither
    index = (((noisy[:, :, None] - pal) * np.sqrt(LUMA)) ** 2).sum(axis=3).argmin(axis=2)
    out = Image.fromarray(index.astype(np.uint8), "P")
    out.putpalette(pal.astype(np.uint8).tobytes())
    if len(np.unique(index)) != 4:
        raise cardart.CardArtError("the picture is too flat for four colors")
    return out


def set_slug(name):
    return cardart.slug(name.replace("&", " and "))


def card_image(card, web, large):
    """Download the card's picture: the page's own, or the biggest it offers."""
    if large and card.large and card.large != card.image:
        try:
            img = cardart.load_image(web.get(card.large).content)
            if 0.65 < img.width / img.height < 0.78:    # a card, not a banner or a logo
                return img
        except cardart.CardArtError:
            pass
    return cardart.load_image(web.get(card.image).content)


def fetch(row, web, cache, opts, large=False):
    """Return the clipped art for one card, downloading the card if needed."""
    saved = cache / f"{row['file']}.png"
    if saved.exists():
        return Image.open(saved)
    url = "https://www.tcgcollector.com/cards/intl?nameSearch=" + quote(row["name"])
    want = re.compile(rf"/cards/\d+/.*-{re.escape(set_slug(row['set']))}-0*{row['number']}-\d+$")
    links = cardart.card_links(web.get(url).text, url, want)
    if len(links) != 1:
        raise cardart.CardArtError(f"{len(links)} matches for {row['set']} {row['number']}")
    card = cardart.parse_card_page(web.get(links[0]).text, links[0])
    if not card:
        raise cardart.CardArtError(f"found no card on {links[0]}")
    img = card_image(card, web, large)
    opts = argparse.Namespace(**{**vars(opts), "layout": row.get("layout") or "auto"})
    layout, box = cardart.choose_box(img, card, opts)
    art = cardart.render(img, box, opts)
    cache.mkdir(parents=True, exist_ok=True)
    part = saved.with_suffix(".part")     # so that stopping halfway leaves no broken file
    art.save(part, "PNG")
    part.replace(saved)
    return art


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("repo", nargs="?", type=Path, default=HERE.parents[1],
                   help="your copy of the poketcg repo (default: the one this script is in)")
    p.add_argument("--only", nargs="+", metavar="FILE", help="just these art files, e.g. aron lairon")
    p.add_argument("--list", type=Path, default=HERE / "card_art.csv", help="card list (default: card_art.csv)")
    p.add_argument("--cache", type=Path, default=HERE / "art-cache", help="folder for downloaded art")
    p.add_argument("--full", nargs="?", type=Path, const=HERE / "full-art", metavar="FOLDER",
                   help="save full color, full size art in FOLDER instead (default: full-art/ here)")
    p.add_argument("--convert", nargs=2, metavar=("IN", "OUT"), help="convert one picture and stop")
    p.add_argument("--dither", type=float, default=0.5, help="0 is flat color, 1 is strong (default: 0.5)")
    a = p.parse_args()

    if a.convert:
        try:
            convert(cardart.load_image(Path(a.convert[0]).read_bytes()), dither=a.dither).save(a.convert[1])
        except (OSError, cardart.CardArtError) as e:
            sys.exit(f"error: {e}")
        return
    cards = a.repo / "src/gfx/cards"
    if not cards.is_dir():
        p.error(f"{cards} not found: is that the poketcg folder?")
    rows = list(csv.DictReader(a.list.open(encoding="utf-8")))
    if a.only:
        unknown = set(a.only) - {r["file"] for r in rows}
        if unknown:
            p.error("not in the card list: " + ", ".join(sorted(unknown)))
        rows = [r for r in rows if r["file"] in a.only]

    if a.full and a.full.resolve() == cards.resolve():
        p.error("--full can't write into src/gfx/cards: the game needs its own small pictures there")

    web = cardart.Web(1.5)
    opts = cardart.build_parser().parse_args(["-"])
    badge = a.repo / "tools/add_ex_badge.py"
    done, failed = 0, []
    for row in rows:
        target = cards / f"{row['file']}.png"
        if not target.exists():
            print(f"  {row['file']}: not in this branch, skipped")
            continue
        if a.full:
            try:
                had = (a.full / target.name).exists()
                art = fetch(row, web, a.full, opts, large=True)
            except (cardart.CardArtError, OSError) as e:
                failed.append(row["file"])
                print(f"  {row['file']}: {e}", file=sys.stderr)
                continue
            done += 1
            print(f"  {target.name}  {art.width}x{art.height}" + ("  (already there)" if had else f"  ({row['name']}, {row['set']} {row['number']})"))
            continue
        try:
            art = convert(fetch(row, web, a.cache, opts), float(row["focus"]), a.dither)
            art.save(target)
            if row["name"].endswith(" ex") and badge.exists():
                subprocess.run([sys.executable, badge, target, target], check=True)
        except (cardart.CardArtError, OSError, subprocess.CalledProcessError) as e:
            failed.append(row["file"])
            print(f"  {row['file']}: {e}", file=sys.stderr)
            continue
        done += 1
        print(f"  {target.name}  ({row['name']}, {row['set']} {row['number']})")
    print(f"{done} {'in ' + str(a.full) if a.full else 'replaced'}, {len(failed)} failed" + (": " + " ".join(failed) if failed else ""))
    sys.exit(bool(failed))


if __name__ == "__main__":
    main()
