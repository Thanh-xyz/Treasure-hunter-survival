#!/usr/bin/env bash
# Helper for Worker 7 (ths_adb_art) to inspect live Treasure Hunter UI on Android via ADB
# and generate side-by-side visual comparisons against Godot renders.
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CAPTURE_DIR="${CAPTURE_DIR:-$PROJECT_ROOT/docs/original-captures/live}"
DIFF_DIR="${DIFF_DIR:-$PROJECT_ROOT/docs/reports/visual-diffs}"
PACKAGE_ID="com.megacombat.treasurehunter"

adb_cmd() {
    if [ -n "${ANDROID_SERIAL:-}" ]; then
        adb -s "$ANDROID_SERIAL" "$@"
    else
        adb "$@"
    fi
}

cmd_status() {
    if ! command -v adb &>/dev/null; then
        echo "ADB_STATUS=missing"
        return 1
    fi
    local devs
    devs=$(adb devices -l | awk 'NR>1 && $2=="device" {print}')
    if [ -z "$devs" ]; then
        echo "ADB_STATUS=offline"
        return 1
    fi
    echo "ADB_STATUS=online"
    echo "$devs"
    echo -n "SCREEN_SIZE="
    adb_cmd shell wm size | tr -d '\r' | awk '{print $NF}'
    echo -n "TOP_ACTIVITY="
    adb_cmd shell dumpsys window 2>/dev/null | grep -E 'mCurrentFocus|mFocusedApp' | head -n 1 | tr -d '\r' || true
}

cmd_capture() {
    local name="${1:-screen}"
    mkdir -p "$CAPTURE_DIR"
    local ts
    ts="$(date +%Y%m%d-%H%M%S)"
    local out="$CAPTURE_DIR/${name}_${ts}.png"
    adb_cmd exec-out screencap -p > "$out"
    if [ ! -s "$out" ]; then
        rm -f "$out"
        echo "ERROR: empty screencap" >&2
        return 1
    fi
    echo "CAPTURED=$out"
}

cmd_compare() {
    local orig="$1"
    local render="$2"
    local out="${3:-$DIFF_DIR/diff_$(date +%Y%m%d-%H%M%S).png}"
    mkdir -p "$(dirname "$out")"
    python3 - "$orig" "$render" "$out" <<'EOF'
import sys
from pathlib import Path
try:
    from PIL import Image, ImageDraw
except ImportError:
    print("ERROR: Pillow (PIL) not installed", file=sys.stderr)
    sys.exit(2)

a = Image.open(sys.argv[1]).convert("RGBA")
b = Image.open(sys.argv[2]).convert("RGBA")
target_h = max(a.height, b.height)
if a.height != target_h:
    a = a.resize((int(a.width * target_h / a.height), target_h), Image.NEAREST)
if b.height != target_h:
    b = b.resize((int(b.width * target_h / b.height), target_h), Image.NEAREST)

canvas = Image.new("RGBA", (a.width + b.width + 16, target_h + 36), (20, 20, 24, 255))
canvas.paste(a, (0, 36))
canvas.paste(b, (a.width + 16, 36))
draw = ImageDraw.Draw(canvas)
draw.text((8, 10), f"ORIGINAL ({Path(sys.argv[1]).name})", fill=(255, 220, 120, 255))
draw.text((a.width + 24, 10), f"EMBERFIELD ({Path(sys.argv[2]).name})", fill=(120, 230, 255, 255))
canvas.save(sys.argv[3])
print(f"COMPARED={sys.argv[3]} ({canvas.width}x{canvas.height})")
EOF
}

case "${1:-}" in
    status)  cmd_status ;;
    capture) cmd_capture "${2:-screen}" ;;
    tap)     adb_cmd shell input tap "$2" "$3" ;;
    swipe)   adb_cmd shell input swipe "$2" "$3" "$4" "$5" "${6:-300}" ;;
    back)    adb_cmd shell input keyevent 4 ;;
    wake)    adb_cmd shell input keyevent 224 && echo "WAKE=ok" ;;
    stayon)  adb_cmd shell svc power stayon usb && adb_cmd shell input keyevent 224 && echo "STAYON=usb" ;;
    launch)  adb_cmd shell monkey -p "$PACKAGE_ID" -c android.intent.category.LAUNCHER 1 >/dev/null && echo "LAUNCHED=$PACKAGE_ID" ;;
    compare) cmd_compare "$2" "$3" "${4:-}" ;;
    *)
        echo "Usage: tools/adb_inspect.sh {status|capture <name>|tap <x> <y>|swipe <x1> <y1> <x2> <y2> [ms]|back|wake|stayon|launch|compare <orig> <render> [out]}" >&2
        exit 2
        ;;
esac
