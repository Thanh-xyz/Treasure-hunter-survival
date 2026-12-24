"""Run after the render/unified gate, retaining negative-fixture warnings honestly."""
from pathlib import Path

TASK = Path(__file__).resolve().parent
GATE = Path("/tmp/opencode/T091/gate")
logs = [TASK / "render.log", TASK / "gate.log", *sorted(GATE.glob("*.log"))]
script_errors = 0
parse_errors = 0
warnings = []
for path in logs:
    text = path.read_text(errors="replace")
    script_errors += text.count("SCRIPT ERROR:")
    parse_errors += text.count("Parse Error:")
    for number, line in enumerate(text.splitlines(), 1):
        if "WARNING:" in line or "ERROR:" in line:
            warnings.append(f"{path}:{number}: {line}")
summary = (
    f"Final logs scanned: {len(logs)}\n"
    f"SCRIPT ERROR: count = {script_errors}\n"
    f"Parse Error: count = {parse_errors}\n"
    f"Warning/error diagnostic lines (including expected negative fixtures): {len(warnings)}\n"
)
(TASK / "diagnostics.log").write_text(summary)
(TASK / "gate_warnings.log").write_text("\n".join(warnings) + "\n")
print(summary, end="")
assert "52 passed, 0 failed" in (TASK / "gate.log").read_text()
assert script_errors == parse_errors == 0
