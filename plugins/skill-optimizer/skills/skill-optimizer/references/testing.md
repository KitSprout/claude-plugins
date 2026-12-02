# Testing a skill

Same tags and date as `description.md`.

## 1. Static checks (free)

- `claude plugin validate` on the plugin or skills folder.
- Name rules and description length (`description.md`), with `when_to_use` counted in.
- SKILL.md lines and bytes (under 500 lines, about 5,000 tokens); every file SKILL.md names exists; references one level deep;
  a table of contents in reference files over 100 lines.
- A plugin's own checks, if it has them (for example `evals/static-checks.sh`), and its regex grader self-tests.

## 2. Trigger tests (paid)

Not needed for a skill with `disable-model-invocation: true`.

- About 10 to 20 prompts: half that should load the skill, written the way users ask (casual, indirect, simple-looking); half
  near misses that share its words but need something else. Obviously unrelated negatives test nothing. [sc][field]
- Keep some should-trigger prompts out of sight while rewriting; they show whether the change generalises. [sc]
- Run each prompt 2 or 3 times in a fresh non-interactive session started in a real project folder, so CLAUDE.md and skills load
  as usual; `--no-session-persistence` keeps runs out of history. [field]
- Count a run as triggered when it holds a `Skill` call for the skill at any point. For a plugin, use `claude plugin eval` with a
  `tool_used` grader on `Skill` whose `input_match` names the skill, and run trigger cases with `--ablation none`: against the
  no-plugin baseline `Skill` graders are not scored, and the baseline doubles the runs. [cc]
- skill-creator's description optimiser is a different method: it installs the candidate as a temporary command file, counts
  only a first tool call, and enforces 1,024 characters. A copy of the real skill already installed can compete with it. Read
  its scores with that in mind. [sc]
- Compare the old and new description in two identical copies of the project, on the same prompts. [field]
- Test runs raise the machine's usage count for the skill, which decides which descriptions survive a full listing. [field]

## 3. Behaviour tests (paid)

- First run the task without the skill to see what is missing; write the cases before writing much text. [bp]
- At least three cases; always a baseline: no skill for a new skill, the previous version for a change. [bp][sc][cc]
- Test on every model the skill will run on. A rewrite that was equal on a large model once dropped a required behaviour from
  3 of 3 runs to 0 of 3 on a small one. [bp][field]
- Prefer deterministic graders (regex, `tool_used`, `file_exists`). An `llm` grader should judge the output file: the trace judge
  sees only the first and last 12 messages. Show each new grader failing once on a known-bad output. [cc][field]
- Read transcripts, not only outputs; remove text that makes the model waste turns. [sc][bp]
- For "is the new version really better?", a blind A/B comparison by a judge that does not know which is which. [sc]

## 4. Traps and cost

Traps seen in practice [field] unless tagged:
- Runs started inside a temporary session folder may not load that folder's CLAUDE.md; start them in a normal project folder.
- `claude -p` uses the configured default model; name the model with `--model`.
- On macOS the `claude plugin eval` sandbox cannot run the `/usr/bin/git` shim, so git-dependent results silently fail; check
  that tools the case needs actually ran.
- A grader that reads only file paths cannot detect what a file contains; a leak check built that way never fails.
- A subagent runs on the call's `model`, else its definition's, else `CLAUDE_CODE_SUBAGENT_MODEL`, else the session's model. [cc]
- Pin briefs and test sources to a commit; a branch that changes during the run changes the test.

Cost:
- Before any test run that calls a model, give the estimate and wait for a yes. Estimate from the last recorded run of the same suite:
  sum each case's agent and judge cost for each model (plugin-eval summaries record totals over all runs), scale if the run count
  differs; or from a one-run pilot of a few cases with `--max-cost-usd`.
- Orders of magnitude seen: a short `-p` trigger run on claude-sonnet-5-5 about 0.07 USD (2026-12); skill-creator's full description loop up to 360 runs; in quality
  suites the `llm` judge was about 90% of the cost.
- Record the conditions of every measurement (skill version and commit, suite, model, judge, Claude Code version, runs) and
  compare only runs whose suite and model match.

## Sources

- https://code.claude.com/docs/en/plugin-evals
- https://code.claude.com/docs/en/skills
- https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
