#!/usr/bin/env python3
"""Brief generator, result JSON validator, and Scope Guard for OpenCode workers.

Examples:
  python3 tools/worker_brief.py --validate docs/coordination/tasks/T001/result.json
  python3 tools/worker_brief.py --check-scope --workdir /path/to/wt \
      --allowed "sense/ui/**" --allowed "tests/Render*"
  python3 tools/worker_brief.py --sha256 data/arena/ths_arena.json docs/wiki_cache/arena.md
"""
from __future__ import annotations

import argparse
import fnmatch
import hashlib
import json
import subprocess
import sys
from pathlib import Path

REQUIRED_KEYS = {
    "task_id": str,
    "worker": str,
    "role": str,
    "mode": str,
    "status": str,
    "verdict": str,
    "fidelity_score": str,
    "summary_vi": str,
    "proposal_vi": str,
    "files_changed": list,
    "evidence": list,
    "handoff_contracts": list,
    "risks": list,
    "next_step_vi": str,
}

ENUMS = {
    "worker": {"worker7", "worker8", "worker9"},
    "mode": {"implement", "review"},
    "status": {"completed", "blocked", "failed"},
    "verdict": {"PASS", "WARN", "BLOCKED"},
    "fidelity_score": {"exact", "high", "partial", "unverified"},
}

FORBIDDEN_ALWAYS = [
    "AGENTS.md",
    ".opencode/**",
    ".agents/skills/**",
    "docs/coordination/BOARD.md",
    "docs/coordination/QUEUE.md",
    "docs/coordination/HANDOFFS.md",
    "docs/architecture/MULTI_WORKER_COORDINATION.md",
]


def validate_result(path: Path) -> list[str]:
    errs: list[str] = []
    if not path.is_file():
        return [f"Missing result file: {path}"]
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except ValueError as exc:
        return [f"Invalid JSON: {exc}"]
    if not isinstance(data, dict):
        return ["Top-level JSON must be an object"]

    for k, typ in REQUIRED_KEYS.items():
        if k not in data:
            errs.append(f"Missing key: {k}")
        elif not isinstance(data[k], typ):
            errs.append(f"Key '{k}' must be {typ.__name__}, got {type(data[k]).__name__}")

    for k, allowed in ENUMS.items():
        if k in data and data[k] not in allowed:
            errs.append(f"Key '{k}'={data[k]!r} not in {sorted(allowed)}")

    if isinstance(data.get("summary_vi"), str) and len(data["summary_vi"]) > 750:
        errs.append(f"summary_vi too long ({len(data['summary_vi'])} > 750)")
    if isinstance(data.get("proposal_vi"), str) and len(data["proposal_vi"]) > 1050:
        errs.append(f"proposal_vi too long ({len(data['proposal_vi'])} > 1050)")
    return errs


def _matches_any(rel_path: str, patterns: list[str]) -> bool:
    for pat in patterns:
        if pat.endswith("/**"):
            prefix = pat[:-3]
            if rel_path == prefix or rel_path.startswith(prefix + "/"):
                return True
        if fnmatch.fnmatch(rel_path, pat):
            return True
    return False


def check_scope(workdir: Path, allowed: list[str], base_ref: str) -> list[str]:
    violations: list[str] = []
    changed = set()

    # Committed diff since base_ref
    diff_out = subprocess.check_output(
        ["git", "-C", str(workdir), "diff", "--name-only", f"{base_ref}...HEAD"], text=True
    )
    for line in diff_out.splitlines():
        if line.strip():
            changed.add(line.strip())

    # Working tree changes (staged, unstaged, untracked individual files)
    st_out = subprocess.check_output(
        ["git", "-C", str(workdir), "status", "--porcelain", "-uall"], text=True
    )
    for line in st_out.splitlines():
        if len(line) >= 4:
            rel = line[3:].strip().split(" -> ")[-1].strip('"')
            if rel:
                changed.add(rel)

    for rel in sorted(changed):
        if _matches_any(rel, FORBIDDEN_ALWAYS):
            violations.append(f"FORBIDDEN coordinator file modified: {rel}")
        elif allowed and not _matches_any(rel, allowed):
            violations.append(f"OUT OF SCOPE file modified: {rel}")
    return violations


def print_sha256(paths: list[str]) -> int:
    for raw in paths:
        p = Path(raw)
        if not p.is_file():
            print(f"MISSING  {raw}", file=sys.stderr)
            return 1
        h = hashlib.sha256(p.read_bytes()).hexdigest()
        print(f"{h[:16]}  {p.stat().st_size:>9}B  {raw}")
    return 0


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--validate", type=Path, help="Validate a worker result.json file")
    p.add_argument("--check-scope", action="store_true", help="Check worktree diff against allowed globs")
    p.add_argument("--workdir", type=Path)
    p.add_argument("--base-ref", default="develop")
    p.add_argument("--allowed", action="append", default=[])
    p.add_argument("--sha256", nargs="+", help="Print short SHA-256 and size for context files")
    args = p.parse_args(argv)

    if args.sha256:
        return print_sha256(args.sha256)

    if args.validate:
        errs = validate_result(args.validate)
        if errs:
            for e in errs:
                print(f"INVALID: {e}", file=sys.stderr)
            return 1
        print(f"VALID: {args.validate}")
        return 0

    if args.check_scope:
        if not args.workdir:
            print("--workdir is required for --check-scope", file=sys.stderr)
            return 2
        viols = check_scope(args.workdir, args.allowed, args.base_ref)
        if viols:
            for v in viols:
                print(f"SCOPE_VIOLATION: {v}", file=sys.stderr)
            return 1
        print(f"SCOPE_OK: {args.workdir}")
        return 0

    p.print_help()
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
