#!/usr/bin/env python3
"""Detached OpenCode worker supervisor with atomic state.json, retry, and result extraction.

Usage:
  python3 tools/worker_run.py launch --task T001 --agent ths_adb_art \
      --model worker7/gpt-6.3-astra#medium \
      --workdir /home/thanh/Documents/1.Projects/treasure-hunter/art \
      --brief docs/coordination/tasks/T001/brief.md

Lifecycle:
  RUNNING -> (RETRY_WAIT -> RUNNING)* -> DONE | FAILED | PROVIDER_DOWN
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OPENCODE = os.environ.get("OPENCODE_BIN") or shutil.which("opencode") or str(Path.home() / ".opencode/bin/opencode")
TASKS_DIR = ROOT / "docs/coordination/tasks"
TERMINAL = {"DONE", "FAILED", "PROVIDER_DOWN"}

_TRANSIENT_RE = re.compile(
    r"\b(429|500|502|503|504)\b|rate.?limit|overload|unavailable|try again|timed? ?out|deadline|econnreset|socket hang up",
    re.I,
)
_QUOTA_RE = re.compile(r"quota|resource.?exhausted|limit (?:reached|exceeded)|out of credits|insufficient.?balance", re.I)

CONTINUE_PROMPT = (
    "Continue the exact task from the initial brief without redoing completed work. "
    "End with ONLY one valid contract JSON object matching .opencode/worker-contract.md."
)


def now_iso() -> str:
    return dt.datetime.now(dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _alive(pid: int) -> bool:
    try:
        os.kill(pid, 0)
        return True
    except OSError:
        return False


def write_json_atomic(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    os.replace(tmp, path)


def _json_objects(text: str):
    dec = json.JSONDecoder()
    i = text.find("{")
    while i != -1:
        try:
            obj, end = dec.raw_decode(text, i)
        except ValueError:
            i = text.find("{", i + 1)
            continue
        if isinstance(obj, dict):
            yield obj
        i = text.find("{", end)


def parse_attempt(path: Path) -> dict:
    """Parse an `opencode run --format json` NDJSON event stream."""
    out = {
        "session_id": None,
        "verdict": None,
        "finished_stop": False,
        "error": None,
        "tokens": {"input": 0, "output": 0, "cache_read": 0},
        "last_text": "",
    }
    if not path.is_file():
        return out
    raw_lines = path.read_text(errors="replace").splitlines()
    for raw in raw_lines:
        raw = raw.strip()
        if not raw.startswith("{"):
            continue
        try:
            ev = json.loads(raw)
        except ValueError:
            continue
        out["session_id"] = out["session_id"] or ev.get("sessionID") or ev.get("session_id")
        etype = ev.get("type")
        part = ev.get("part") or {}
        if etype == "error":
            err = ev.get("error") or {"message": str(ev)}
            out["error"] = err if isinstance(err, dict) else {"message": str(err)}
        elif etype == "text" and part.get("text"):
            txt = part["text"]
            out["last_text"] = txt
            for obj in _json_objects(txt):
                if "verdict" in obj and "status" in obj and "task_id" in obj:
                    out["verdict"] = obj
        elif etype == "step_finish":
            tok = part.get("tokens") or {}
            out["tokens"]["input"] += int(tok.get("input") or 0)
            out["tokens"]["output"] += int(tok.get("output") or 0)
            out["tokens"]["cache_read"] += int((tok.get("cache") or {}).get("read") or 0)
            out["finished_stop"] = part.get("reason") == "stop"
            if out["finished_stop"]:
                out["error"] = None
    # Fallback: non-JSON crash text in log
    if out["verdict"] is None and out["error"] is None and not out["finished_stop"]:
        tail = "\n".join(raw_lines[-15:]).strip()
        if tail:
            out["error"] = {"message": tail[-500:]}
    return out


def _classify_error(err: dict | None) -> str:
    msg = json.dumps(err or {}, ensure_ascii=False)
    if _QUOTA_RE.search(msg):
        return "quota"
    if _TRANSIENT_RE.search(msg):
        return "transient"
    return "fatal"


def supervise(args: argparse.Namespace) -> int:
    tdir = Path(args.tasks_dir) / args.task
    tdir.mkdir(parents=True, exist_ok=True)
    state_path = tdir / "state.json"
    brief_path = Path(args.brief)
    if not brief_path.is_absolute():
        brief_path = (ROOT / brief_path).resolve()
    brief_text = brief_path.read_text(encoding="utf-8")

    session_id = args.session or None
    total_tokens = {"input": 0, "output": 0, "cache_read": 0}
    max_attempts = args.max_attempts

    for attempt in range(1, max_attempts + 1):
        run_log = tdir / f"run{attempt}.json"
        state = {
            "task": args.task,
            "agent": args.agent,
            "model": args.model,
            "workdir": str(Path(args.workdir).resolve()),
            "state": "RUNNING",
            "attempt": attempt,
            "max_attempts": max_attempts,
            "session_id": session_id,
            "supervisor_pid": os.getpid(),
            "started_at": now_iso(),
            "updated_at": now_iso(),
            "tokens": total_tokens,
            "last_error": None,
            "next_retry_at": None,
        }
        write_json_atomic(state_path, state)

        prompt = brief_text if (attempt == 1 and not session_id) else CONTINUE_PROMPT
        cmd = [
            OPENCODE,
            "run",
            "--format",
            "json",
            "--auto",
            "--agent",
            args.agent,
            "--model",
            args.model,
            "--title",
            f"{args.task}:{args.agent}",
        ]
        if session_id:
            cmd.extend(["--session", session_id])
        cmd.append(prompt)

        with run_log.open("w", encoding="utf-8") as fh:
            proc = subprocess.Popen(
                cmd,
                cwd=str(Path(args.workdir).resolve()),
                stdout=fh,
                stderr=subprocess.STDOUT,
                stdin=subprocess.DEVNULL,
                env=os.environ.copy(),
            )
            deadline = time.time() + args.attempt_timeout
            timed_out = False
            while proc.poll() is None:
                state["updated_at"] = now_iso()
                write_json_atomic(state_path, state)
                if time.time() > deadline:
                    timed_out = True
                    proc.terminate()
                    try:
                        proc.wait(timeout=10)
                    except subprocess.TimeoutExpired:
                        proc.kill()
                    break
                time.sleep(10)

        parsed = parse_attempt(run_log)
        if parsed["session_id"]:
            session_id = parsed["session_id"]
        for k in total_tokens:
            total_tokens[k] += parsed["tokens"].get(k, 0)

        if parsed["verdict"]:
            write_json_atomic(tdir / "result.json", parsed["verdict"])
            state.update(
                state="DONE",
                session_id=session_id,
                updated_at=now_iso(),
                tokens=total_tokens,
                last_error=None,
            )
            write_json_atomic(state_path, state)
            (tdir / ".done").write_text(now_iso() + "\n", encoding="utf-8")
            return 0

        err = parsed["error"] or (
            {"message": f"attempt timed out after {args.attempt_timeout}s"}
            if timed_out
            else {"message": f"exited rc={proc.returncode} without contract JSON"}
        )
        kind = "transient" if timed_out else _classify_error(err)

        if kind == "quota":
            state.update(state="PROVIDER_DOWN", session_id=session_id, updated_at=now_iso(), tokens=total_tokens, last_error=err)
            write_json_atomic(state_path, state)
            (tdir / ".done").write_text("PROVIDER_DOWN\n", encoding="utf-8")
            return 2

        if attempt < max_attempts:
            backoff = min(60, 10 * attempt)
            next_at = (dt.datetime.now(dt.timezone.utc) + dt.timedelta(seconds=backoff)).strftime("%Y-%m-%dT%H:%M:%SZ")
            state.update(
                state="RETRY_WAIT",
                session_id=session_id,
                updated_at=now_iso(),
                tokens=total_tokens,
                last_error=err,
                next_retry_at=next_at,
            )
            write_json_atomic(state_path, state)
            time.sleep(backoff)
            continue

        state.update(state="FAILED", session_id=session_id, updated_at=now_iso(), tokens=total_tokens, last_error=err)
        write_json_atomic(state_path, state)
        (tdir / ".done").write_text("FAILED\n", encoding="utf-8")
        return 1

    return 1


def launch(args: argparse.Namespace) -> int:
    tdir = Path(args.tasks_dir) / args.task
    tdir.mkdir(parents=True, exist_ok=True)
    sup_log = tdir / "supervisor.log"
    cmd = [
        sys.executable,
        str(Path(__file__).resolve()),
        "supervise",
        "--task",
        args.task,
        "--agent",
        args.agent,
        "--model",
        args.model,
        "--workdir",
        str(Path(args.workdir).resolve()),
        "--brief",
        str(Path(args.brief).resolve()),
        "--tasks-dir",
        str(Path(args.tasks_dir).resolve()),
        "--max-attempts",
        str(args.max_attempts),
        "--attempt-timeout",
        str(args.attempt_timeout),
    ]
    if args.session:
        cmd.extend(["--session", args.session])

    with sup_log.open("a", encoding="utf-8") as fh:
        proc = subprocess.Popen(
            cmd,
            cwd=str(ROOT),
            stdout=fh,
            stderr=subprocess.STDOUT,
            stdin=subprocess.DEVNULL,
            start_new_session=True,
        )
    print(json.dumps({"launched": args.task, "supervisor_pid": proc.pid, "agent": args.agent, "model": args.model}))
    return 0


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__)
    sub = p.add_subparsers(dest="cmd", required=True)

    for name in ("launch", "supervise"):
        sp = sub.add_parser(name)
        sp.add_argument("--task", required=True)
        sp.add_argument("--agent", required=True)
        sp.add_argument("--model", required=True)
        sp.add_argument("--workdir", required=True)
        sp.add_argument("--brief", required=True)
        sp.add_argument("--tasks-dir", default=str(TASKS_DIR))
        sp.add_argument("--session", default="")
        sp.add_argument("--max-attempts", type=int, default=3)
        sp.add_argument("--attempt-timeout", type=int, default=720)

    args = p.parse_args(argv)
    return launch(args) if args.cmd == "launch" else supervise(args)


if __name__ == "__main__":
    raise SystemExit(main())
