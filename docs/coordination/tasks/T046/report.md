# T046 — Sprite catalog service

Implemented a pure static presentation service with a verified resource-path index, THS rarity colors, labels, stat range formatting, real-card presentation, fallback handling, and defensive copies. The static disk index contains 20,295 PNG paths; targeted headless suite reports 15,239 assertions and zero failures. The initial test run exposed numeric-format output mismatches; formatting was corrected and the targeted suite rerun successfully.

## Validation

- `godot --headless --path . res://tests/ThsSpriteCatalogTests.tscn` with isolated `XDG_DATA_HOME`/`XDG_CONFIG_HOME`: exit 0; 15,239 assertions, 0 failures; 20,295 paths verified.
- `git diff --check`: pass.
- Full `./tools/run_all_tests.sh --keep-logs /tmp/opencode/T046-tests`: not yet run.
- Commit: not yet created.

## Notes / limitations

The config evidence supports rarity colors (existing title database palette) but not rarity background colors; the dark backgrounds are presentation-derived. Stat percent scaling is not inferred from source float magnitudes; caller can set `is_percent`. The icon resolver uses exact unique PNG basenames and returns the fallback when a source asset cannot be established.
