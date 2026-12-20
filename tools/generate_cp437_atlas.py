#!/usr/bin/env python3
"""Generate an original CP437 8x12 glyph atlas from DejaVu Sans Mono (open font).

The public OSDF repo ships no original Dwarf Fortress tileset. This script
renders a clean-room atlas (16x16 grid, 8x12 cells, white glyphs on
transparency) so the sanitized build is playable standalone, e.g. the web
export. Block/shade/box glyphs are drawn as exact rectangles/lines so they
tile seamlessly. Requires Pillow and DejaVuSansMono.ttf.
"""
import sys
from PIL import Image, ImageDraw, ImageFont

CELL_W, CELL_H, COLS = 8, 12, 16
FONT_PATH = sys.argv[1] if len(sys.argv) > 1 else "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf"
OUT = sys.argv[2] if len(sys.argv) > 2 else "assets/fonts/cp437_8x12.png"

# CP437 byte -> Unicode character (standard mapping).
UNICODE = (
    [0x0000,0x263A,0x263B,0x2665,0x2666,0x2663,0x2660,0x2022,0x25D8,0x25CB,0x25D9,0x2642,0x2640,0x266A,0x266B,0x263C,
     0x25BA,0x25C4,0x2195,0x203C,0x00B6,0x00A7,0x25AC,0x21A8,0x2191,0x2193,0x2192,0x2190,0x221F,0x2194,0x25B2,0x25BC]
    + list(range(0x20, 0x7F)) + [0x2302]
    + [0x00C7,0x00FC,0x00E9,0x00E2,0x00E4,0x00E0,0x00E5,0x00E7,0x00EA,0x00EB,0x00E8,0x00EF,0x00EE,0x00EC,0x00C4,0x00C5,
       0x00C9,0x00E6,0x00C6,0x00F4,0x00F6,0x00F2,0x00FB,0x00F9,0x00FF,0x00D6,0x00DC,0x00A2,0x00A3,0x00A5,0x20A7,0x0192,
       0x00E1,0x00ED,0x00F3,0x00FA,0x00F1,0x00D1,0x00AA,0x00BA,0x00BF,0x2310,0x00AC,0x00BD,0x00BC,0x00A1,0x00AB,0x00BB,
       0x2591,0x2592,0x2593,0x2502,0x2524,0x2561,0x2562,0x2556,0x2555,0x2563,0x2551,0x2557,0x255D,0x255C,0x255B,0x2510,
       0x2514,0x2534,0x252C,0x251C,0x2500,0x253C,0x255E,0x255F,0x255A,0x2554,0x2569,0x2566,0x2560,0x2550,0x256C,0x2567,
       0x2568,0x2564,0x2565,0x2559,0x2558,0x2552,0x2553,0x256B,0x256A,0x2518,0x250C,0x2588,0x2584,0x258C,0x2590,0x2580,
       0x03B1,0x00DF,0x0393,0x03C0,0x03A3,0x03C3,0x00B5,0x03C4,0x03A6,0x0398,0x03A9,0x03B4,0x221E,0x03C6,0x03B5,0x2229,
       0x2261,0x00B1,0x2265,0x2264,0x2320,0x2321,0x00F7,0x2248,0x00B0,0x2219,0x00B7,0x221A,0x207F,0x00B2,0x25A0,0x00A0]
)
assert len(UNICODE) == 256, len(UNICODE)

img = Image.new("RGBA", (COLS * CELL_W, 16 * CELL_H), (255, 255, 255, 0))
draw = ImageDraw.Draw(img)
font = ImageFont.truetype(FONT_PATH, 11)
W = (255, 255, 255, 255)

