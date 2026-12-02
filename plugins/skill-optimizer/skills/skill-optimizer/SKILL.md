---
name: skill-optimizer
description: Review and improve an existing Claude Code skill against official guidance and measured practice.
disable-model-invocation: true
argument-hint: "<path to the skill folder> [what to improve]"
---

# Skill optimizer

Improve one existing skill. The user decides every item; this skill prepares the decision with checked findings, options evaluated by a fresh subagent, and, only when the user agrees to pay for it, a measurement.

The rules to check against (the subagent reads all three; read one yourself when a step names it or when checking a claim):
- `${CLAUDE_SKILL_DIR}/references/description.md`: name, frontmatter and description.
- `${CLAUDE_SKILL_DIR}/references/body-and-structure.md`: whether a skill is the right tool, the body, size and files.
- `${CLAUDE_SKILL_DIR}/references/testing.md`: static checks, trigger and behaviour tests, test traps, cost.

Track these steps and finish each before the next:
1. Read the target.
2. Static checks.
3. Apply the items the user has already decided, if any.
4. Independent evaluation.
5. Check the findings and let the user decide.
6. Rewrite with the other items the user chose.
7. Measure, only if the user agrees to the cost.
8. Report.

## 1. Read the target

- The target is the folder named in the arguments; with none, ask for it. The rest of the arguments is the user's goal; treat an item as chosen only when the user says they have decided it.
- Read SKILL.md, its references and scripts, and, in a plugin, `plugin.json` and hooks. From `evals/`, read `suite.json`, the latest baseline per model and the list of cases; open cases only as needed.
- Read the repository's own testing and contribution rules (for example `TESTING.md`, `CONTRIBUTING.md`).
- Read its history where there is one (`git log` of the folder, a changelog, earlier measurements) and note recorded decisions and measured regressions, each with its source.
- Find out, from the files or by asking, only what they cannot tell you: where the skill runs (Claude Code only, or also claude.ai or the API) and which models run it.

## 2. Static checks

Run the free checks in `${CLAUDE_SKILL_DIR}/references/testing.md` section 1 and keep the numbers (lines, bytes, description characters) as the baseline.

## 3. Apply already-decided items

Only when step 1 found items the user said they have decided: apply them now, by the rules in step 6, and show the diff with sizes before and after. Where several wordings fit, pick one. Do not ask about these items; after the evaluation, change them again only if the user asks.

## 4. Independent evaluation

Run this step even when step 3 applied items; the evaluation may find more. Tell the subagent which items were applied and that the files show them applied; for those, ask whether the applied version breaks a rule or a recorded decision, not for other wordings.

Start one fresh subagent of type `general-purpose`, with the `model` parameter set explicitly (the session's model family unless the user chose another). Give it:
- the absolute paths of the target's files and of the three reference files above;
- the user's goal and constraints from step 1, in their words;
- the recorded decisions and measured regressions from step 1, as facts with their sources;
- the static-check numbers, taken after step 3's edits (with step 2's beside them when step 3 changed files).

Do not give it your own findings, preferred fixes or the conversation's conclusions; a reviewer handed a hypothesis tends to confirm it.

Ask it to return, in English: each finding with the rule it breaks (reference file and section), the evidence (file and line of the target), and for each finding that matters, at least two ways to fix it, including leaving it, with what each costs and how it could fail. It reads only: no edits, no file writes, no git commands that change anything.

If no subagent can be started, say so, and ask the user whether to evaluate in this session instead, marked as not independent. If they decline, go to step 5 with the static-check results only.

## 5. Check the findings and let the user decide

- Check each factual claim of the subagent at the source before passing it on; drop or correct what does not hold, and say so.
- Flag any option, or any item applied in step 3, that reverses a recorded decision or brings back a measured regression, citing it.
- Merge its findings with the static-check results. Present them grouped by impact, each with its options and your recommendation, and a challenge to that recommendation.
- What only the user can judge (style, what the skill should do) is a question, not a finding.
- A finding against an item applied in step 3 is reported with the option to revert it; do not revert on your own.
- End by asking which of the other items to apply, and stop until the user answers. If step 3 applied items and the user asked for a measurement, give its cost estimate in the same message. With no other items left and no revert to decide, go on to step 7.

## 6. Rewrite

- Apply only the items the user chose. Keep the skill's name and folder.
- The description stays as short as still says when to use the skill and what it covers; its length limit is a ceiling, not a target.
- Show the change as a diff, with sizes before and after.

## 7. Measure

- Propose a measurement when a change can affect triggering or behaviour, or when the repository's rules require one for any change; say which.
- Before any run that calls a model (`claude -p`, `claude plugin eval`), give the estimated cost and wait for a yes (method in `${CLAUDE_SKILL_DIR}/references/testing.md` section 4). A yes covers the estimate it answered; items added since need a new estimate.

## 8. Report

What changed, sizes before and after, what was measured and under which conditions, what remains untested, and any rule in the references that this run showed to be wrong or outdated.

Arguments: $ARGUMENTS
