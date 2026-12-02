# Whether a skill fits, the body, size and files

Same tags and date as `description.md`.

## 1. Is a skill the right tool?

- A description makes use likely, never certain. What must happen every time belongs in a hook, a deny rule or a managed
  setting. [cc]
- Other levers and their costs: typing `/name` (someone must remember it); `paths` (only for skills tied to files); a settings or
  plugin hook (adds text to every matching event; write hook text as facts, not commands, or it can read as prompt injection;
  a skill's own `hooks` field registers only once the skill is invoked, so it cannot make the skill load);
  `disable-model-invocation: true` (runs only when typed). [cc][field]
- A plugin cannot ship CLAUDE.md content. A CLAUDE.md `@import` of a skill file inside the project loads it; an import from
  outside the project did not load in a `-p` run. [field]
- Subagents: a subagent's `skills` field preloads full skill text but not a skill with `disable-model-invocation: true`; subagent
  descriptions are always in context and have no manual-only switch; subagents cannot ask the user questions. A skill with
  `context: fork` runs its content as a fresh subagent without the conversation's history. [cc]

## 2. Body

- "Only add context Claude doesn't already have." Question each paragraph: does the model need this? [bp]
- "State what to do rather than narrating how or why." [cc] skill-creator instead asks for the reason behind each rule rather
  than MUSTs [sc], and [bp] asks to justify values that look arbitrary ("three retries balances reliability and speed"). Follow
  [cc]: state the rule; add a reason only where the model would otherwise misapply it or a value looks arbitrary.
- Match freedom to fragility: heuristics where many approaches work, a template where one pattern is preferred, an exact script
  where an operation is fragile. Give a default with an escape hatch, not a menu of options. [bp]
- Examples (input and output) where style matters; a checklist for multi-step work; validate, fix, repeat for checkable output. [bp]
- [bp]'s checklist items: one term per concept, no time-sensitive text, no unexplained numbers, forward-slash paths, files named by
  content, fully qualified MCP tool names (`Server:tool`), no assumption that a tool or package is installed.
- Refer to bundled files as `${CLAUDE_SKILL_DIR}/…`; the working directory is the user's project, not the skill. [cc]
- Claude Code-only body features (dynamic `!` commands, substitutions) do not work in claude.ai or the API. [cc]
- `model` and `effort` in the frontmatter apply only to the invoking turn. [cc]
- The rendered skill stays in context for later turns and is not re-read, so write standing instructions and put the key ones
  near the top. [cc]

## 3. Size and files

- SKILL.md under 500 lines; move detail into reference files and say in SKILL.md when to read each. [bp][cc][sc]
- References one level deep from SKILL.md; nested references risk partial reads. [bp] (skill-creator suggests adding another
  layer of hierarchy for long skills [sc]; follow [bp].)
- A table of contents at the top of any reference file over 100 lines. [bp] (skill-creator says 300 [sc].)
- After auto-compaction Claude Code re-attaches each skill's most recent invocation, its first 5,000 tokens only, within 25,000
  tokens for all skills together. [cc] So keep SKILL.md under about 5,000 tokens (bytes / 4 is a rough estimate for English), or at
  least put what must survive near the top (derived).
- Scripts for deterministic or repeated work: say "Run X" to execute and "See X" to read; handle errors inside the script; list
  required packages. If test runs keep writing the same helper, bundle it as a script. [bp][sc]

## Sources

- https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/sub-agents
