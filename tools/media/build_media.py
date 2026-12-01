#!/usr/bin/env python3
"""Baut die Spieltexturen von Mentor aus den freigegebenen PNG-Vorlagen.

Quelle:  tools/media/src/symbole/*.png  (128 x 128, aus dem Symbolsatz)
         tools/media/src/rahmen/*.png   (256 x 256, Symbol im Bereich 64..192)
Ziel:    addon/MentorForever/Media/...  (TGA, 32 Bit mit Alphakanal, Zweierpotenzen)
         addon/MentorForever/Media/Ready.lua

Aufruf (Mac und Windows gleich, Python 3 mit Pillow):
    pip install pillow
    python3 tools/media/build_media.py
"""
from __future__ import annotations

import math
import sys
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "tools" / "media" / "src"
OUT = ROOT / "addon" / "MentorForever" / "Media"

# Symbol-Slug im Symbolsatz -> Slug im Addon. Nur das Addon-Symbol heißt anders,
# weil die TOC schon auf Media/Icons/mentor.tga zeigt.
ICON_RENAME = {"addon-symbol": "mentor"}

ICON_SIZE = 64
SMALL_SIZE = 32
FRAME_SIZE = 128  # Rahmen-Leinwand = 2 x Symbol, Symbol liegt im Bereich 32..96
FLIP_CELL = 128

# Animierte Rahmen. Werte aus der CSS-Animation der Symbol-Übersicht übernommen.
#   pulse:   Deckkraft .55 -> 1, Helligkeit .9 -> 1.25, goldener Schein bis .7
#   shimmer: Deckkraft .8 -> 1, Helligkeit 1 -> 1.15
# Laufzeit ist so gewählt, dass die Schleife nahtlos ist.
FLIPBOOKS = {
    # nächster Schritt: 2 Pulse + 1 Funkenumlauf in 2,8 s (Übersicht: Puls 1,6 s, Umlauf 2,8 s;
    # der Puls wurde auf 1,4 s gesetzt, damit beides in einer Schleife aufgeht)
    "naechster-schritt": dict(kind="pulse", pulses=2, sparks=True, cols=8, rows=8, seconds=2.8),
    "empfohlen": dict(kind="shimmer", pulses=1, sparks=False, cols=8, rows=4, seconds=3.2),
    "nachholen": dict(kind="pulse", pulses=1, sparks=False, cols=8, rows=4, seconds=2.6),
}

GLOW_GOLD = (255, 216, 74)


# ---------------------------------------------------------------- Hilfen

def save_tga(img: Image.Image, path: Path) -> None:
    """32-Bit-TGA, unkomprimiert, Ursprung unten links (Standard, vom Spiel sicher gelesen)."""
    img = img.convert("RGBA")
    w, h = img.size
    assert w & (w - 1) == 0 and h & (h - 1) == 0, f"{path.name}: {w}x{h} ist keine Zweierpotenz"
    path.parent.mkdir(parents=True, exist_ok=True)
    img.save(path, format="TGA", compression=None, orientation=-1)


def resize(img: Image.Image, size: int) -> Image.Image:
    # Pillow rechnet bei RGBA mit vormultipliziertem Alpha, dadurch keine dunklen Säume.
    return img.resize((size, size), Image.LANCZOS)


def brightness(img: Image.Image, factor: float) -> Image.Image:
    r, g, b, a = img.split()
    lut = [min(255, round(i * factor)) for i in range(256)]
    return Image.merge("RGBA", (r.point(lut), g.point(lut), b.point(lut), a))


def with_opacity(img: Image.Image, factor: float) -> Image.Image:
    r, g, b, a = img.split()
    return Image.merge("RGBA", (r, g, b, a.point(lambda v: round(v * factor))))


def drop_glow(img: Image.Image, color, alpha: float, radius: float) -> Image.Image:
    """Wie CSS drop-shadow(0 0 r color): weicher Schein aus der Form, darunter gelegt."""
    if alpha <= 0:
        return img
    a = img.getchannel("A").filter(ImageFilter.GaussianBlur(radius / 2))
    a = a.point(lambda v: round(v * alpha))
    glow = Image.new("RGBA", img.size, color + (0,))
    glow.putalpha(a)
    out = glow.copy()
    out.alpha_composite(img)
    return out


