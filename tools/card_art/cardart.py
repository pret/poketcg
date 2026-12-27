#!/usr/bin/env python3
"""cardart - download trading card images and clip out just the artwork.

Quick start
    pip install requests beautifulsoup4 pillow numpy
    python cardart.py https://www.tcgcollector.com/cards/13/aggron-ex-ruby-and-sapphire-1-109
        -> aggron.jpg

A SOURCE can be a card page, a page that lists cards (search results, a set),
a direct image URL, or an image file on your computer.
"""
from __future__ import annotations

import argparse
import io
import itertools
import json
import re
import sys
import time
import unicodedata
from dataclasses import dataclass, field
from pathlib import Path
from urllib.parse import quote, unquote, urljoin, urlsplit

import numpy as np
import requests
from bs4 import BeautifulSoup
from PIL import Image, ImageCms, ImageOps

VERSION = "1.0"
USER_AGENT = f"cardart/{VERSION} (personal card art downloader)"
MAX_BYTES = 40 * 1024 * 1024
MANIFEST = ".cardart.json"

# Art window for each card design, as fractions of the card: left, top, right,
# bottom. "kind" lets the page's own card type rule layouts out.
LAYOUTS = {
    #                kind        left   top    right  bottom
    "wotc":         ("pokemon", (0.110, 0.114, 0.893, 0.509)),  # 1999-2003
    "ex":           ("pokemon", (0.079, 0.097, 0.927, 0.470)),  # 2003-2007
    "dp":           ("pokemon", (0.071, 0.092, 0.936, 0.500)),  # 2007-2010
    "hgss":         ("pokemon", (0.070, 0.108, 0.940, 0.522)),  # 2010-2011
    "bw":           ("pokemon", (0.084, 0.108, 0.920, 0.497)),  # BW and XY
    "sm":           ("pokemon", (0.077, 0.098, 0.925, 0.472)),  # SM to SV
    "dp-trainer":   ("trainer", (0.070, 0.137, 0.930, 0.500)),
    "bw-trainer":   ("trainer", (0.100, 0.162, 0.905, 0.498)),
    "swsh-trainer": ("trainer", (0.075, 0.142, 0.925, 0.523)),
    # Only used when asked for by name, never picked automatically. The e-Card boxes
    # start further right than the picture, to leave out its rounded corners.
    "ex-trainer":    ("named", (0.097, 0.146, 0.897, 0.483)),   # 2003-2007
    "ex-energy":     ("named", (0.030, 0.098, 0.968, 0.688)),
    "ecard":         ("named", (0.200, 0.127, 0.963, 0.482)),   # 2002-2003
    "ecard-trainer": ("named", (0.200, 0.166, 0.895, 0.502)),
}
# On evolved Pokemon an "Evolves from" strip and a round badge cover part of the
# window. Window top (or bottom) that clears: (the strip, the whole badge).
EVOLVED_TOP = {"wotc": (None, 0.168), "dp": (0.116, 0.163), "hgss": (0.121, 0.121),
               "bw": (0.115, 0.160), "sm": (0.119, 0.186)}
EVOLVED_BOTTOM = {"ex": (None, 0.446)}

# TCG Collector lists cards from before Black & White (2011) as "Unlimited" format
# and later ones as "Standard" or "Expanded".
OLD_LAYOUTS = {"wotc", "ex", "dp", "hgss", "dp-trainer"}

FULL = "full"           # full-art cards: the whole card is the artwork
FULL_WINDOW = (0.065, 0.118, 0.935, 0.520)  # part of a full-art card above the text
MIN_SCORE = 32.0        # below this no rectangular art window was found
# Card types and rarities whose art runs to the edge of the card.
FULL_ART = re.compile(r"full art|(illustration|double|hyper|ultra|shiny ultra) rare|rare ultra"
                      r"|rare (v|vmax|vstar)$|pok.mon (v|vmax|vstar)$|rainbow")
TRAINER_WORDS = ("item", "supporter", "stadium", "trainer", "pokémon tool")
FORMATS = {"jpg": "JPEG", "png": "PNG", "webp": "WEBP"}


