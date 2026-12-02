# Name, frontmatter and description

Checked against Claude Code 2.1.332 and the pages in "Sources" (undated pages, read 2026-12-02). Tags: [bp] best practices,
[cc] Claude Code docs, [sc] Anthropic's skill-creator skill, [field] observed in a small trigger test or in shipped skills
(2026-11), not an official statement. Where sources disagree, the rule says which one to follow and why.

## 1. Name

- Lowercase letters, digits and hyphens; at most 64 characters; not "anthropic" or "claude". [bp] Claude Code refuses `<`, `>`,
  control and zero-width characters, and reserves `anthropic-skills`; the name defaults to the folder name. [cc]
- Prefer a gerund or a clear action (`processing-pdfs`); avoid vague names such as `helper`, `utils`, `tools`. [bp]
- A published name is how installs find the skill; do not rename it as an optimisation.

## 2. Frontmatter

- Must start with `---` on line 1 and parse as YAML; a description that fails to parse is never matched. Check with
  `claude plugin validate <plugin or skills folder>`. [cc][field]
- In Claude Code every field is optional and unknown fields are ignored. Useful fields: `when_to_use`,
  `disable-model-invocation`, `user-invocable`, `allowed-tools` (only for the turn that invokes the skill), `paths`, `hooks`,
  `model`, `effort`, `context: fork` with `agent`, `argument-hint`. [cc]
- Outside Claude Code (claude.ai upload, Skills API) only `name`, `description`, `license`, `compatibility`, `metadata` and
  `allowed-tools` are accepted; any other key is an error. skill-creator's `quick_validate.py` enforces this portable set, so it
  rejects valid Claude Code fields. Use it only for skills meant for those surfaces. [cc][sc]
- `disable-model-invocation: true` removes the description from the model's listing: the skill runs only when typed, costs no
  listing budget, and cannot be preloaded into a subagent. [cc]

## 3. Description

For a skill with `disable-model-invocation: true` the description is read only by people in the `/` menu: items 1-8 and
the budget below do not apply; say what the skill does in one plain line.

The model decides from the description alone. [bp]'s examples put what first and when second; Claude Code only says "put the
key use case first" because long descriptions are cut at 1,536 characters. [cc] Follow the field evidence below and put the
situations first: in one test that rewrite raised triggering from 2 of 4 to 4 of 4 prompts. [field]

1. Lead with the situations: "Use when…", "Use before…", "Read this before…"; what the skill covers comes last. [field]
2. Use the words users type, including casual and indirect phrasing; add "in any language" if users switch languages. [cc][field]
3. Name the simple cases ("even a simple one") where a small task still needs the skill; the model tends to skip skills for
   tasks it thinks it can do alone. [sc][field]
4. Say when relative to the action: "before giving a number", "before the first step that uses …". [field]
5. Name a neighbouring skill and the boundary, or say both apply. [field]
6. State exclusions once, at the end ("Not for …"). [field]
7. For a skill the model must start on its own, anchor it to a moment in its work ("before finishing a reply to …"); limit
   frequency where repetition would annoy ("at most once per conversation"). [field]
8. Put a first action in the description only if it must happen before the body is read; it costs listing space. [field]
9. No XML tags [bp]; Claude Code shows `<` and `>` escaped, so use `[x]` or `argument-hint`. [cc]

### Length

- Limits: 1,024 characters in the portable spec; in Claude Code the listing cuts `description` plus `when_to_use` at 1,536. [bp][cc]
- The limit is a ceiling, not a target. Keep the description as short as still conveys when to use the skill and what it covers.
  Every character of a model-invoked skill is sent in every session; the listing budget is about 1% of the context window, and when it overflows the
  least-used skills lose their descriptions first. [cc] CJK characters counted double toward that budget in the Claude Code
  2.1.319 source. [field]
- To shorten, cut words that neither trigger the skill nor bound it; test that triggering does not drop (`testing.md`). In one
  test a rewrite that put the situations first triggered on 4 of 4 prompts instead of 2 of 4 and was 65 characters shorter. [field]
- skill-creator asks for 100-200 words and its optimiser enforces 1,024 characters. [sc]

### Voice

- Instructions to the model ("Use before…"), as [sc] and newer official skills write; never "I can help…" or "You can use this…",
  which is what [bp]'s "Always write in third person" warns against.
- Add [sc]'s "pushy" emphasis only where a test shows under-triggering; over-triggering also costs.

## Sources

- https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
- https://code.claude.com/docs/en/skills
- skill-creator, as shipped in claude.ai's built-in skills and the `skill-creator` plugin of `claude-plugins-official` (read 2026-12-02)
