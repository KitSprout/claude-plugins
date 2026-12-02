# skill-optimizer

**English** | [繁體中文](README.zh-TW.md)

One skill, `skill-optimizer`, that reviews and improves an existing Claude Code skill against current official guidance and measured practice. It runs only when you type it.

## Install

```
/plugin marketplace add KitSprout/claude-plugins
/plugin install skill-optimizer@kitsprout
```

## Use

```
/skill-optimizer:skill-optimizer <path to the skill folder> [what to improve]
```

Example: `/skill-optimizer:skill-optimizer plugins/debate/skills/debate shorter description`.

The skill has `disable-model-invocation: true`: Claude never starts it on its own, and its description takes no space in the skill listing.

## What it does

1. Reads the target skill's files and history, noting recorded decisions and measured regressions.
2. Runs free static checks: `claude plugin validate`, name and description rules, sizes.
3. Applies at once any change you say you have already decided, and shows the diff with sizes before and after.
4. Hands the evaluation to one fresh subagent that gets the target's files and the rules, not the session's conclusions, and returns findings, with at least two options for each one that matters.
5. Checks the subagent's claims at the source and puts findings, options and a recommendation to you, then stops until you choose, if anything is left to choose. A finding against a change applied in step 3 comes with the option to revert it. If no subagent can be started, it says so and asks before evaluating in the session, marked as not independent.
6. Applies the other items you chose and shows the diff with sizes before and after.
7. Proposes trigger or behaviour tests when a change can affect them or the repository's rules require them, and runs them only after giving an estimated cost and getting your yes.
8. Reports what changed, sizes, what was measured and what remains untested.

The eval suite (`evals/`) checks the steps' outcomes with deterministic graders; it does not judge the quality of the findings or of the check at the source.

## The rules

The rules live in `skills/skill-optimizer/references/`, each tagged with its source:

| File | Covers |
|---|---|
| `description.md` | name, frontmatter, description (situations first, length as a ceiling, voice) |
| `body-and-structure.md` | whether a skill fits, the body, size, reference files, compaction |
| `testing.md` | static checks, trigger and behaviour tests, traps seen in practice, cost |

Sources: Anthropic's skill authoring best practices, the Claude Code docs on skills, subagents and plugin evals, Anthropic's skill-creator, and observations from optimising the `handoff` and `debate` plugins. Where sources disagree, the file says which rule it follows and why. Checked against Claude Code 2.1.332 on 2026-12-02.

## Relation to skill-creator

skill-creator creates skills and runs its own eval and description loops. This plugin follows the Claude Code docs where they differ from it: description length up to 1,536 characters in Claude Code (as a ceiling), Claude Code frontmatter fields allowed, triggering counted on any `Skill` call, and short rules instead of long explanations. You can still use skill-creator's scripts for a measurement; `testing.md` notes how their scores differ.

## License

MIT, see [LICENSE](LICENSE).
