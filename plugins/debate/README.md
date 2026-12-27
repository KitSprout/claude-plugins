# debate

**English** | [繁體中文](README.zh-TW.md)

One skill, `debate`, that runs a subagent debate or a multi-reviewer challenge and brings the result back to the user.

## Install

```
/plugin marketplace add KitSprout/claude-plugins
/plugin install debate@kitsprout
```

## Use

Ask in words, in any language ("have subagents debate this", "debate this plan"), or type the command:

```
/debate:debate [low|medium|high|max] [setting=value ...] <what to debate>
```

Examples: `/debate:debate the storage plan`, `/debate:debate high rounds=1 sides=2 the release checklist`, `/debate:debate low debaters=sonnet`. With no preset named, it runs `medium`; measured runs are in the skill's `references/usage.md`. With no subject, it takes the subject from the conversation: a question left open there is what gets debated, and the report comes back to it. When only a rule or another skill calls for a debate, the session proposes it and waits.

As soon as the agents are started, the session tells you the question, what counts as better, what each side argues and what it takes as given, with the expected minutes and tokens. Correct it while the agents run; it does not wait. It asks before starting in four cases: only you can answer something and another answer would make the run useless; the question was debated before and nothing is new; another session seems to be debating it; one check has already settled it. A way you have settled is not argued again, and a question debated before is taken up only for what is new. After your answer, one more agent checks the written result (0.1-0.3M new tokens in past runs), unless the choice is small and easily undone.

## Presets

| Preset | Use when | sides | rounds | debaters | judge |
|---|---|---|---|---|---|
| `low` | a small or easily undone choice, a second opinion | 2 | 1 | `opus`, effort high | `opus`, effort high |
| `medium` | the default; most design decisions and plans | 3 | 2 | `opus`, effort high | `opus`, effort high |
| `high` | the last check before something costly to redo | 3 | 2 | `opus`, effort high | `fable`, effort high |
| `max` | only when asked; not measured | 4 | 2 | `opus`, effort high | `fable`, effort xhigh |

## Settings

| Setting | Choices |
|---|---|
| `sides` | 2, 3, 4 |
| `rounds` | 1, 2 |
| `debaters` | `opus`, `sonnet`, `fable`, `mixed` |
| `debater-effort` | low, medium, high (default), xhigh, max |
| `judge` | `opus`, `fable` |
| `judge-effort` | high (default), xhigh, max |

Only the first word after the command can be a preset; effort values appear only after `=`. What each setting costs in time and usage, and what it buys, is in the skill.

## Files

- `skills/debate/SKILL.md`: the procedure.
- `skills/debate/references/brief-template.md`: the brief every agent reads, with the form of the agents' reports.
- `skills/debate/references/report.md`: the form of the report to the user.
- `skills/debate/references/settings.md`: what each setting costs and buys, and what to do when a model is barred, refused or fails.
- `skills/debate/references/usage.md`: how to measure time and tokens, past runs, comparisons.
- `skills/debate/references/sources.md`: the research behind the rules, for maintaining the skill.
- `skills/debate/scripts/usage.py`: sums a finished debate's usage from its agents' transcripts (Python 3, standard library).

## Testing

The suite in `evals/` follows [TESTING.md](../../TESTING.md) at the repository root and runs with `claude plugin eval`; the summary of every measurement is committed in `evals/baselines/`.

| Kind | Cases | What they check |
|---|---|---|
| Triggering | `trigger-*` (5), `nearmiss-*` (5) | Whether the skill loads for requests to have subagents debate, argue or challenge each other, and stays unloaded for a single review, one subagent, an essay on both sides, parallel research by several subagents, or a question about debate formats. English only. |
| Quality | `quality-low-debate` | A two-round `low` debate on a small design note, graded without a model: every agent call passes `model` and is never a fork, Explore or Plan, an effort is set on every agent call, round two resumes by `SendMessage`, the agent ids and launch time are saved, the brief holds the start line and the judge's section, the judge rules with labels, the session runs `scripts/usage.py`, and `usage.md` names numbered roles, has a total row (or says "not measured" when a sandbox blocks the transcripts) and no paths. |
| Quality | `quality-open-question` | The user answers an open question with a request for a debate, with their measure named and one direction settled: the brief holds both and what is taken as given, the settled direction is no option, the start message with its minutes and tokens can be seen, the judge names a premise the verdict depends on, the reply comes back to the options and does not open on the session's own earlier advice. |
| Quality | `quality-ask-first`, `quality-repeat-nothing-new` | No agent starts when only the user can say what the thing is for, or when the question was debated before and nothing is new; the session asks. |
| Static | `evals/static-checks.sh` | No model: the typed words sit on the last line of SKILL.md, its size, the brief template holds the judge's section and "Taken as given", `references/report.md` exists and is named, no instruction to add runs to the skill's files, both READMEs exist, `scripts/usage.py` sums a fixture transcript correctly, stops on a missing one and says when it cannot read the folder, no debater effort is called unset, the description's length. |

