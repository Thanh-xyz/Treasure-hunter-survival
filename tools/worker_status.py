#!/usr/bin/env python3
"""Check or wait for OpenCode worker tasks managed by tools/worker_run.py.

Usage:
  python3 tools/worker_status.py T001 T002 T003
  python3 tools/worker_status.py --wait T001 T002 T003 --timeout 480

Exit codes (--wait):
  0 = all DONE
  1 = all terminal, at least one FAILED / PROVIDER_DOWN / STALE
  3 = timeout reached while tasks still running
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from worker_run import TASKS_DIR, TERMINAL, _alive  # noqa: E402

HEARTBEAT_STALE_S = 120
FINAL = TERMINAL | {"STALE", "NO_RESULT"}


def _age_s(iso: str | None) -> float:
    if not iso:
        return 1e9
    t = dt.datetime.strptime(iso, "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=dt.timezone.utc)
    return (dt.datetime.now(dt.timezone.utc) - t).total_seconds()


def inspect_task(tasks_dir: Path, task: str) -> dict:
    tdir = tasks_dir / task
    st_path = tdir / "state.json"
    if not st_path.is_file():
        sup = tdir / "supervisor.log"
        if sup.is_file() and (time.time() - sup.stat().st_mtime) < HEARTBEAT_STALE_S:
            return {"task": task, "state": "STARTING", "verdict": "-", "attempts": 0, "summary_vi": ""}
        return {"task": task, "state": "NO_RESULT", "verdict": "-", "attempts": 0, "summary_vi": ""}

    s = json.loads(st_path.read_text(encoding="utf-8"))
    state = s.get("state", "NO_RESULT")
    if state not in TERMINAL:
        pid = s.get("supervisor_pid")
        if not (pid and _alive(int(pid))) or _age_s(s.get("updated_at")) > HEARTBEAT_STALE_S:
            state = "STALE"

    res = {}
    res_path = tdir / "result.json"
    if res_path.is_file():
        res = json.loads(res_path.read_text(encoding="utf-8"))

    err = s.get("last_error") or {}
    err_str = err.get("message", "") if isinstance(err, dict) else str(err)
    return {
        "task": task,
        "agent": s.get("agent"),
        "model": s.get("model"),
        "state": state,
        "attempts": s.get("attempt", 0),
        "session_id": s.get("session_id"),
        "verdict": res.get("verdict") or "-",
        "status": res.get("status") or "-",
        "fidelity_score": res.get("fidelity_score") or "-",
        "files_changed": res.get("files_changed") or [],
        "summary_vi": (res.get("summary_vi") or "")[:300],
        "last_error": err_str[:250] if err_str else None,
        "tokens": s.get("tokens"),
    }


def _print(rows: list[dict], as_json: bool) -> None:
    if as_json:
        print(json.dumps(rows, ensure_ascii=False, indent=2))
        return
    for r in rows:
        tail = r["summary_vi"][:90] or (r.get("last_error") or "")[:90]
        print(
            f"{r['task']:<6} {r['state']:<13} {r['verdict']:<8} "
            f"att={r.get('attempts', 0):<2} {str(r.get('agent') or ''):<15} {tail}"
        )


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("tasks", nargs="*")
    p.add_argument("--all", action="store_true")
    p.add_argument("--json", action="store_true")
    p.add_argument("--tasks-dir", default=str(TASKS_DIR))
    p.add_argument("--wait", action="store_true")
    p.add_argument("--wait-any", action="store_true", help="return as soon as ANY listed task reaches a terminal state")
    p.add_argument("--timeout", type=int, default=480)
    p.add_argument("--interval", type=int, default=15)
    args = p.parse_args(argv)

    tasks_dir = Path(args.tasks_dir)
    tasks = args.tasks
    if args.all or not tasks:
        tasks = sorted(d.name for d in tasks_dir.iterdir() if d.is_dir()) if tasks_dir.is_dir() else []

    if not args.wait and not args.wait_any:
        _print([inspect_task(tasks_dir, t) for t in tasks], args.json)
        return 0

    deadline = time.time() + args.timeout
    while True:
        rows = [inspect_task(tasks_dir, t) for t in tasks]
        if args.wait_any:
            finished = [r for r in rows if r["state"] in FINAL]
            if finished:
                _print(rows, args.json)
                return 0 if all(r["state"] == "DONE" for r in finished) else 1
        elif rows and all(r["state"] in FINAL for r in rows):
            _print(rows, args.json)
            return 0 if all(r["state"] == "DONE" for r in rows) else 1
        if time.time() >= deadline:
            _print(rows, args.json)
            print("WAIT_TIMEOUT: tasks still running", file=sys.stderr)
            return 3
        time.sleep(args.interval)


if __name__ == "__main__":
    raise SystemExit(main())