class CardArtError(Exception):
    """A problem worth reporting for one card without stopping the rest."""


@dataclass
class Card:
    name: str
    image: str                      # URL or local path
    source: str                     # page or file it came from
    detail: str = ""                # e.g. "Twilight Masquerade 122/167"
    types: list = field(default_factory=list)       # e.g. ["Item", "Pokemon Tool"]
    rarity: str = ""
    evolved: bool = False
    old: bool | None = None         # True: before 2011, False: later, None: unknown
    large: str = ""                 # the picture the page shares, often a bigger one


# --------------------------------------------------------------------------
# Web access
# --------------------------------------------------------------------------
class Web:
    """HTTP client that waits between requests and follows robots.txt."""

    def __init__(self, delay: float):
        self.delay = delay
        self.last = 0.0
        self.rules: dict = {}
        self.session = requests.Session()
        self.session.headers["User-Agent"] = USER_AGENT

    def _get(self, url: str) -> requests.Response:
        for attempt in range(3):
            wait = self.last + self.delay - time.monotonic()
            if wait > 0:
                time.sleep(wait)
            try:
                resp = self.session.get(url, timeout=30, stream=True)
                body = bytearray()
                for chunk in resp.iter_content(65536):
                    body += chunk
                    if len(body) > MAX_BYTES:
                        raise CardArtError(f"file is too large: {url}")
                resp._content = bytes(body)
            except requests.RequestException as e:
                if attempt == 2:
                    raise CardArtError(f"could not reach {url} ({type(e).__name__})")
                time.sleep(2 ** attempt)
                continue
            finally:
                self.last = time.monotonic()
            if resp.status_code in (429, 502, 503, 504) and attempt < 2:
                after = resp.headers.get("Retry-After", "")
                time.sleep(min(int(after), 60) if after.isdigit() else 5 * (attempt + 1))
                continue
            return resp
        raise CardArtError(f"could not reach {url}")

    def _allowed(self, url: str) -> bool:
        p = urlsplit(url)
        site = f"{p.scheme}://{p.netloc}"
        if site not in self.rules:
            resp = self._get(site + "/robots.txt")
            if resp.status_code >= 500:
                raise CardArtError(f"{site}/robots.txt is unavailable, try again later")
            self.rules[site] = parse_robots(resp.text) if resp.ok else []
        return robots_allow(self.rules[site], (p.path or "/") + (f"?{p.query}" if p.query else ""))

    def get(self, url: str) -> requests.Response:
        if not self._allowed(url):
            raise CardArtError(f"the site's robots.txt disallows {url}")
        resp = self._get(url)
        if resp.status_code in (401, 403):
            raise CardArtError(
                f"the site refused the request ({resp.status_code}) for {url}. Save the card "
                "image from your browser and pass the file to cardart instead")
        if not resp.ok:
            raise CardArtError(f"HTTP {resp.status_code} for {url}")
        return resp


def parse_robots(text: str) -> list:
    """Rules that apply to this tool, as (allow, pattern) pairs."""
    groups, agents, in_rules = {}, [], False
    for line in text.splitlines():
        key, sep, value = line.split("#", 1)[0].partition(":")
        key, value = key.strip().lower(), value.strip()
        if not sep:
            continue
        if key == "user-agent":
            if in_rules:
                agents, in_rules = [], False
            agents.append(value.lower())
        elif key in ("allow", "disallow"):
            in_rules = True
            for agent in agents:
                groups.setdefault(agent, [])
                if value:
                    groups[agent].append((key == "allow", value))
    return groups.get("cardart", groups.get("*", []))


def robots_allow(rules: list, path: str) -> bool:
    """Longest matching rule wins; Allow wins a tie (RFC 9309)."""
    best = (-1, True)
    for allow, pattern in rules:
        rx = "".join(".*" if c == "*" else re.escape(c) for c in pattern.removesuffix("$"))
        if re.match(rx + ("$" if pattern.endswith("$") else ""), path):
            best = max(best, (len(pattern), allow))
    return best[1]