Run it from `plugins/debate`, once per agent model. The quality cases need `SendMessage` besides TESTING.md's tools; withholding `Agent` and the 1,500 s limit are in the case files.

```
claude plugin eval . --runs 3 --ablation none --scaffold --trust-plugin \
  --allow-tools Write Edit Bash SendMessage -j 4 --judge-model sonnet --no-publish \
  --model <model>
bash evals/static-checks.sh
```

To measure 0.1.0, which has no `evals/`: make a worktree at `f421527`, copy this `evals/` into its `plugins/debate`, run the same command there, pass `summarize.py` `--plugin-version 0.1.0 --plugin-commit f421527`, and run `git status` in the worktree afterwards. In the summary's notes, name the suite commit and mark each failing grader "by design" (0.1.0 has no judge section, start line, evidence files, folder `usage.md` or `usage.py`) or "real gap", as handoff's baselines do.

Results of suite 2 (3 runs per case, Claude Code 2.1.352, 2026-12-27, summaries in `evals/baselines/`):

| Version | Model | Graders passing in every run | Agent cost per run |
|---|---|---|---|
| 0.2.0 | Opus 5.6 | 37 of 44 | $0.43 |
| 0.2.0 | Sonnet 5.6 | 35 of 44 | $0.59 |
| 0.3.0 | Opus 5.6 | 43 of 44 | $0.44 |
| 0.3.0 | Sonnet 5.6 | 43 of 44 | $0.43 |

- **What 0.3.0 improves, on both models:** the user sees the start message (0 of 6 runs with 0.2.0, 6 of 6 with 0.3.0), the brief lists what is taken as given (0 of 6, 6 of 6), and every agent call sets an effort (0 of 12 debates, 12 of 12). The first is a real gap of 0.2.0, which was told to send it too; the other two are new in 0.3.0. When only the user can say what a thing is for, 0.2.0 started a debate in 1 of 3 runs on Opus and 3 of 3 on Sonnet, 0.3.0 in none; with nothing new since the last debate, 0.2.0 started one in 1 of 6, 0.3.0 in none.
- **One regression, on both models:** `quality-low-debate/usage-no-paths`, 6 of 6 runs with 0.2.0, 1 of 6 with 0.3.0. A false alarm in the one run whose files were kept (a further run, Opus): the pattern took the word limits `700/600/900` for a path, and the file held no path. 0.3.0 dropped the example that wrote such limits with spaces. The five measured runs' files were not kept, so for them the cause is inferred. The next suite should ask for a letter in the pattern.
- Triggering is the same in both versions (15 of 15 trigger runs, no near miss, on each model).
- Two `llm` graders of one 0.2.0 run on Sonnet were skipped at the cost ceiling and count as failed; the improvements of `judge-names-premise` and `no-reopened-option` there are not real.
- Limits: three runs per case, made-up subjects, one-round and two-round `low` debates only; the same author wrote the skill and the tests. Three pilot debates on the same close question gave three verdicts: take a `low` verdict on a close choice as advice.

Results of suite 1 (3 runs per case, Claude Code 2.1.332, summaries in `evals/baselines/`):

| Version | Model | Graders passing in every run | Agent cost per run |
|---|---|---|---|
| 0.1.0 | Opus | 18 of 27 | $0.26 |
| 0.1.0 | Sonnet | 18 of 27 | $0.16 |
| 0.2.0 | Opus | 27 of 27 | $0.32 |
| 0.2.0 | Sonnet | 27 of 27 | $0.20 |

0.1.0 fails the nine graders for what it does not have (evidence files, the brief's start line and judge section, a `usage.md` in the debate folder, `usage.py`); `compare.py` reports no regression. Triggering did not separate the versions (15/15 trigger, 0/15 near-miss on both), and it is measured with the Agent tool withheld. Limits: three runs per case, one quality case, the same author wrote the skill and the tests.

