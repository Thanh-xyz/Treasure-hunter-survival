#!/usr/bin/env bash
# Launch Emberfield / Cinderwild on PC desktop
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

if command -v godot &>/dev/null; then
    GODOT_BIN="godot"
elif [ -x "$DIR/tools/bin/godot" ]; then
    GODOT_BIN="$DIR/tools/bin/godot"
else
    echo "Godot binary not found!"
    exit 1
fi

echo "=================================================="
echo " Starting Emberfield (Cinderwild) on PC"
echo " Using engine: $GODOT_BIN"
echo "=================================================="
"$GODOT_BIN" --path "$DIR" "$@"