def cell(byte):
    return (byte % COLS) * CELL_W, (byte // COLS) * CELL_H

def rect(byte, x0, y0, x1, y1):
    cx, cy = cell(byte)
    draw.rectangle([cx + x0, cy + y0, cx + x1, cy + y1], fill=W)

# Exact block/shade glyphs.
rect(219, 0, 0, 7, 11)          # full block
rect(220, 0, 6, 7, 11)          # lower half
rect(223, 0, 0, 7, 5)           # upper half
rect(221, 0, 0, 3, 11)          # left half
rect(222, 4, 0, 7, 11)          # right half
rect(254, 2, 4, 5, 8)           # small square
rect(22, 1, 5, 6, 6)            # rectangle bar
for byte, density in ((176, 1), (177, 2), (178, 3)):  # light/medium/dark shade stipple
    cx, cy = cell(byte)
    for y in range(CELL_H):
        for x in range(CELL_W):
            if (x + y * 2) % 4 < density:
                draw.point((cx + x, cy + y), fill=W)

# Box-drawing glyphs as exact lines (single: centre col 3-4 / row 5-6; double: 2+5 / 4+7).
# arms: (up, down, left, right) each 0=none 1=single 2=double
BOX = {
    179:(1,1,0,0),180:(1,1,1,0),181:(1,1,2,0),182:(2,2,1,0),183:(0,2,1,0),184:(0,1,2,0),
    185:(2,2,2,0),186:(2,2,0,0),187:(0,2,2,0),188:(2,0,2,0),189:(2,0,1,0),190:(1,0,2,0),
    191:(0,1,1,0),192:(1,0,0,1),193:(1,0,1,1),194:(0,1,1,1),195:(1,1,0,1),196:(0,0,1,1),
    197:(1,1,1,1),198:(1,1,0,2),199:(2,2,0,1),200:(2,0,0,2),201:(0,2,0,2),202:(2,0,2,2),
    203:(0,2,2,2),204:(2,2,0,2),205:(0,0,2,2),206:(2,2,2,2),207:(1,0,2,2),208:(2,0,1,1),
    209:(0,1,2,2),210:(0,2,1,1),211:(2,0,0,1),212:(1,0,0,2),213:(0,2,0,1),214:(0,1,0,2),
    215:(2,2,1,1),216:(1,1,2,2),217:(1,0,1,0),218:(0,1,0,1),
}
for byte, (u, d, l, r) in BOX.items():
    if u == 1: rect(byte, 3, 0, 4, 6)
    if u == 2: rect(byte, 2, 0, 2, 5); rect(byte, 5, 0, 5, 5)
    if d == 1: rect(byte, 3, 5, 4, 11)
    if d == 2: rect(byte, 2, 6, 2, 11); rect(byte, 5, 6, 5, 11)
    if l == 1: rect(byte, 0, 5, 4, 6)
    if l == 2: rect(byte, 0, 4, 5, 4); rect(byte, 0, 7, 5, 7)
    if r == 1: rect(byte, 3, 5, 7, 6)
    if r == 2: rect(byte, 2, 4, 7, 4); rect(byte, 2, 7, 7, 7)

MANUAL = set(BOX) | {22, 176, 177, 178, 219, 220, 221, 222, 223, 254}
for byte, cp in enumerate(UNICODE):
    if byte in MANUAL or cp in (0, 0x20, 0xA0):
        continue
    ch = chr(cp)
    # Render oversized then fit into the cell, thresholded crisp.
    tmp = Image.new("L", (24, 24), 0)
    td = ImageDraw.Draw(tmp)
    td.text((12, 12), ch, font=font, fill=255, anchor="mm")
    bbox = tmp.getbbox()
    if bbox is None:
        continue
    glyph = tmp.crop(bbox)
    scale = min(CELL_W / glyph.width, CELL_H / glyph.height, 1.0)
    glyph = glyph.resize((max(1, round(glyph.width * scale)), max(1, round(glyph.height * scale))), Image.LANCZOS)
    glyph = glyph.point(lambda a: 255 if a > 110 else 0)
    cx, cy = cell(byte)
    ox = cx + (CELL_W - glyph.width) // 2
    oy = cy + (CELL_H - glyph.height) // 2
    solid = Image.new("RGBA", glyph.size, W)
    img.paste(solid, (ox, oy), glyph)

img.save(OUT)
print("wrote", OUT, img.size)
