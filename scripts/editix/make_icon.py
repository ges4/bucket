#!/usr/bin/env python3
"""Draws the alternative EditiX icon and renders it to PNG and ICO.

EditiX ships no application icon of its own: its window icon
(bin/images/environment3.png) is a white 32x32 stock glyph that vanishes on
light backgrounds and comes from a third-party icon set. This is an original
vector drawing: a sheet of paper with a folded corner, an XML tag "</>" and a
small element tree, in teal. New artwork; no logo or trademark.

Writes, relative to the bucket root:
  icons/editix-alt.svg  the vector icon
  icons/editix-alt.png  its 192x192 render, used for UniGetUI
  icons/editix-alt.ico  16-256 px frames (PNG-compressed), used for the
            Start menu shortcut, which needs an .ico

Needs rsvg-convert (librsvg) on the PATH and Pillow.

Usage:
  python3 scripts/editix/make_icon.py [--size 192]
"""

import argparse
import io
import shutil
import struct
import subprocess
import sys
from pathlib import Path

BUCKET_ROOT = Path(__file__).resolve().parents[2]
SVG_PATH = BUCKET_ROOT / "icons" / "editix-alt.svg"
PNG_PATH = BUCKET_ROOT / "icons" / "editix-alt.png"
ICO_PATH = BUCKET_ROOT / "icons" / "editix-alt.ico"

ICO_SIZES = (16, 24, 32, 48, 64, 128, 256)

SVG = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
  <!-- Sheet with a folded corner -->
  <path d="M112 40 H330 L432 142 V448 A24 24 0 0 1 408 472 H112 A24 24 0 0 1 88 448 V64 A24 24 0 0 1 112 40 Z"
    fill="#f4f8fb" stroke="#0f6c74" stroke-width="16" stroke-linejoin="round"/>
  <path d="M330 40 V118 A24 24 0 0 0 354 142 H432" fill="#cfe6e8" stroke="#0f6c74"
    stroke-width="16" stroke-linejoin="round"/>
  <!-- XML tag -->
  <g fill="none" stroke="#14919b" stroke-width="30" stroke-linecap="round" stroke-linejoin="round">
  <path d="M196 150 L142 200 L196 250"/>
  <path d="M296 150 L350 200 L296 250"/>
  <path d="M270 136 L222 264" stroke="#f08a24"/>
  </g>
  <!-- Element tree -->
  <g fill="none" stroke="#0f6c74" stroke-width="12" stroke-linecap="round">
  <path d="M160 312 V420 M160 356 H214 M160 420 H214"/>
  </g>
  <g fill="#14919b">
  <rect x="132" y="296" width="140" height="32" rx="10"/>
  <rect x="214" y="340" width="150" height="32" rx="10" fill="#f08a24"/>
  <rect x="214" y="404" width="120" height="32" rx="10"/>
  </g>
</svg>
"""


def render(size: int) -> bytes:
  """Renders the SVG to a PNG of the given square size with rsvg-convert."""
  return subprocess.run(
    ["rsvg-convert", "-w", str(size), "-h", str(size), str(SVG_PATH)],
    check=True, capture_output=True,
  ).stdout


def write_ico(frames: list[tuple[int, bytes]]) -> None:
  """Writes PNG frames, smallest first, into one .ico file (Vista+ reads PNG frames)."""
  header = struct.pack("<HHH", 0, 1, len(frames))
  offset = len(header) + 16 * len(frames)
  entries, data = b"", b""
  for size, png in frames:
    side = 0 if size >= 256 else size  # 0 means 256 in an ICONDIRENTRY
    entries += struct.pack("<BBBBHHII", side, side, 0, 0, 1, 32, len(png), offset)
    data += png
    offset += len(png)
  ICO_PATH.write_bytes(header + entries + data)


def main() -> int:
  parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
  parser.add_argument("--size", type=int, default=192, help="PNG side in pixels")
  args = parser.parse_args()

  if shutil.which("rsvg-convert") is None:
    print("rsvg-convert not found on the PATH", file=sys.stderr)
    return 1

  SVG_PATH.write_text(SVG, encoding="utf-8", newline="\n")
  PNG_PATH.write_bytes(render(args.size))
  write_ico([(size, render(size)) for size in ICO_SIZES])
  for path in (SVG_PATH, PNG_PATH, ICO_PATH):
    print(path.relative_to(BUCKET_ROOT))
  return 0


if __name__ == "__main__":
  sys.exit(main())
