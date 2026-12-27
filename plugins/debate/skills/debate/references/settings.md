# Settings: what each one costs and buys, and what to do when a model is refused

Read this when the user changes a setting, picks a model, or a model is barred, refused or fails. SKILL.md section 3 lists the settings and their choices.

## What each setting costs and buys

| Setting | Choices | Time | Usage | Result |
|---|---|---|---|---|
| `sides` | 2, 3, 4 | little change (sides run in parallel) | about one more debater's share per side, plus more reading for round two and the judge (inferred) | one more independent view, the main source of a debate's gain |
| `rounds` | 1, 2 | round 2 takes about as long again (inferred) | with resumed agents round 2 was 28% of a run's new tokens, round 1 57%, the judge 16% (58 runs); nearly as much again as round 1 with fresh agents. Resume soon: an agent left waiting for more than about five minutes has its whole context written again | round 2: each side checks the others' findings at the source, and most sides withdraw or change something; one round has no mutual check |
| `debaters` | `opus`, `sonnet`, `fable`, `mixed` (sides alternate `opus`, `sonnet`, ...) | `sonnet` is faster | `sonnet` costs less | `sonnet` was less precise in one comparison; `mixed` not measured |
| `debater-effort` | low, medium, high (default), xhigh, max | higher is slower: at the session's max a run took a median of 34 minutes, at high 13 | at max a median of 2.52M new tokens (14 runs), at high 0.93M (30 runs); same model, different subjects | max found no more than high in one comparison (`usage.md`); its evidence was better where the reviewers ran the program |
| `judge` | `opus`, `fable` | `fable` is slower | `fable` costs more per agent | a model other than the debaters' may side less with them (inferred: shown for judges from other model families, not for two models of one vendor) |
| `judge-effort` | high (default), xhigh, max | higher is slower | higher thinks more | not measured |

- A preset adopts `sonnet` only when comparisons show it helps time, usage and results together; one blind comparison so far (`usage.md`) did not. When the user picks `sonnet` or `mixed`, say so in the start message.
- What either effort setting does to the final rulings is not measured. Pass the debaters' effort on every call: left out, it normally follows the session's, so a session at max makes every debater run at max.

## When a model is barred, refused or fails

- The user's standing rules bar a preset's model: use the best model they allow, for a judge in `fable`'s place at effort xhigh (high if xhigh is refused), and say so in the start message.
- The judge's `fable` call is refused, errors, or fails partway: rerun it once with the same inputs on `opus` at effort xhigh (high if xhigh is refused); if `opus` is refused too, stop and ask. Say so in the result. Check the allowance beforehand only where the platform shows it.
- A `fable` debater the user set is refused: rerun it on `opus` and say so.
- `opus` is refused for the debaters: if the session is not on the top tier, omit `model` and say so; if it is, stop and ask.
