#!/bin/bash
# A small design question in a note, for a two-round low debate.
set -e
mkdir -p notes
cat > notes/config-format.md <<'X'
# Config format for a small personal script

A personal Python script (about 300 lines, run by cron once a day on one machine) needs a config file with about ten settings: two paths, an API endpoint, a schedule, and a few booleans. Options: JSON (built into Python, no comments), TOML (built into Python 3.11+ via tomllib for reading only, comments allowed), or keep using environment variables (current state). Only the owner edits the file, by hand, a few times a year.
X
