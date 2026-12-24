#!/usr/bin/env bash
# Run all headless Godot 4.6 test suites with isolated user:// storage.
set -uo pipefail

KEEP_LOGS=""
while [ "$#" -gt 0 ]; do
    case "$1" in
        --keep-logs)
            if [ "$#" -lt 2 ] || [ -z "$2" ] || [[ "$2" == --* ]]; then
                echo "Usage: $0 [--keep-logs <dir>]" >&2
                exit 2
            fi
            KEEP_LOGS="$2"
            shift 2
            ;;
        *)
            echo "Usage: $0 [--keep-logs <dir>]" >&2
            exit 2
            ;;
    esac
done
# Resolve relative log paths against the caller's directory, before changing cwd.
if [ -n "$KEEP_LOGS" ]; then
    mkdir -p -- "$KEEP_LOGS" || exit 1
    KEEP_LOGS="$(cd -- "$KEEP_LOGS" && pwd)" || exit 1
fi

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"

if command -v godot &>/dev/null; then
    GODOT_BIN="godot"
elif [ -x "$DIR/tools/bin/godot" ]; then
    GODOT_BIN="$DIR/tools/bin/godot"
else
    echo "ERROR: Godot 4.6 binary not found." >&2
    exit 1
fi

TMP_HOME="$(mktemp -d /tmp/emberfield-tests-XXXXXX)" || exit 1
trap 'rm -rf "$TMP_HOME"' EXIT
mkdir -p "$TMP_HOME/data" "$TMP_HOME/cfg" || exit 1
LOG_DIR="${KEEP_LOGS:-$TMP_HOME}"
if [ -n "$KEEP_LOGS" ]; then
    echo "Full logs retained in: $LOG_DIR"
fi

# Godot may exit successfully even when script compilation/runtime errors occur.
# Match GDScript diagnostics precisely, not expected 'Parse JSON failed' fixtures.
has_script_errors() {
    grep -qE 'SCRIPT ERROR:|Parse Error:' "$1"
}

if [ ! -f "$DIR/.godot/global_script_class_cache.cfg" ]; then
    echo "Bootstrapping Godot global script class cache..."
    XDG_DATA_HOME="$TMP_HOME/data" XDG_CONFIG_HOME="$TMP_HOME/cfg" \
        "$GODOT_BIN" --headless --path "$DIR" --import --quit >"$LOG_DIR/bootstrap.log" 2>&1
    RC=$?
    if [ "$RC" -ne 0 ] || has_script_errors "$LOG_DIR/bootstrap.log" || \
        [ ! -f "$DIR/.godot/global_script_class_cache.cfg" ]; then
        echo "[FAIL] Godot bootstrap (exit=$RC; class cache required)"
        tail -n 20 "$LOG_DIR/bootstrap.log" | sed 's/^/       /'
        exit 1
    fi
fi

SUITES=(
    "ThsSpriteCatalogTests"
    "ThsLogicTests"
    "ThsVikingTests"
    "ThsVikingShopBridgeTests"
    "ThsClanTests"
    "ThsFinalWarTests"
    "ThsFinalWarPresentationBridgeTests"
    "ThsEventsVipTests"
    "ThsEventsVipPresentationBridgeTests"
    "ThsArenaTests"
    "ThsCollectionsArtifactsTests"
    "ThsCollectionsArtifactsBridgeTests"
    "ThsMetaIntegrationTests"
    "ThsLanMetaAuthorityTests"
    "ThsMetaRuntimeControllerTests"
    "ThsGameStateMetaBridgeTests"
    "ThsLanTwoPeerSimulationTests"
    "ThsGuardDigActionTests"
    "ThsLanSyncEnvelopeTests"
    "ThsLanHostSessionBridgeTests"
    "ThsLanSessionBridgeTests"
    "ThsSaveCompatibilityTests"
    "ThsCombatDropTests"
    "ThsEncounterDropBridgeTests"
    "ThsCompanionsTests"
    "ThsEconomyBoxesTests"
    "ThsEconomyShopBridgeTests"
    "ThsGearProgressionTests"
    "ThsGearTransactionTests"
    "ThsCraftingUpgradeTests"
    "ThsWorldProgressionTests"
    "ThsOverworldZoneBridgeTests"
    "ThsWorldScheduleTests"
    "ThsCharacterAppearanceTests"
    "ThsPlayerAppearanceBridgeTests"
    "ThsPlayerStatsBridgeTests"
    "ThsAudioEventBridgeTests"
    "ThsStatusCombatRulesTests"
    "ThsLeaderboardsProgressionTests"
    "CharacterPaperdollTest"
    "SaveFixtureTests"
    "ProvenanceTests"
    "OverworldTests"
    "CombatTests"
    "CompanionTests"
    "BossTests"
    "EquipmentSystemTests"
    "WorldDataTests"
    "SurvivalTests"
    "InventoryTransactionTests"
    "LegacySystemTests"
    "AppearanceTests"
    "ArtCatalogTests"
    "AudioServiceTests"
)

PASSED=0
FAILED=0
FAILED_NAMES=()

echo "=== Emberfield Headless Test Suite ($($GODOT_BIN --version)) ==="
if [ -f "$DIR/tools/validate_ths_data.py" ]; then
    if python3 "$DIR/tools/validate_ths_data.py" >"$LOG_DIR/validate_ths_data.log" 2>&1; then
        echo "[PASS] validate_ths_data.py"
        PASSED=$((PASSED + 1))
    else
        echo "[FAIL] validate_ths_data.py"
        tail -n 15 "$LOG_DIR/validate_ths_data.log" | sed 's/^/       /'
        FAILED=$((FAILED + 1))
        FAILED_NAMES+=("validate_ths_data.py")
    fi
fi

for suite in "${SUITES[@]}"; do
    OUT_FILE="$LOG_DIR/${suite}.log"
    XDG_DATA_HOME="$TMP_HOME/data" XDG_CONFIG_HOME="$TMP_HOME/cfg" \
        "$GODOT_BIN" --headless --path "$DIR" "res://tests/${suite}.tscn" >"$OUT_FILE" 2>&1
    RC=$?
    if [ "$RC" -eq 0 ] && ! grep -qE '(^|\s)FAIL:' "$OUT_FILE" && \
        ! grep -q 'tests failed' "$OUT_FILE" && ! has_script_errors "$OUT_FILE"; then
        echo "[PASS] $suite"
        PASSED=$((PASSED + 1))
    else
        echo "[FAIL] $suite (exit=$RC)"
        grep -E '(FAIL|ERROR|failed|Parse Error:)' "$OUT_FILE" | tail -n 10 | sed 's/^/       /'
        FAILED=$((FAILED + 1))
        FAILED_NAMES+=("$suite")
    fi
done

echo "=== Summary: $PASSED passed, $FAILED failed ==="
if [ "$FAILED" -gt 0 ]; then
    echo "Failed suites: ${FAILED_NAMES[*]}"
    exit 1
fi
exit 0