# --------------------------------------------------------------------------
# Reading pages
# --------------------------------------------------------------------------
CARD_LINK = re.compile(r"/cards/\d+(/[^/?#]*)?$")


def squash(text: str) -> str:
    return " ".join((text or "").split())


def best_img_url(img, base: str) -> str:
    """Largest URL an <img> offers, including lazy-loaded ones."""
    options = []
    for attr in ("srcset", "data-srcset"):
        for part in re.split(r",\s+", img.get(attr) or ""):
            bits = part.split()
            if bits:
                size = re.match(r"[\d.]+", bits[1]) if len(bits) > 1 else None
                options.append((float(size[0]) if size else 1.0, bits[0].rstrip(",")))
    if options:
        return urljoin(base, max(options)[1])
    for attr in ("data-src", "data-original", "src"):
        if img.get(attr) and not img[attr].startswith("data:"):
            return urljoin(base, img[attr])
    return ""


def parse_card_page(html: str, url: str) -> Card | None:
    soup = BeautifulSoup(html, "html.parser")

    def meta(prop):
        tag = soup.find("meta", property=prop) or soup.find("meta", attrs={"name": prop})
        return squash(tag.get("content")) if tag else ""

    h1 = soup.find("h1")
    title = squash(soup.title.get_text()) if soup.title else ""
    name = squash(h1.get_text(" ")) if h1 else ""
    name = name or re.split(r"\s+[|–—-]\s+|\s+\(", meta("og:title") or title)[0]
    if not name:
        return None

    # The card picture is the image whose alt text starts with the card's name.
    image, alt = "", ""
    for img in soup.find_all("img"):
        text = squash(img.get("alt") or img.get("title"))
        if text.lower().startswith(name.lower()):
            image = best_img_url(img, url)
            alt = text
            if image:
                break
    if not image and meta("og:image"):
        image = urljoin(url, meta("og:image"))
    if not image:
        return None

    m = re.match(re.escape(name) + r"\s*\((.+?)\)(?:\s+\(|\s+[|–—-]\s|$)", alt or title, re.I)
    types = []
    for a in soup.find_all("a", href=re.compile(r"[?&]cardTypes=")):
        types += [squash(t) for t in a.get_text(" ").split(",")]
    rare = soup.find("a", href=re.compile(r"[?&]rarities="))
    text = squash(soup.get_text(" "))
    evolved = "Evolves from " in text
    era = re.search(r"Card format (Unlimited|Standard|Expanded)", text)
    return Card(name, image, url, m[1] if m else "", types,
                squash(rare.get_text(" ")) if rare else "", evolved,
                era[1] == "Unlimited" if era else None,
                urljoin(url, meta("og:image")) if meta("og:image") else "")


def card_links(html: str, url: str, pattern: re.Pattern) -> list:
    soup = BeautifulSoup(html, "html.parser")
    host, found = urlsplit(url).netloc, {}
    for a in soup.find_all("a", href=True):
        link = urljoin(url, a["href"]).split("#")[0]
        if urlsplit(link).netloc == host and pattern.search(link):
            found[link] = True
    return list(found)


# --------------------------------------------------------------------------
# Finding and clipping the art
# --------------------------------------------------------------------------
def load_image(data: bytes) -> Image.Image:
    try:
        img = ImageOps.exif_transpose(Image.open(io.BytesIO(data)))
        img.load()
    except Exception as e:
        raise CardArtError(f"not a readable image ({type(e).__name__})")
    icc = img.info.get("icc_profile")
    if icc and img.mode in ("RGB", "RGBA"):
        try:
            img = ImageCms.profileToProfile(
                img, ImageCms.ImageCmsProfile(io.BytesIO(icc)), ImageCms.createProfile("sRGB"))
        except ImageCms.PyCMSError:
            pass
    has_alpha = img.mode in ("RGBA", "LA", "PA") or "transparency" in img.info
    out = img.convert("RGBA" if has_alpha else "RGB")
    out.info = {}
    return out


