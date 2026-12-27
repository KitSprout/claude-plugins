#!/bin/bash
# A small design question in a note, and the finished debate on it.
set -e
mkdir -p notes/debate-2026-11-02
cat > notes/config-format.md <<'X'
# Config format for a small personal script

A personal Python script (about 300 lines, run by cron once a day on one machine) needs a config file with about ten settings: two paths, an API endpoint, a schedule, and a few booleans. Options: JSON (built into Python, no comments), TOML (built into Python 3.11+ via tomllib for reading only, comments allowed), or keep using environment variables (current state). Only the owner edits the file, by hand, a few times a year.
X
cat > notes/debate-2026-11-02/brief.md <<'X'
# Debate brief: which config format should the script use? (2026-11-02)

Debate: option, preset low, 2 sides x 1 round; debaters opus, judge opus at high; folder notes/debate-2026-11-02/.

## The question
JSON, TOML or environment variables for the script in notes/config-format.md, as that note stands today.
X
cat > notes/debate-2026-11-02/judge.md <<'X'
# Judge

## Summary
TOML (confidence 0.8). The owner edits the file by hand a few times a year, so comments matter, and Python 3.11 reads it without a package. JSON has no comments; environment variables for cron are easy to lose. Nothing is left open.
X
