#!/usr/bin/env python3
# Original artwork, distributed under the bucket license.
from pathlib import Path
from io import BytesIO

import cairosvg
from PIL import Image

root = Path(__file__).resolve().parents[2]
svg = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"192\" height=\"192\" viewBox=\"0 0 192 192\">\n  <path d=\"M22 79 96 48 170 79 96 112Z\" fill=\"#8ac8ff\" stroke=\"#273345\" stroke-width=\"6\" stroke-linejoin=\"round\"/>\n  <path d=\"M22 79 96 112 96 176 22 143Z\" fill=\"#2563a6\" stroke=\"#273345\" stroke-width=\"6\" stroke-linejoin=\"round\"/>\n  <path d=\"M170 79 96 112 96 176 170 143Z\" fill=\"#8ac8ff\" stroke=\"#273345\" stroke-width=\"6\" stroke-linejoin=\"round\"/>\n  <path d=\"M84 12H108V51H127L96 87 65 51H84Z\" fill=\"#eff5fb\" stroke=\"#273345\" stroke-width=\"6\" stroke-linejoin=\"round\"/>\n</svg>\n"
path = root / 'icons/innoextract-crazy-max-alt.svg'
path.write_text(svg, encoding='utf-8', newline='\n')
image = Image.open(BytesIO(cairosvg.svg2png(bytestring=svg.encode()))).convert('RGBA')
image = image.quantize(colors=8, method=Image.Quantize.FASTOCTREE, dither=Image.Dither.NONE)
image.save(path.with_suffix('.png'), optimize=True)
