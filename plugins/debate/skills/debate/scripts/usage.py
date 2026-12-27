#!/usr/bin/env python3
"""Sum a finished debate's usage from its agents' transcripts.

Usage: python3 usage.py ROLE=ID[,ID...] [ROLE=ID ...]
  for example: python3 usage.py "side 1=a12" "side 2=b34" judge=c56
Give a role several ids (comma-separated) when it was played by more than one
agent; its row sums them. Prints the rows of usage.md's table, one per role in
the order given, then a total row:

  | Role | Model | New tokens | Cache reads |

New tokens are input, cache write and output; cache reads are kept apart. Each
assistant message is counted once (by message.id). Transcripts are found as
agent-<id>.jsonl under <config dir>/projects, where the config dir is
$CLAUDE_CONFIG_DIR or ~/.claude. Claude Code deletes them after
cleanupPeriodDays (30 days by default), so measure soon after the judge.
Standard library only; exits 1 when a transcript is missing, and 3 when part of
the config folder cannot be read (a Bash sandbox can block it).
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path


def config_dir() -> Path:
    return Path(os.environ.get("CLAUDE_CONFIG_DIR") or Path.home() / ".claude")


def find_transcript(agent_id: str, root: Path, unreadable: list[str]) -> Path | None:
    name = f"agent-{agent_id}.jsonl"
    for folder, _dirs, files in os.walk(root, onerror=lambda e: unreadable.append(str(e.filename))):
        if name in files:
            return Path(folder) / name
    return None


def measure(path: Path) -> tuple[int, int, set[str]]:
    seen: dict[str, dict] = {}
    models: set[str] = set()
    with path.open(encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                rec = json.loads(line)
            except json.JSONDecodeError:
                continue
            msg = rec.get("message") or {}
            if rec.get("type") != "assistant" or not msg.get("usage") or msg.get("model") == "<synthetic>":
                continue
            mid = msg.get("id") or f"line-{len(seen)}"
            seen[mid] = msg
    new = cache = 0
    for msg in seen.values():
        u = msg["usage"]
        new += (u.get("input_tokens") or 0) + (u.get("cache_creation_input_tokens") or 0) + (u.get("output_tokens") or 0)
        cache += u.get("cache_read_input_tokens") or 0
        if msg.get("model"):
            models.add(msg["model"])
    return new, cache, models


def main(argv: list[str]) -> int:
    if not argv or any("=" not in a for a in argv):
        print(__doc__.strip().splitlines()[2], file=sys.stderr)
        return 2
    root = config_dir() / "projects"
    rows, total_new, total_cache, missing, unreadable = [], 0, 0, [], []
    for arg in argv:
        role, ids = arg.split("=", 1)
        new = cache = 0
        models: set[str] = set()
        id_list = list(dict.fromkeys(i.strip() for i in ids.split(",") if i.strip()))
        if not id_list:
            print(f"No agent id given for {role.strip()}", file=sys.stderr)
            return 2
        for agent_id in id_list:
            path = find_transcript(agent_id, root, unreadable)
            if path is None:
                missing.append(agent_id)
                continue
            n, c, m = measure(path)
            new, cache, models = new + n, cache + c, models | m
        rows.append(f"| {role.strip()} | {', '.join(sorted(models)) or 'unknown'} | {new:,} | {cache:,} |")
        total_new, total_cache = total_new + new, total_cache + cache
    if missing and unreadable:
        print(f"Cannot read {', '.join(sorted(set(unreadable)))} (permission denied; a Bash sandbox can block the config folder), so these transcripts were not found: {', '.join(missing)}. Write usage.md's table with one row per role and \"not measured\" in the token columns, say why in the line above it, send the report, and ask at its end to let this run outside the sandbox.", file=sys.stderr)
        return 3
    if missing:
        print(f"Transcript not found under {root} for: {', '.join(missing)}; rerun without those ids and say so in usage.md's first line", file=sys.stderr)
        return 1
    print("| Role | Model | New tokens | Cache reads |")
    print("|---|---|---|---|")
    print("\n".join(rows))
    print(f"| total | | {total_new:,} | {total_cache:,} |")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
