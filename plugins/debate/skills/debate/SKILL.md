---
name: debate
description: Use whenever the user asks subagents to debate, argue, challenge each other, or review and debate something, in any language (for example "have the subagents debate this", "review it and argue it out"), even as a one-line request, or types /debate:debate. Runs a subagent debate or multi-reviewer challenge on a design, plan, specification or decision at a preset (low, medium, high, max) with adjustable settings, and brings the result back to the user. When only a rule or another skill calls for a debate, load this skill to propose it, and wait. Not for a single independent review by one subagent.
argument-hint: "[low|medium|high|max] [setting=value ...] <what to debate>"
---

# Debate

A debate finds what the author of a design missed and settles disputed points with evidence before the user decides. Its value comes from independent first reports and from checking claims at the source; arguing back and forth adds little by itself. The user decides; the debate prepares the decision.

Typing the command or asking for a debate in words is the user's yes. When only a rule or another skill calls for a debate, propose it with its preset, minutes and tokens, and wait.

Track these steps and finish each before the next (a todo list where the platform has one):
1. Read the request and ask what must be asked (section 1).
2. Write the brief from the template, the judge's section included (section 4).
3. Launch round one, save each agent's id and the launch time (section 5), and end the turn with the start message (section 1).
4. Round two by resuming the same agents, when `rounds=2` (section 5).
5. The judge, then check its citations and record unresolved objections (sections 5 and 6; section 7, items 1-2).
6. Measure and write `usage.md` (section 8), then report (section 7, item 3).
7. Stays open until the user has answered: have the written result checked (section 7, item 4).

## 1. Read the request

- Read the words typed after the command this way:
  - only the first word can be the preset (`low`, `medium`, `high`, `max`);
  - a `key=value` word with a known key (section 3) is a setting wherever it stands; a repeated key takes its last value;
  - an unknown key or a value outside its choices is named in the start message and ignored;
  - the rest is the subject. When it is missing or unclear, take it from the conversation and say how you read it.
- When the user asked in words instead, read their message, not the words shown at the end of this skill: take a preset only when they name it as one ("use high", "at low"), and a setting only when they give its value ("two sides", "one round"). The rest is the subject or context.
- When your last message left a question open, the request is the reply to it: that question, with its options, is the subject, and the report comes back to it. If it asked for a yes to start or publish something, the subject is what the yes would set going.
- Look in the topic's notes (the project's docs, decision records, earlier debate folders) for earlier rulings and decisions on the question, and for a debate still running on it. If there are any, name the last ruling and what is new since (a decision, a fact, a text), and debate only that and what was left open. If nothing is new, say so, repeat that ruling's recommendation and ask before you start; if another session seems to be debating it (a brief without a `judge.md` that is not yours), say so and ask whether to wait for it, finish it (section 5) or start anyway.
- When only the user can answer something (what it is for, who uses it) and another answer would make the run useless, ask that first, alone, with an example for each answer, and wait, even if it stood among your last questions. If they then ask for the debate again, the likely answers become scenarios. When only a part hangs on it, or the user has said that nobody will answer, go on and mark your reading as unconfirmed.
- With no preset named, use `medium`; for a small, easily undone question name `low` and its range in the start message. Never use `max` unless the user names it.
- When one objective check could settle the question (a test, reading the code, counting real data), run it if it is cheap and read-only. If it settles the question, say so and ask whether to still debate; otherwise go on.
- Choose the format (section 2). Once round one is launched, end the turn with the start message as your reply, in the user's language; the brief, and text between tool calls, may never reach them:
  - at most five short lines: the question; what counts as better; what each side argues or looks for; what you take as given that they did not say; what nobody will read;
  - the start line, also the brief's header: `Debate: <format>, preset <p> (<changed settings>), <n> sides x <r> rounds; debaters <model> at <effort>, judge <model> at <effort>; expected <a-b> minutes, <x-y>M new tokens; folder <path>.` Take the range from `references/usage.md`;
  - one line for what applies: how the request was read, words ignored, an earlier ruling and what is new since, an option or lens without a side, a model replaced, whatever else this skill says to name there; and a request not to stop the session meanwhile (Ctrl+C or a Stop from another device can stop background agents).
