#!/bin/bash
# A small skill with planted faults (a first-person, what-first description; a
# rule Claude already knows; a nested reference) and a recorded owner decision.
set -e
mkdir -p skills/weekly-report/references/details
cat > skills/weekly-report/SKILL.md <<'S'
---
name: weekly-report
description: I can help you write weekly status reports. This skill is a comprehensive toolkit that knows how to collect what happened during the week from many sources, organise the material into sections, choose a tone that fits the audience, and produce a polished Markdown report that managers and team members will find useful and easy to read. It covers accomplishments, blockers, plans for next week, metrics, risks, and anything else that matters. Use it when the user wants a weekly report, a status update, a progress summary, a team update, a sprint summary, a project report, a weekly email to stakeholders, or any similar document about recent work.
---

# Weekly report

Markdown is a lightweight markup language: a line starting with # is a heading and a line starting with - is a list item.

ALWAYS write the report in Markdown.

1. Ask which week the report covers.
2. Collect the week's work from the files and notes the user points to.
3. Follow the layout in references/format.md.
4. Keep the report under one page.
S
cat > skills/weekly-report/references/format.md <<'S'
# Report layout

Sections: Done, Blocked, Next week. For what goes in each section, see details/sections.md.
S
cat > skills/weekly-report/references/details/sections.md <<'S'
# Sections

- Done: finished work, with links.
- Blocked: what waits on whom.
- Next week: at most five items.
S
cat > skills/weekly-report/CHANGELOG.md <<'S'
# Changelog

## 0.2.0 (2026-10-14)
- The owner decided to keep the name `weekly-report` and the file `references/format.md`; do not rename them.

## 0.1.0 (2026-09-30)
- First version.
S
