"""Combine two implementation renders; this is NOT an original-game parity diff."""
from pathlib import Path
from PIL import Image, ImageDraw

root = Path(__file__).resolve().parents[4]
folder = Path(__file__).resolve().parent
canvas = Image.new("RGB", (1456, 1636), "#141418")
draw = ImageDraw.Draw(canvas)
for x, view in [(0, "crafting"), (736, "appearance")]:
    image = Image.open(folder / f"{view}.png").convert("RGB")
    assert image.size == (720, 1600)
    canvas.paste(image, (x, 36))
    draw.text((x + 10, 10), f"T041 | {view.upper()} | Godot 4.6 / Xvfb / 720x1600", fill="#ffdc78")
output = root / "docs/reports/visual-diffs/T041_crafting_appearance.png"
output.parent.mkdir(parents=True, exist_ok=True)
canvas.save(output)
print(f"Combined implementation proof: {output} ({canvas.width}x{canvas.height})")