- Go on when the agents report, without waiting for an answer. A correction that comes while agents run goes into the brief and to every agent still to report; start over only when the question changes. A changed preset or setting applies to what has not started (for `low`: no round two); when it can only apply by starting again, say so and ask.

## 2. Format

| Need | Format | Sides |
|---|---|---|
| Find problems in a design, plan, specification or skill before it is built or installed | review | one reviewer per lens; usual lenses: consistency and usability; fit for long use and later needs, with what can be left out; failure in real use |
| Choose between options | option | one advocate per option, plus a challenger for the strongest option nobody holds (doing less, or lasting longer) |
| A plan reviewed two or three times and still being patched | option | two: build it as it stands, or change it first |

When the user wants a plan as the outcome, the brief says so and the judge writes the plan as rulings, within a length the brief sets. A side is any debater: a reviewer in a review, an advocate or challenger in an option debate.

## 3. Presets and settings

### Presets

| Preset | Use when | sides (at most) | rounds | debaters | judge | judge-effort |
|---|---|---|---|---|---|---|
| `low` | a small or easily undone choice, a process question, a second opinion on one point | 2 | 1 | `opus` | `opus` | high |
| `medium` | the default; most design decisions and plans | 3 | 2 | `opus` | `opus` | high |
| `high` | the last check before something costly to redo: a build stage, an install on every machine, a data migration | 3 | 2 | `opus` | `fable` | high |
| `max` | only when the user asks for it; not measured | 4 | 2 | `opus` | `fable` | xhigh |

### Settings

Any setting can be changed after the preset, for example `/debate:debate medium rounds=1 <subject>`, `high sides=2`, `low debaters=sonnet`. Effort values appear only after `=`; a bare `low`, `medium`, `high` or `max` is the preset only as the first word. Settings: `sides` (2, 3, 4), `rounds` (1, 2), `debaters` (`opus`, `sonnet`, `fable`, `mixed`), `debater-effort` (low, medium, high, xhigh, max; high unless changed), `judge` (`opus`, `fable`), `judge-effort` (high, xhigh, max). When the user changes one, read `references/settings.md` for what it costs and buys.

- `sides` is a maximum. Options come before the challenger; name in the start message any option or lens left without a side.
- Pass `model` on every agent call, as an alias (`opus`, `sonnet`, `fable`): without it a subagent normally runs on the session's model.
- Pass `effort` on every agent call: `debater-effort` for the debaters, `judge-effort` for the judge and the checking agent (section 7, item 4). Left out, it normally follows the session's. When a mistake would be costly and a claim can only be settled by running something, say in the start message that `debater-effort=max` is there.
- When a model is refused or fails, or the user's rules bar it, follow `references/settings.md`.

## 4. The brief

Write one brief file from `references/brief-template.md`. It decides the quality of the run, so check before launch:

- the user's aim and measures in their own words, each with its source: search their standing words on what counts as better, not only this request, and quote those that pull the other way too;
- decisions in force quoted at their source, each marked fixed or open to challenge. Whether to go a way the user has chosen is fixed until they say outright that it is open again (your reading of a remark is not that); evidence against it is told in the report, not made an option. How to go it can be open;
- every number and limit with its source, or marked "no source"; every premise, limit or scenario that is yours and not the user's under "Taken as given";
- scenarios from real use that every position must handle; open a sample of the real material (notes, messages, records) before launch, or list it as not looked at;
- no recommendation or reasoning of the author's in round one; it enters round two, as `author-position.md`, as one more position to check;
- the rules for agents written out in the brief: read-only except their own report file and `evidence/<role>/` for fetched pages and throwaway tests, the commands that would prompt the user (skip and report), tools that are missing. Do not point at per-machine files that may not exist, and do not copy permission settings into the brief.

If the subject so far lives only in the conversation, write it to `subject.md` beside the brief. For a large question, one subagent re-examining the requirements before launch has overturned a premise early.

## 5. Running it

