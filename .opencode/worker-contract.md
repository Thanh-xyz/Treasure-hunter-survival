# Emberfield — OpenCode Worker Contract (Treasure Hunter Survival Recreation)

This contract applies to all OpenCode workers (`ths_adb_art`, `ths_core_logic`, `ths_meta_qa`, `ths_reviewer`).

## 1. Mandatory Read Order

1. `AGENTS.md` and `docs/architecture/MULTI_WORKER_COORDINATION.md`.
2. Your agent role file in `.opencode/agents/<role>.md` and any referenced skill in `.agents/skills/`.
3. The Task Contract (`brief.md`) provided by the coordinator — this is your ONLY authorized scope.

## 2. File Size & Context Rule

- OpenCode silently truncates attachments larger than ~600 KiB.
- Never rely on `--file` for files > 100 KB; always read files directly from disk using tools (`read`, `grep`, `sha256sum`, `wc`).
- If a SHA-256 hash listed in `brief.md` does not match the file on disk, stop immediately and return `verdict: "BLOCKED"`.

## 3. Write & Safety Boundaries

- **Implement mode**: write ONLY inside `Allowed write paths` declared in `brief.md`. Every changed file is automatically checked by `tools/worker_brief.py --check-scope`.
- **Review mode (`ths_reviewer` or cross-review)**: strictly **read-only**. Do NOT modify any project file.
- **Coordinator-only files (NEVER edit)**: `AGENTS.md`, `docs/coordination/BOARD.md`, `docs/coordination/QUEUE.md`, `docs/coordination/HANDOFFS.md`, `.opencode/**`, `.agents/skills/**`, `docs/architecture/MULTI_WORKER_COORDINATION.md`.
- **Shared contract files (require explicit brief authorization)**: `project.godot`, `sense/globals/game_state.gd`, `sense/globals/game_event.gd`, `sense/globals/save_service.gd`, `sense/network/lan_session.gd`, `data/manifest/ths_source_manifest.json`.
- Never read `.env` or secrets, never run `git push`, `git reset --hard`, `git clean -fd`, never commit to `main` or `develop`, and never spawn subagents or infinite background loops.

## 4. Authorized Sources & Fidelity Standard

- Exact recreation of *Treasure Hunter – Survival* is authorized by Owner Decisions (2026-11-09 & 2026-11-11) using:
  - `assets/assets-ths/` (licensed configs & exported sprites)
  - `assets/treasure_hunter/` (categorized production sprites)
  - `docs/wiki_cache/` (`https://wiki.treasurehunter.asia/`)
  - `docs/original-captures/` and live Android device captures via `tools/adb_inspect.sh`
- Never fabricate stats, drop rates, or formulas when an authorized source exists. Mark missing values honestly as `unknown` / `unpublished_on_wiki`.
- Preserve `SAVE_VERSION := 8` and `PROTOCOL_VERSION := 8` unless the brief explicitly approves a migration.

## 5. Mandatory Output Format (Single JSON Object)

Write long logs, tables, or visual diff notes to the `Artifact path` specified in `brief.md`.
Your final reply to the coordinator MUST be **one valid JSON object** (no extra prose outside JSON):

```json
{
  "task_id": "T001",
  "worker": "worker7|worker8|worker9",
  "role": "ths_adb_art|ths_core_logic|ths_meta_qa|ths_reviewer",
  "mode": "implement|review",
  "status": "completed|blocked|failed",
  "verdict": "PASS|WARN|BLOCKED",
  "fidelity_score": "exact|high|partial|unverified",
  "summary_vi": "<=700 chars: what was built/reviewed, quantitative evidence, gaps",
  "proposal_vi": "<=1000 chars: concrete fix or next-step recommendation",
  "files_changed": ["relative/path/to/file"],
  "evidence": ["command or capture/render path -> exact result"],
  "handoff_contracts": ["stable signal/API/asset ID/path for sibling workers"],
  "risks": ["remaining risk or untested edge"],
  "next_step_vi": "single concise next step"
}
```

Rules:
- `PASS` only if every mandatory check in `brief.md` was actually executed and passed.
- `WARN` if implementation succeeded with minor gaps or missing optional evidence (e.g. ADB offline).
- `BLOCKED` if a hard requirement, shared contract, or test failure prevents safe completion.
- Commit your work on your assigned feature branch inside your worktree ONLY if `brief.md` instructs `commit: true`; otherwise leave clean staged/unstaged changes for coordinator inspection.
