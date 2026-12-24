---
name: ths-system-port
description: Workflow for Worker 8 (ths_core_logic) and Worker 9 (ths_meta_qa) to port authorized Treasure Hunter Survival JSON/Wiki rules into pure Godot 4.6 runtime systems with headless tests.
---

# THS System Port Workflow

1. **Source Verification**: Read the exact `data/ths_*.json`, `assets/assets-ths/code-analysis/configs/*.json`, and `docs/wiki_cache/*.md` listed in `brief.md`. Never fabricate stats, drop rates, or rewards; preserve `unpublished_on_wiki` / `config_only` flags honestly.
2. **Pure Rules Layer**: Implement gameplay rules in pure GDScript classes/services under `sense/` (shared by offline play and LAN host) — never bury formulas inside UI nodes.
3. **Save & Network Safety**: Preserve `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8`. If a feature requires new persisted fields, make them strictly additive with safe defaults or stop and return `BLOCKED` requesting migration approval.
4. **Tests**: Add or extend deterministic headless test cases in `tests/` covering happy paths, edge cases, and exact THS config values.
5. **Validate**: Run `./tools/run_all_tests.sh` (must exit 0, 0 failures) and return the single contract JSON object with `handoff_contracts` listing any new signals/APIs for `ths_adb_art`.
