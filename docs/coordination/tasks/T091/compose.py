"""Compose implementation proof and verify reused licensed icon provenance."""
import json
from pathlib import Path
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[4]
TASK = ROOT / "docs/coordination/tasks/T091"
canvas = Image.new("RGB", (2192, 1636), (20, 20, 24))
draw = ImageDraw.Draw(canvas)
for index, name in enumerate(("final_war", "arena", "viking")):
    image = Image.open(TASK / f"{name}.png").convert("RGB")
    assert image.size == (720, 1600)
    x = index * 736
    canvas.paste(image, (x, 36))
    draw.text((x + 8, 10), f"T091 | {name} | licensed section markers", fill=(255, 220, 120))
output = ROOT / "docs/reports/visual-diffs/T091_finalwar_arena_viking.png"
canvas.save(output)

manifest = json.loads((ROOT / "docs/architecture/asset-manifest.json").read_text())
records = {}
def collect(value):
    if isinstance(value, dict):
        if "target_path" in value:
            records[value["target_path"]] = value
        for child in value.values():
            collect(child)
    elif isinstance(value, list):
        for child in value:
            collect(child)
collect(manifest)
verified = []
for path in json.loads((TASK / "icon_paths.json").read_text()):
    assert not path.endswith("icon_question.png")
    row = records[path.removeprefix("res://")]
    assert row["provenance"]["status"] == "verified"
    assert row["provenance"]["commercial_use"] == "yes"
    verified.append({"asset_id": row["asset_id"], "path": path, "provenance": row["provenance"]})
(TASK / "provenance.json").write_text(json.dumps(verified, indent=2) + "\n")
print(f"Proof: {output.relative_to(ROOT)} {canvas.size}; verified licensed icons: {len(verified)}")