Each agent's prompt holds the brief's path, its role and lens or position, the round, its report path, its length limit, "do not read the other reports in this folder until round two gives them to you" (round-one debaters only), and "return only the report's summary". Launch every agent as a new `general-purpose` agent in Claude Code: not a fork, which shares the session's model and conversation, and not Explore or Plan, which cannot write a report and can finish without an id to resume. Keep each debater's agent id from its launch result; round two resumes it by sending it a message with that id (in Claude Code, the `SendMessage` tool with `to` set to the id; when it is listed only by name as a deferred tool, load it with ToolSearch first). An agent the user stopped may refuse the message; then use the fresh-agent route in step 2. Write each agent's role and id to `evidence/agents.txt` as it launches, and the first launch's `date` to `evidence/start-time.txt`, so the run can still be measured after a compaction or from another session.

1. **Round one.** All debaters at once, in the background, each blind to the others. Then the start message, with its minutes and tokens, ends the turn.
2. **Round two** (when `rounds=2`). Resume each debater with the paths of the others' reports and of `author-position.md` when there is one; when one cannot be resumed, give a fresh agent its predecessor's report as its own position. For each of the others' findings it checks the source and says agree, partly agree or disagree, with the evidence, stating a rejected point in its strongest form first; then it keeps, changes or withdraws its own, and names what every side missed. The aim is to verify, not to persuade or agree.
3. **Judge.** A fresh agent that took no part, given the paths of the brief, the subject, `author-position.md` when there is one, and every report.

- Every report names the source of each claim or marks it inferred. Unsourced findings are dropped. A failed command is missing evidence, not evidence against.
- When agents stop (an interruption, an error, nothing returned): check which report files exist. Resume each agent whose report is missing by its id; if the message is refused or nothing returns, rerun it fresh once, asking the user first where their rules or the platform require a yes to relaunch. If one is still missing, name the missing role in the result.

## 6. The judge

The judge reads only the brief, the subject and the reports, so its duties stand in the brief: fill in "What the judge delivers" of `references/brief-template.md` and give it nothing else to rule by.

## 7. After the judge

1. Check the citations the verdict rests on yourself, at the source, and say how many held. This does not test the rulings; item 4 does.
2. Record unresolved objections where the topic's pending work is kept; with no such place, keep them in `unresolved.md` in the debate folder and name it. Either way, list them in the result.
3. Write `usage.md` (section 8), then report in the form of `references/report.md`; read it now.
4. A debate approves its rulings one by one: not how they work together, nor the user's later answers, nor the text written from them. When the user has answered and the rulings are written into the text, and before anything is built, installed or published from it, have one fresh agent that took no part, read-only, on the judge's model and effort, read the text, the rulings and everything the user said since the launch, quoted in its prompt. It plays the brief's scenarios through with all of it together and names what is wrong, contradictory, missing or added. Correct what follows from the rulings and list it; the rest goes to the user. A small, easily undone choice needs no check. If none ran, say so. Suggest a `low` debate only for new design.

## 8. Time and usage

- Minutes run from the first launch to the judge's report; new tokens (input, cache write, output) and cache reads are kept apart.
- Run `python3 "${CLAUDE_SKILL_DIR}/scripts/usage.py" "side 1=<id>" "side 2=<id>" judge=<id>` with the ids in `evidence/agents.txt`, several for one role comma-separated. Put its table in the debate folder's `usage.md` under one line: date, shape, expected range, minutes, reruns; no paths and no words from the subject. If it cannot read the transcripts, do not hold up the report: write the table with one row per role and "not measured" in the token columns, the reason in the line above, and ask at the end of the report to let it run outside the sandbox. For any other failure follow `references/usage.md`.
- Never add a run to this skill's files: an update replaces them.

## 9. Files

One folder per debate beside the topic's notes; when there are none, the session's scratch folder, named in the start line. Debate folders can hold quotes from private material, so keep them out of anything published unless the user says otherwise. Files: `brief.md`, `subject.md` when needed, `author-position.md` when the author has one (round two only), one report per agent and round (`<lens or side>-<round>.md`), `judge.md`, `usage.md` (section 8), `unresolved.md` when the topic has no place for pending work, and `evidence/` for command output that a claim rests on, the agent ids, the launch time, and each agent's `evidence/<role>/`.

`references/sources.md` is for maintaining this skill, not for running a debate.

Words typed after the command, if any: `$ARGUMENTS`