def spark(size: int) -> Image.Image:
    """Funke wie in der Übersicht: radial-gradient(#fff 18%, #ffe27a 34%, rgba(255,200,60,.5) 52%, transparent 72%)."""
    ss = 4
    n = size * ss
    img = Image.new("RGBA", (n, n))
    px = img.load()
    c = (n - 1) / 2
    rmax = math.hypot(c, c)  # CSS-Standard: farthest-corner
    stops = [
        (0.00, (255, 255, 255, 255)),
        (0.18, (255, 255, 255, 255)),
        (0.34, (255, 226, 122, 255)),
        (0.52, (255, 200, 60, 128)),
        (0.72, (255, 200, 60, 0)),
        (1.00, (255, 200, 60, 0)),
    ]
    for y in range(n):
        for x in range(n):
            t = math.hypot(x - c, y - c) / rmax
            for (t0, c0), (t1, c1) in zip(stops, stops[1:]):
                if t <= t1:
                    k = 0 if t1 == t0 else (t - t0) / (t1 - t0)
                    px[x, y] = tuple(round(c0[i] + (c1[i] - c0[i]) * k) for i in range(4))
                    break
    img = img.resize((size, size), Image.LANCZOS)
    return drop_glow(img, GLOW_GOLD, 1.0, size * 0.25)


def rect_path_point(t: float, lo: float, hi: float, r: float):
    """Punkt auf einem Rechteck mit runden Ecken (lo..hi), im Uhrzeigersinn ab oben links."""
    side = hi - lo - 2 * r
    arc = math.pi * r / 2
    segs = []
    # oben, Ecke oben rechts, rechts, Ecke unten rechts, unten, Ecke unten links, links, Ecke oben links
    segs.append(("line", (lo + r, lo), (hi - r, lo)))
    segs.append(("arc", (hi - r, lo + r), -90))
    segs.append(("line", (hi, lo + r), (hi, hi - r)))
    segs.append(("arc", (hi - r, hi - r), 0))
    segs.append(("line", (hi - r, hi), (lo + r, hi)))
    segs.append(("arc", (lo + r, hi - r), 90))
    segs.append(("line", (lo, hi - r), (lo, lo + r)))
    segs.append(("arc", (lo + r, lo + r), 180))
    total = 4 * side + 4 * arc
    d = (t % 1.0) * total
    for seg in segs:
        length = side if seg[0] == "line" else arc
        if d <= length or seg is segs[-1]:
            k = d / length if length else 0
            if seg[0] == "line":
                (x0, y0), (x1, y1) = seg[1], seg[2]
                return x0 + (x1 - x0) * k, y0 + (y1 - y0) * k
            (cx, cy), start = seg[1], seg[2]
            ang = math.radians(start + 90 * k)
            return cx + r * math.cos(ang), cy + r * math.sin(ang)
        d -= length
    raise AssertionError


# ---------------------------------------------------------------- Bau

def build_icons(ready: dict) -> None:
    for src in sorted((SRC / "symbole").glob("*.png")):
        slug = ICON_RENAME.get(src.stem, src.stem)
        img = Image.open(src).convert("RGBA")
        save_tga(resize(img, ICON_SIZE), OUT / "Icons" / f"{slug}.tga")
        save_tga(resize(img, SMALL_SIZE), OUT / "Icons" / "Small" / f"{slug}.tga")
        ready["icon"].append(slug)


def frame_slug(src: Path) -> str:
    return src.stem.removeprefix("rahmen-")


def build_frames(ready: dict) -> None:
    for src in sorted((SRC / "rahmen").glob("*.png")):
        slug = frame_slug(src)
        img = Image.open(src).convert("RGBA")
        save_tga(resize(img, FRAME_SIZE), OUT / "Frames" / f"{slug}.tga")
        ready["frame"].append(slug)


def flipbook_frame(base: Image.Image, spec: dict, p: float, spark_img: Image.Image) -> Image.Image:
    w = (1 - math.cos(2 * math.pi * p * spec["pulses"])) / 2  # 0..1..0, weich wie ease-in-out
    if spec["kind"] == "pulse":
        img = brightness(base, 0.9 + 0.35 * w)
        img = with_opacity(img, 0.55 + 0.45 * w)
        img = drop_glow(img, GLOW_GOLD, 0.7 * w, FLIP_CELL * 4 / 112)
    else:  # shimmer
        img = brightness(base, 1.0 + 0.15 * w)
        img = with_opacity(img, 0.8 + 0.2 * w)
    if spec["sparks"]:
        s = FLIP_CELL
        # Pfad: inset(-6% round 3px) um das Symbol (Symbol 0.25..0.75 der Leinwand)
        lo, hi = s * (0.25 - 0.03), s * (0.75 + 0.03)
        for delay, scale, op in ((0.0, 1.0, 1.0), (0.5, 0.75, 0.75)):
            x, y = rect_path_point(p + delay, lo, hi, s * 0.025)
            sp = spark_img
            if scale != 1.0:
                n = max(1, round(sp.width * scale))
                sp = sp.resize((n, n), Image.LANCZOS)
            sp = with_opacity(sp, op)
            layer = Image.new("RGBA", img.size)
            layer.alpha_composite(sp, (round(x - sp.width / 2), round(y - sp.height / 2)))
            img = Image.alpha_composite(img, layer)
    return img


