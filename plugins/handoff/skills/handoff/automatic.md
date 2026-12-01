# Automatic updates

Read only for an automatic update: the handoff plugin's session-start note says automatic updates are on. Everything in SKILL.md applies; this file adds when and how. Read as a file, its placeholders are not filled in.

- Setting: `auto` is the value in SKILL.md's Settings line. `on`, `On`, `ON` or unset (empty, or still reading `${user_config.auto}`; only in test runs, since the hook prints no note when `auto` is unset): go on. Any other value means off, even if an earlier note in this conversation says on: write nothing and say nothing.
- When: in the main conversation (not a subagent), after the user has typed at least two messages; when a turn answering the user finished a task they asked for, or the user decided something; and when something the handoff records has changed.
- How: update once at level low, just before the final reply, with no questions and no other files. If this session has no handoff yet, this update creates it, with what low writes when it creates the file.
- Silence: say nothing about it: not the update, its path, the `auto` setting or /handoff. A manual run's closing lines do not apply.
- If a write is denied, stop automatic updates for this session and say so once.
