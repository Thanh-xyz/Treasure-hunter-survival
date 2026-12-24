"""Reproduce the three-panel UI proof without resizing pixel art."""
from pathlib import Path
from PIL import Image, ImageDraw

root = Path(__file__).resolve().parents[4]
source = Path(__file__).resolve().parent
canvas = Image.new("RGB", (2192, 1636), (20, 20, 24))
draw = ImageDraw.Draw(canvas)
for index, filename in enumerate(("codex_quests", "clan_icons", "events_icons")):
    image = Image.open(source / (filename + ".png")).convert("RGB")
    assert image.size == (720, 1600)
    x = index * 736
    canvas.paste(image, (x, 36))
    draw.text((x + 8, 10), filename + " / 720x1600", fill=(120, 230, 255))
target = root / "docs/reports/visual-diffs/T083_quests_icons_polish.png"
canvas.save(target)
print(f"T083 proof: {target.relative_to(root)} ({canvas.width}x{canvas.height})")
