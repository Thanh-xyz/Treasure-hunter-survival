"""Combine implementation captures without implying an original-game pixel diff."""
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[4]
SOURCE = Path(__file__).resolve().parent
OUTPUT = ROOT / "docs/reports/visual-diffs/T037_gear_world.png"

canvas = Image.new("RGB", (1456, 1636), (20, 20, 24))
draw = ImageDraw.Draw(canvas)
for x, view, caption in [
    (0, "gear", "GEAR - 3752 source cards / read-only bounds"),
    (736, "world", "WORLD - service rings / verified death descriptors"),
]:
    image = Image.open(SOURCE / f"{view}.png")
    assert image.size == (720, 1600)
    canvas.paste(image, (x, 36))
    draw.text((x + 8, 10), caption, fill=(255, 220, 120))
canvas.save(OUTPUT)
print(f"{OUTPUT.relative_to(ROOT)}: {canvas.size}, {OUTPUT.stat().st_size} bytes")