def find_window(img: Image.Image, kinds: set, old: bool | None = None) -> tuple:
    """Pick the layout whose borders line up with real edges in the picture.

    Returns (layout, box, score). Each border may shift by about 1.5% to allow
    for scans that are slightly off-centre.
    """
    W, H, SLACK = 400, 560, 6
    flat = Image.new("RGB", img.size, "white")
    flat.paste(img, mask=img.getchannel("A") if img.mode == "RGBA" else None)
    px = np.asarray(flat.resize((W, H), Image.LANCZOS)).astype(np.float32)
    # Colour change across every vertical / horizontal line of the picture. The
    # median along a line is high only when the border is long and continuous.
    dx = np.abs(px[:, 3:] - px[:, :-3]).max(axis=2)
    dy = np.abs(px[3:] - px[:-3]).max(axis=2)
    near = 1 - 0.07 * np.abs(np.arange(-SLACK, SLACK + 1))      # prefer the usual spot

    def edge(strip, pos):
        lines = np.median(strip[pos - 1 - SLACK:pos + SLACK], axis=1) * near
        i = int(lines.argmax())
        return pos - SLACK + i + 0.5, min(float(lines[i]), 120.0)

    best = (FULL, (0.0, 0.0, 1.0, 1.0), -1.0)
    for name, (kind, (l, t, r, b)) in LAYOUTS.items():
        if kind not in kinds or (old is not None and old != (name in OLD_LAYOUTS)):
            continue
        x0, x1, y0, y1 = round(l * W), round(r * W), round(t * H), round(b * H)
        # The evolution badge covers the upper left, so judge around it.
        side = slice(y0 + (y1 - y0) // 4, y1)
        along = slice(x0 + (x1 - x0) // 3, x1)
        found = [edge(dx[side].T, x0), edge(dy[:, along], y0),
                 edge(dx[side].T, x1), edge(dy[:, along], y1)]
        strengths = sorted(s for _, s in found)
        score = sum(strengths[:3]) / 3          # weakest three borders
        if score > best[2]:
            box = (found[0][0] / W, found[1][0] / H, found[2][0] / W, found[3][0] / H)
            best = (name, box, score)
    return best


def choose_box(img: Image.Image, card: Card, opts) -> tuple:
    """Return (layout name, box in fractions of the card)."""
    whole = (0.0, 0.0, 1.0, 1.0)
    if opts.no_clip:
        return "not clipped", whole
    if opts.crop:
        return "custom", opts.crop
    name, box = opts.layout, None
    if name == "auto":
        types = [t.lower() for t in card.types]
        if any(FULL_ART.search(t) for t in (*types, card.rarity.lower())):
            name = FULL
        else:
            trainer = any(t in TRAINER_WORDS for t in types)
            kinds = {"trainer"} if trainer else {"pokemon"} if types else {"pokemon", "trainer"}
            name, box, score = find_window(img, kinds, card.old)
            if opts.verbose:
                print(f"    best layout {name}, score {score:.0f} (needs {MIN_SCORE:.0f})")
            if name == "ex" and card.old is None:
                name = "sm"         # same window; the newer design is likelier
            if score < MIN_SCORE:
                name = FULL
    if name == FULL:
        return (FULL, whole) if opts.full_art == "whole" else ("full art, upper window", FULL_WINDOW)
    l, t, r, b = box or LAYOUTS[name][1]
    if (card.evolved or opts.evolved) and opts.badge != "keep":
        level = 1 if opts.badge == "clear" else 0
        t = max(t, EVOLVED_TOP.get(name, (0, 0))[level] or 0)
        b = min(b, EVOLVED_BOTTOM.get(name, (1, 1))[level] or 1)
    inset = opts.inset / 100
    return name, (l + inset, t + inset * .72, r - inset, b - inset * .72)


def fit_size(have: tuple, want: tuple) -> tuple:
    """Resolve a WxH request where either side may be None."""
    (w, h), (tw, th) = have, want
    scale = min(s for s in (tw and tw / w, th and th / h) if s)
    return max(1, round(w * scale)), max(1, round(h * scale))


def render(img: Image.Image, box: tuple, opts) -> Image.Image:
    want = opts.size
    if want and opts.size_of == "total":
        # The size describes the whole card; the clip is whatever falls out of it.
        size = want if opts.fit == "stretch" and all(want) else fit_size(img.size, want)
        img = img.resize(size, Image.LANCZOS)
    w, h = img.size
    l, t, r, b = round(box[0] * w), round(box[1] * h), round(box[2] * w), round(box[3] * h)
    art = img.crop((l, t, max(r, l + 1), max(b, t + 1)))
    if want and opts.size_of == "clipped":
        if opts.fit == "contain" or not all(want):
            art = art.resize(fit_size(art.size, want), Image.LANCZOS)
        elif opts.fit == "cover":
            art = ImageOps.fit(art, want, Image.LANCZOS)
        else:
            art = art.resize(want, Image.LANCZOS)
    return art


# --------------------------------------------------------------------------
# Saving
# --------------------------------------------------------------------------
def slug(text: str) -> str:
    text = text.replace("♀", " f ").replace("♂", " m ").replace("δ", " delta ").replace("★", " star ")
    text = re.sub(r"['’.]", "", unicodedata.normalize("NFKD", text))
    # Drop Latin accents only; Japanese voicing marks change the letter.
    text = unicodedata.normalize("NFC", re.sub(r"[\u0300-\u036f]", "", text))
    text = re.sub(r"[^\w]+", "-", text.lower()).strip("-_")[:120]
    if re.fullmatch(r"con|prn|aux|nul|com\d|lpt\d", text):
        text += "-card"                         # reserved names on Windows
    return text or "card"


class Library:
    """Output folder that remembers which card each file came from."""

    def __init__(self, folder: Path, ext: str, long_names: bool):
        self.folder, self.ext, self.long_names = folder, ext, long_names
        self.path = folder / MANIFEST
        try:
            self.files = json.loads(self.path.read_text("utf-8"))
        except (OSError, ValueError):
            self.files = {}

    def pick(self, card: Card, name: str | None) -> tuple:
        """Return (path, already_have_it). Never returns another card's file."""
        full = slug(f"{card.name} {card.detail}")
        base = slug(name) if name else full if self.long_names else slug(card.name)
        stems = [base] if name else list(dict.fromkeys([base, full]))
        for stem in itertools.chain(stems, (f"{stems[-1]}-{n}" for n in itertools.count(2))):
            path = self.folder / f"{stem}.{self.ext}"
            if not path.exists():
                return path, False
            if self.files.get(path.name) == card.source:
                return path, True

    def save(self, img: Image.Image, path: Path, card: Card, quality: int):
        self.folder.mkdir(parents=True, exist_ok=True)
        opts = {}
        if self.ext == "jpg":
            if img.mode == "RGBA":
                flat = Image.new("RGB", img.size, "white")
                flat.paste(img, mask=img.getchannel("A"))
                img = flat
            opts = {"quality": quality, "subsampling": 0}
        elif self.ext == "webp":
            opts = {"quality": quality, "method": 6}
        tmp = path.with_name(path.name + ".part")
        img.save(tmp, FORMATS[self.ext], **opts)
        tmp.replace(path)
        self.files[path.name] = card.source
        self.path.write_text(json.dumps(self.files, indent=1, ensure_ascii=False), "utf-8")


# --------------------------------------------------------------------------
# Command line
# --------------------------------------------------------------------------
def size_arg(text: str) -> tuple:
    m = re.fullmatch(r"(\d*)x(\d*)|(\d+)", text.strip().lower())
    w, h = ((m[1] or m[3]), m[2]) if m else (None, None)
    if not (w or h):
        raise argparse.ArgumentTypeError("use 800x600, 800 or 800x (width only), or x600 (height only)")
    out = tuple(int(v) if v else None for v in (w, h))
    if any(v is not None and not 1 <= v <= 10000 for v in out):
        raise argparse.ArgumentTypeError("sizes must be between 1 and 10000 pixels")
    return out


def crop_arg(text: str) -> tuple:
    try:
        l, t, r, b = (float(v.strip(" %")) / 100 for v in text.split(","))
    except ValueError:
        raise argparse.ArgumentTypeError("use four percentages: LEFT,TOP,RIGHT,BOTTOM, e.g. 8,10,92,47")
    if not (0 <= l < r <= 1 and 0 <= t < b <= 1):
        raise argparse.ArgumentTypeError("percentages must be 0-100, with left < right and top < bottom")
    return l, t, r, b


def number(kind, low, high):
    def check(text):
        try:
            v = kind(text)
        except ValueError:
            v = None
        if v is None or not low <= v <= high:
            raise argparse.ArgumentTypeError(f"must be a number from {low} to {high}")
        return v
    return check


def pattern_arg(text: str) -> re.Pattern:
    try:
        return re.compile(text)
    except re.error as e:
        raise argparse.ArgumentTypeError(f"not a valid pattern: {e}")


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="cardart", formatter_class=argparse.RawDescriptionHelpFormatter,
        description="Download trading card images and clip out just the artwork.",
        epilog="""examples:
  cardart.py https://www.tcgcollector.com/cards/13/aggron-ex-ruby-and-sapphire-1-109
  cardart.py --search Aggron --limit 5 -o art
  cardart.py URL -f png --size 800                    the art is 800 px wide
  cardart.py URL --size 800 --size-of total           the card is 800 px wide, then clipped
  cardart.py URL --size 512x512 --fit cover           exact square
  cardart.py scan.jpg --name Aggron --crop 8,10,92,47
""")
    p.add_argument("sources", nargs="*", metavar="SOURCE",
                   help="card page, listing page, image URL or image file")
    p.add_argument("--search", metavar="NAME", help="search TCG Collector for a card name")
    p.add_argument("--region", choices=("intl", "jp"), default="intl", help="region for --search (default: intl)")
    p.add_argument("--from-file", metavar="FILE", help="text file with one source per line")
    p.add_argument("--limit", type=number(int, 1, 10000), default=20,
                   help="most cards to take from each listing or search (default: 20)")
    p.add_argument("--link-pattern", type=pattern_arg, default=CARD_LINK, metavar="REGEX",
                   help="which links on a listing page are cards, for other sites")

    g = p.add_argument_group("output")
    g.add_argument("-o", "--output", type=Path, default=Path("."), metavar="DIR", help="folder to save in")
    g.add_argument("-f", "--format", choices=("jpg", "jpeg", "png", "webp"), default="jpg", help="default: jpg")
    g.add_argument("-q", "--quality", type=number(int, 1, 100), default=95, help="jpg/webp quality (default: 95)")
    g.add_argument("--name", help="file name to use instead of the card's name (single card)")
    g.add_argument("--long-names", action="store_true", help="always add the set and number to the name")
    g.add_argument("--overwrite", action="store_true", help="redo cards already in the folder")

    g = p.add_argument_group("size")
    g.add_argument("-s", "--size", type=size_arg, metavar="WxH", help="800x600, 800 (width) or x600 (height)")
    g.add_argument("--size-of", choices=("clipped", "total"), default="clipped",
                   help="clipped: --size is the finished art (default). "
                        "total: --size is the whole card, which is then clipped")
    g.add_argument("--fit", choices=("contain", "cover", "stretch"), default="contain",
                   help="when --size has both sides: contain keeps the shape and fits inside (default), "
                        "cover trims to the exact size, stretch distorts")

    g = p.add_argument_group("clipping")
    g.add_argument("--no-clip", action="store_true", help="save the whole card")
    g.add_argument("--layout", choices=("auto", *LAYOUTS, FULL), default="auto", help="card design (default: auto)")
    g.add_argument("--crop", type=crop_arg, metavar="L,T,R,B", help="exact clip in percent of the card")
    g.add_argument("--badge", choices=("strip", "clear", "keep"), default="strip",
                   help='evolved cards: strip trims the "Evolves from" text (default), clear also '
                        "trims past the round badge, keep trims nothing")
    g.add_argument("--evolved", action="store_true",
                   help="treat the card as evolved (needed for image files, which carry no card details)")
    g.add_argument("--full-art", choices=("whole", "window"), default="whole",
                   help="full-art cards: save the whole card (default) or the part above the text")
    g.add_argument("--inset", type=number(float, 0, 10), default=0.5,
                   help="percent to trim inside the art border (default: 0.5)")

    p.add_argument("--delay", type=number(float, 0.5, 600), default=1.5,
                   help="seconds between requests (default: 1.5)")
    p.add_argument("-v", "--verbose", action="store_true")
    p.add_argument("--version", action="version", version=VERSION)
    return p


def file_card(path: str, source: str) -> Card:
    return Card(re.sub(r"[-_]+", " ", Path(path).stem) or "card", source, source)


def expand(source: str, web: Web, opts):
    """Yield the cards behind one source."""
    if not re.match(r"https?://", source, re.I):
        path = Path(source).expanduser()
        if not path.is_file():
            raise CardArtError(f"no such file, and not a web address: {source}")
        yield file_card(path.name, str(path.resolve()))
        return
    path = unquote(urlsplit(source).path)
    if re.search(r"\.(jpe?g|png|webp|gif|avif)$", path, re.I):
        yield file_card(path, source)
        return
    resp = web.get(source)
    if resp.headers.get("Content-Type", "").startswith("image/"):
        yield file_card(path, source)
        return
    links = []
    if not opts.link_pattern.search(source.split("#")[0]):
        links = card_links(resp.text, resp.url, opts.link_pattern)
    if not links:
        card = parse_card_page(resp.text, resp.url)
        if not card:
            raise CardArtError(f"found no card on {source}")
        yield card
        return
    note = f", taking the first {opts.limit} (raise --limit for more)" if len(links) > opts.limit else ""
    print(f"Found {len(links)} cards on the page{note}")
    for link in links[:opts.limit]:
        try:
            page = web.get(link)
            card = parse_card_page(page.text, page.url)
            if not card:
                raise CardArtError(f"found no card on {link}")
        except CardArtError as e:
            yield e
            continue
        yield card


def main(argv=None) -> int:
    parser = build_parser()
    opts = parser.parse_args(argv)
    sources = list(opts.sources)
    if opts.from_file:
        try:
            lines = Path(opts.from_file).read_text("utf-8-sig").splitlines()
        except OSError as e:
            parser.error(f"cannot read {opts.from_file}: {e.strerror}")
        sources += [s.strip() for s in lines if s.strip() and not s.lstrip().startswith("#")]
    if opts.search:
        sources.append(f"https://www.tcgcollector.com/cards/{opts.region}?nameSearch={quote(opts.search)}")
    if not sources:
        parser.error("give a SOURCE, --search or --from-file")

    web = Web(opts.delay)
    lib = Library(opts.output, opts.format.replace("jpeg", "jpg"), opts.long_names)
    saved = skipped = failed = 0

    def fail(message):
        nonlocal failed
        failed += 1
        print(f"  error: {message}", file=sys.stderr)

    for source in sources:
        try:
            for card in expand(source, web, opts):
                if isinstance(card, CardArtError):
                    fail(card)
                    continue
                try:
                    path, have = lib.pick(card, opts.name)
                    if have and not opts.overwrite:
                        skipped += 1
                        print(f"  {path.name}: already saved, skipped (--overwrite to redo)")
                        continue
                    if card.image.lower().startswith("http"):
                        data = web.get(card.image).content
                    else:
                        data = Path(card.image).read_bytes()
                    img = load_image(data)
                    layout, box = choose_box(img, card, opts)
                    art = render(img, box, opts)
                    lib.save(art, path, card, opts.quality)
                    saved += 1
                    label = "full art, whole card kept" if layout == FULL else layout
                    print(f"  {path.name}  {art.width}x{art.height}  [{label}]")
                except (CardArtError, OSError) as e:
                    fail(f"{card.name}: {e}")
        except CardArtError as e:
            fail(e)
    print(f"{saved} saved, {skipped} skipped, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
