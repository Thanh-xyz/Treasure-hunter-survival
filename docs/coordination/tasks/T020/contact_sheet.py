"""Combine unscaled 720x1600 software-OpenGL proofs; not an original-game diff."""
from pathlib import Path
from PIL import Image

folder = Path(__file__).resolve().parents[3] / "reports" / "visual-diffs"
views = ["arena", "clan", "final_war", "viking", "events", "collections"]
sheet = Image.new("RGB", (2160, 3200))
for index, view in enumerate(views):
    with Image.open(folder / f"T020_{view}.png") as image:
        assert image.size == (720, 1600)
        sheet.paste(image, ((index % 3) * 720, (index // 3) * 1600))
sheet.save(folder / "T020_meta_panels.png")
