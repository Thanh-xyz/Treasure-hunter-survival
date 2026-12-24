"""Rebuild the T057 full-resolution, three-screen visual proof."""
from pathlib import Path
from PIL import Image, ImageDraw

root = Path(__file__).resolve().parents[4]
source = root / "docs/coordination/tasks/T057"
names = ["hud", "companions", "crafting"]
canvas = Image.new("RGB", (720 * 3 + 16 * 2, 1636), (20, 20, 24))
draw = ImageDraw.Draw(canvas)
for index, name in enumerate(names):
    image = Image.open(source / f"{name}.png").convert("RGB")
    assert image.size == (720, 1600)
    x = index * 736
    canvas.paste(image, (x, 36))
    draw.text((x + 12, 10), f"T057 - {name.upper()}", fill=(255, 220, 120))
output = root / "docs/reports/visual-diffs/T057_live_timers_companions.png"
canvas.save(output)
print(f"STITCHED={output} ({canvas.width}x{canvas.height})")