def build_flipbooks(ready: dict) -> list[dict]:
    meta = []
    # Funke 0.2 x Symbolgröße, plus Rand für den Schein
    spark_img = spark(round(FLIP_CELL * 0.1 * 1.6))
    for slug, spec in FLIPBOOKS.items():
        base = resize(Image.open(SRC / "rahmen" / f"rahmen-{slug}.png").convert("RGBA"), FLIP_CELL)
        cols, rows = spec["cols"], spec["rows"]
        n = cols * rows
        sheet = Image.new("RGBA", (cols * FLIP_CELL, rows * FLIP_CELL))
        for i in range(n):
            fr = flipbook_frame(base, spec, i / n, spark_img)
            sheet.paste(fr, ((i % cols) * FLIP_CELL, (i // cols) * FLIP_CELL))
        save_tga(sheet, OUT / "Flipbooks" / f"{slug}.tga")
        ready["flipbook"].append(slug)
        meta.append(dict(slug=slug, cols=cols, rows=rows, frames=n, seconds=spec["seconds"],
                         size=f"{sheet.width}x{sheet.height}"))
    return meta


def build_glow(ready: dict) -> None:
    """Weißer Schein und Funke einzeln, zum Einfärben und Animieren im Code (SetVertexColor, BlendMode ADD)."""
    s = FRAME_SIZE
    mask = Image.new("L", (s, s), 0)
    d = ImageDraw.Draw(mask)
    d.rounded_rectangle([s * 0.23, s * 0.23, s * 0.77 - 1, s * 0.77 - 1], radius=s * 0.04, fill=255)
    halo = mask.filter(ImageFilter.GaussianBlur(s * 0.045))
    hole = Image.new("L", (s, s), 0)
    ImageDraw.Draw(hole).rectangle([s * 0.27, s * 0.27, s * 0.73 - 1, s * 0.73 - 1], fill=255)
    hole = hole.filter(ImageFilter.GaussianBlur(s * 0.01))
    alpha = ImageChops.subtract(halo, hole)
    glow = Image.new("RGBA", (s, s), (255, 255, 255, 0))
    glow.putalpha(alpha)
    save_tga(glow, OUT / "Glow" / "schein.tga")
    sp = Image.new("RGBA", (32, 32))
    src = spark(26)
    sp.alpha_composite(src, ((32 - src.width) // 2, (32 - src.height) // 2))
    save_tga(sp, OUT / "Glow" / "funke.tga")
    ready["glow"] += ["schein", "funke"]


def write_ready(ready: dict, flip_meta: list[dict]) -> None:
    def block(name: str) -> str:
        rows = "".join(f'    ["{s}"] = true,\n' for s in sorted(ready[name]))
        return f"  {name} = {{\n{rows}  }},\n"

    flip = "".join(
        f'    ["{m["slug"]}"] = {{ rows = {m["rows"]}, columns = {m["cols"]}, frames = {m["frames"]}, '
        f'width = {FLIP_CELL}, height = {FLIP_CELL}, duration = {m["seconds"]} }},\n'
        for m in flip_meta
    )
    lua = (
        "-- Erzeugt von tools/media/build_media.py, nicht von Hand ändern.\n"
        "-- Listet die fertigen eigenen Grafiken. Fehlt ein Slug, nimmt der Kern ein Spielsymbol als Ersatz.\n"
        "local _, ns = ...\n\n"
        "ns.MediaReady = {\n"
        + block("icon")
        + "  -- Kleine Fassung 32 x 32 unter Media/Icons/Small/<slug>.tga, für Anzeigen bis etwa 24 px\n"
        + block("iconSmall")
        + block("frame")
        + block("glow")
        + "  -- Flipbooks unter Media/Flipbooks/<slug>.tga: Animation vom Typ FlipBook,\n"
        + "  -- Zellen 128 x 128 (Leinwand wie Media/Frames), Schleife nahtlos\n"
        + "  flipbook = {\n" + flip + "  },\n"
        + "}\n"
    )
    (OUT / "Ready.lua").write_text(lua, encoding="utf-8", newline="\n")


def main() -> int:
    ready = {"icon": [], "iconSmall": [], "frame": [], "glow": [], "flipbook": []}
    build_icons(ready)
    ready["iconSmall"] = list(ready["icon"])
    build_frames(ready)
    flip_meta = build_flipbooks(ready)
    build_glow(ready)
    write_ready(ready, flip_meta)
    print(f"{len(ready['icon'])} Symbole, {len(ready['frame'])} Rahmen, "
          f"{len(flip_meta)} Flipbooks, {len(ready['glow'])} Leucht-Texturen -> {OUT}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
