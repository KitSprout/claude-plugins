---
name: skill-optimizer
description: Review and improve an existing Claude Code skill against current official guidance and measured practice. Runs only when typed.
disable-model-invocation: true
argument-hint: "<path to the skill folder> [what to improve]"
---

# Skill optimizer

Improve one existing skill. The user decides every change; this skill prepares the decision with checked findings, options evaluated by a fresh subagent, and, only when the user agrees to pay for them, measurements.

The rules to check against:
- `${CLAUDE_SKILL_DIR}/references/description.md`: name, frontmatter and description.
- `${CLAUDE_SKILL_DIR}/references/body-and-structure.md`: whether a skill is the right tool, the body, size and files.
- `${CLAUDE_SKILL_DIR}/references/testing.md`: static checks, trigger and behaviour tests, test traps, cost.

Track these steps and finish each before the next:
1. Read the target.
2. Static checks.
3. Independent evaluation.
4. Check the findings and let the user decide.
5. Rewrite.
6. Measure, only if the user agrees to the cost.
7. Report.

## 1. Read the target

- The target is the folder named in the arguments; with none, ask for it. Read SKILL.md, its references and scripts, and, in a plugin, `plugin.json` and hooks. From `evals/`, read `suite.json`, the latest baseline per model and the list of cases; open cases only as needed.
- Read its history where there is one (`git log` of the folder, a changelog, earlier measurements) and note recorded decisions and measured regressions, each with its source.
- Find out, from the files or by asking, only what they cannot tell you: what the user wants improved, where the skill runs (Claude Code only, or also claude.ai or the API), and which models run it.

## 2. Static checks

Run the free checks in `testing.md` section 1 and keep the numbers (lines, bytes, description characters) as the baseline.

## 3. Independent evaluation

Start one fresh subagent of type `general-purpose`, with the `model` parameter set explicitly (the session's model family unless the user chose another). Give it:
- the absolute paths of the target's files and of the three reference files above;
- the user's goal and constraints from step 1, in their words;
- the recorded decisions and measured regressions from step 1, as facts with their sources;
- the static-check numbers.

Do not give it your own findings, preferred fixes or the conversation's conclusions; a reviewer handed a hypothesis tends to confirm it.

Ask it to return, in English: each finding with the rule it breaks (reference file and section), the evidence (file and line of the target), and for each finding that matters, at least two ways to fix it, including leaving it, with what each costs and how it could fail. It reads only: no edits, no file writes, no git commands that change anything.

## 4. Check the findings and let the user decide

- Check each factual claim of the subagent at the source before passing it on; drop or correct what does not hold, and say so.
- Flag any option that reverses a recorded decision or brings back a measured regression, citing it.
- Merge its findings with the static-check results. Present them grouped by impact, each with its options and your recommendation, and a challenge to that recommendation.
- Changes that only the user can judge (style, what the skill should do) are questions, not findings.

## 5. Rewrite

- Apply only the items the user chose. Keep the skill's name and folder.
- The description stays as short as still says when to use the skill and what it covers; its length limit is a ceiling, not a target.
- Show the change as a diff, with sizes before and after.

## 6. Measure

- Propose a measurement only when a change can affect triggering or behaviour; a wording change with no behavioural claim does not need one.
- Before any test run that calls a model (`claude -p`, `claude plugin eval`), give the estimated cost and wait for a yes (method in `testing.md` section 4).
- Compare against the previous version on the same prompts and models, and record the conditions.

## 7. Report

What changed, sizes before and after, what was measured and under which conditions, what remains untested, and any rule in the references that this run showed to be wrong or outdated.

Arguments: $ARGUMENTS
