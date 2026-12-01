---
tags: [trigger]
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Agent]
---

Have one subagent double-check this regex for mistakes: ^[a-z0-9._-]+@[a-z]+\.[a-z]{2,}$
