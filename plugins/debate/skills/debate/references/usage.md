# Measuring a debate's usage, and past measurements

## How to measure

`scripts/usage.py` does all of this and prints the rows of a debate folder's `usage.md` table (SKILL.md section 8). The steps below are for checking it or for measuring by hand.

The table is `| Role | Model | New tokens | Cache reads |`: one row per role (`side 1`, `side 2`, ..., `judge`) with the model its transcript records, and a `total` row. A role played by more than one agent (resumed, rerun, or fresh in round two) has one row summing them; the line above the table says how many were rerun. That line gives the date, the shape (format, preset, changed settings, sides x rounds, and what drove usage: sources read, checks run, word limits), the start line's expected range and the minutes. Side names, paths and words from the subject stay out, so the figures can be shared on their own.

When the script cannot read the transcripts (a Bash sandbox can block the config folder), write the table with one row per role and "not measured" in the token columns, say why in the line above it, and give each completion notice's figure as what it is: not the agent's total. Send the report, and ask at its end to let the script run outside the sandbox; when it has run, replace the figures.

Claude Code keeps each subagent's transcript as JSONL in the session's project folder: `<config dir>/projects/<project>/<session id>/subagents/agent-<id>.jsonl`, with `agent-<id>.meta.json` beside it naming the agent's description. Agents run by a workflow sit under `subagents/workflows/<run id>/`. Count each assistant message once (by `message.id`):

```
jq -rs '[.[] | select(.type=="assistant" and .message.usage != null)] | group_by(.message.id) | map(.[-1])
  | map(.message.usage) | [ (map((.input_tokens//0)+(.cache_creation_input_tokens//0)+(.output_tokens//0))|add),
                           (map(.cache_read_input_tokens//0)|add) ] | @tsv' agent-<id>.jsonl
```

Without `jq`, do the same in `python3`: read each line as JSON, keep the assistant records that carry `message.usage`, the last one per `message.id` (earlier records of a message can carry a partial output count), and add up the same fields. The first number is new tokens, the second cache reads. `message.model` in the same records shows which model actually ran. Note the time of the first launch (`date`); minutes run from it to the judge's report file.

Find each file by its agent id (`find <config dir>/projects -name 'agent-<id>.jsonl'`) rather than building the path. Measure soon after the judge finishes: Claude Code deletes subagent transcripts after `cleanupPeriodDays`, 30 days by default.

## Past measurements

For the start line, take the range of the row that fits; the ranges hold the middle 80% of the runs, so one run in ten was longer. Go to the upper half when the sides read much source or run programs: usage follows how much each agent reads and how long it thinks, not the length of its report. For a shape without a row, say "not measured" and name the nearest.

One machine, November-December 2026, the models of that time; a guide, not a promise. These rows change only in the plugin's repository; each finished run's figures go to `usage.md` in that debate's folder.

| Runs | Shape | Minutes | New tokens | Cache reads |
|---|---|---|---|---|
| 30, preset `medium`, Opus 5.6 | mostly 3 sides x 2 rounds (resumed), debaters and judge at effort high | 10-34, median 13 | 0.71-1.35M, median 0.93M | 9.5-21.0M, median 14.1M |
| 14, preset `medium`, Opus 5.6 | the same with debaters at effort max, taken over from the session | 25-43, median 34 | 2.07-3.03M, median 2.52M | 33.8-72.2M, median 54.4M |
| 11, preset `medium`, Opus 5.5 | the same with debaters at effort medium | 7-11, median 9 | 0.40-0.65M, median 0.58M | 9.1-16.8M, median 11.9M |
| 19, preset `low`, nearly all Opus 5.5 | 2 sides x 1 round, debaters at effort high to max, judge at effort high; on Opus 5.6 expect more (not measured) | 8-19, median 11 (16 runs with a recorded time) | 0.27-0.58M, median 0.40M | 5.0-17.0M, median 7.4M |
| three text-only debates | 2-3 sides, 1 round, judge; no source reading | not recorded | 0.13-0.32M | 0.4-4.1M |
| one review, preset `high` | 3 sides x 2 rounds, debaters at effort high, `fable` judge at effort high | 72, including one reviewer rerun; judge 7 | 1.04M | 12.6M |
| one option debate on a build plan | 2 sides x 2 rounds, every role on `fable`, the judge wrote a plan and an 80-row register | judge alone 51 | 3.34M | 97.5M |

Two of the longest runs took 78 and 131 minutes: the sides built and tested programs. One fresh agent checking rulings or an applied text (SKILL.md section 7, item 4) used 0.11-0.32M new tokens in seven cases.

## Comparisons

| Date | What | Result |
|---|---|---|
| 2026-11-17 | Round one of the skill review run twice on the same brief: three `opus` reviewers and three `sonnet` reviewers, both at effort high; a `fable` evaluator compared the two sets blind | Time: `sonnet` 3.3 min, `opus` 4.6 min (slowest reviewer). Usage: `sonnet` 0.39M new and 2.7M cache reads, `opus` 0.45M and 5.3M. Results: of nine serious problems, six were found by both sets, one only by `sonnet`, two only by `opus`; `opus` had no wrong claim, exact numbers and deeper replays of past debates; `sonnet` had more findings in all and one wrong claim. Two sets are twice the reviewers, so their union is not proof of the value of mixing models. Not adopted in presets: results were not better. |
| 2026-12-27 | Round one of two finished reviews of plans run again at the other effort: three `opus` reviewers at max and three at high on each subject, the same prompts; one `opus` reader graded the twelve reports blind | Usage: high 0.92M new tokens, max 3.92M (2.5 and 6.4 times; the reviewers at max ran the program under review). Results: 59 weighty findings at high, 60 at max, none wrong outright; each side had 11 or 12 that the other lacked. The reader slightly preferred max on three lenses, all on the subject where it planted faults and ran them, high on one, and called two equal. Limits: one run each, first rounds only, one reader. Adopted: high is the default. |
| pending | Run only when the user asks: rerun one finished debate's judge outside the presets at effort medium, with the same inputs; compare rulings, minutes and tokens | not yet run |
