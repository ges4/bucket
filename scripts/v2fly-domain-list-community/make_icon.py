#!/usr/bin/env python3
"""Render the original bucket icon (requires Pillow)."""
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
RECTS = [[20,24,152,144,"#20364d"],[28,32,136,128,"#8c58af"],[36,40,120,112,"#dcecf2"],[36,112,120,40,"#8c58af"],[44,120,104,8,"#20364d"],[44,136,104,8,"#20364d"],[48,48,96,56,"#20364d"],[56,56,80,40,"#9acbdd"],[88,56,8,40,"#20364d"],[56,72,80,8,"#20364d"],[64,56,16,16,"#8c58af"],[104,80,24,16,"#8c58af"],[104,48,40,56,"#f8f8f2"],[112,56,24,8,"#20364d"],[112,72,24,8,"#20364d"],[112,88,16,8,"#20364d"]]
image = Image.new("RGBA", (192, 192))
draw = ImageDraw.Draw(image)
for x, y, w, h, color in RECTS:
  draw.rectangle((x, y, x + w - 1, y + h - 1), fill=color)
svg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192">\n'
svg += '  <title>v2fly-domain-list-community</title>\n'
for x, y, w, h, color in RECTS:
  svg += f'  <rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{color}"/>\n'
svg += '</svg>\n'
folder = ROOT / "icons"
folder.mkdir(exist_ok=True)
(folder / "v2fly-domain-list-community-alt.svg").write_text(svg, encoding="utf-8", newline="\n")
image.save(folder / "v2fly-domain-list-community-alt.png", optimize=True)
