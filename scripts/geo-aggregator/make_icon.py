#!/usr/bin/env python3
"""Render the original Geo-Aggregator bucket icon (requires Pillow)."""
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
PALETTE = ["#000000","#20364d","#316785","#479cba","#b9e8e7","#f2f6ee","#49a88d","#28745e","#ffc76d","#b47b38"]
ROWS = [
  "000000000000000000000000",
  "000000000000000000000000",
  "000000000011110000000000",
  "000000001134431100000000",
  "000000013334433310000000",
  "000000014444444410000000",
  "000000134334433431000000",
  "000000134334433431000000",
  "088000134334433431000880",
  "088000144444444441000880",
  "008800014334433410008800",
  "008800013334433310008800",
  "000880801166661108088000",
  "000888806666666608888000",
  "000086666665566666680000",
  "000666666665566666666000",
  "000007777777111111100000",
  "000000007777111100000000",
  "000003333377113333300000",
  "000333333333333333333000",
  "000002222222111111100000",
  "000000002222111100000000",
  "000000000022110000000000",
  "000000000000000000000000",
]
image = Image.new("RGBA", (192, 192))
draw = ImageDraw.Draw(image)
svg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192" shape-rendering="crispEdges">\n'
svg += '  <title>Geo-Aggregator</title>\n'
for y, row in enumerate(ROWS):
  x = 0
  while x < len(row):
    color = int(row[x])
    end = x + 1
    while end < len(row) and row[end] == row[x]:
      end += 1
    if color:
      fill = PALETTE[color]
      draw.rectangle((x * 8, y * 8, end * 8 - 1, y * 8 + 7), fill=fill)
      svg += f'  <rect x="{x * 8}" y="{y * 8}" width="{(end - x) * 8}" height="8" fill="{fill}"/>\n'
    x = end
svg += '</svg>\n'
folder = ROOT / "icons"
folder.mkdir(exist_ok=True)
(folder / "geo-aggregator-alt.svg").write_text(svg, encoding="utf-8", newline="\n")
image.save(folder / "geo-aggregator-alt.png", optimize=True)
