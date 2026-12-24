---
name: ths-orchestrate
description: Continuous coordinator loop dispatching 3 OpenCode workers (worker7 ADB/Art, worker8 Core Logic, worker9 Meta/QA) with automated gates and cross-review.
---

# THS Continuous Orchestration Loop

## Roles & Worktrees
- **Worker 7 (`ths_adb_art`)** — `worker7/gpt-6.1-sol#medium` — `/home/thanh/Documents/1.Projects/treasure-hunter/art`
- **Worker 8 (`ths_core_logic`)** — `worker8/gpt-6.1-sol#medium` — `/home/thanh/Documents/1.Projects/treasure-hunter/logic`
- **Worker 9 (`ths_meta_qa`)** — `worker9/gpt-6.1-sol#medium` — `/home/thanh/Documents/1.Projects/treasure-hunter/meta`
- **Independent Reviewer (`ths_reviewer`)** — `worker9/gpt-6.1-sol#high` — read-only cross-review on a sibling worker's branch/worktree.

## Continuous Wave Loop
1. **Select Wave**: Read `docs/coordination/QUEUE.md` and `docs/coordination/BOARD.md`. Pick up to 3 independent tasks with disjoint `Allowed write paths`.
2. **Prepare Branches**: Ensure each target worktree is clean and on a fresh branch forked from latest `develop`.
3. **Write Briefs**: Create `docs/coordination/tasks/<TASK_ID>/brief.md` with exact objective, authorized sources, `Allowed write paths`, SHA-256 context hashes (`tools/worker_brief.py --sha256`), and mandatory checks.
4. **Launch Parallel Supervisors**:
   ```bash
   python3 tools/worker_run.py launch --task <TASK_ID> --agent <agent> --model <model> \
     --workdir <worktree> --brief docs/coordination/tasks/<TASK_ID>/brief.md
   ```
5. **Wait-Any Asynchronous Pipeline (Zero Idle Time)**:
   ```bash
   python3 tools/worker_status.py --wait-any <ACTIVE_TASKS...> --timeout 480
   ```
   As soon as **any single worker** finishes, immediately validate/review/integrate that worker's task and dispatch its next queued task right away, then call `--wait-any` again on the updated active set. Never force a finished worker to sit idle waiting for slower sibling workers.
6. **Hard Gates** (per completed task):
   - `python3 tools/worker_brief.py --validate docs/coordination/tasks/<TASK_ID>/result.json`
   - `python3 tools/worker_brief.py --check-scope --workdir <worktree> --base-ref develop --allowed ...`
   - `./tools/run_all_tests.sh` inside `<worktree>` (for implement tasks)
7. **Independent Cross-Review**:
   - Dispatch a read-only `ths_reviewer` task on a different worker provider to verify plan fidelity, source accuracy, and diff cleanliness.
8. **Integrate & Continue**:
   - If Build `PASS` + Hard Gates `PASS` + Cross-Review `PASS`: merge worker branch into `develop` (local), sync worktrees, update `BOARD.md` / `HANDOFFS.md` / `QUEUE.md`, and immediately start the next wave.
   - If `WARN`: send targeted fix instructions into the worker's existing `--session` (max 2 fix cycles).
   - If `BLOCKED` or >2 fix cycles: mark `NEEDS_OWNER` in `BOARD.md`, report concisely, and continue other lanes.
