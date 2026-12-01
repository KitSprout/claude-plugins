# Settings: what each one costs and buys, and what to do when a model is refused

Read this when the user changes a setting, picks a model, or a model call is refused or fails. SKILL.md section 3 lists the settings and their choices.

## What each setting costs and buys

| Setting | Choices | Time | Usage | Result |
|---|---|---|---|---|
| `sides` | 2, 3, 4 | little change (sides run in parallel) | about one more debater's share per side, plus more reading for round two and the judge (inferred) | one more independent view, the main source of a debate's gain |
| `rounds` | 1, 2 | round 2 takes about as long again (inferred) | nearly as much again with fresh agents, less when the same agents are resumed | round 2: each side checks the others' findings at the source |
| `debaters` | `opus`, `sonnet`, `fable`, `mixed` (sides alternate `opus`, `sonnet`, ...) | `sonnet` is faster | `sonnet` costs less | `sonnet` was less precise in one comparison; `mixed` not measured |
| `debater-effort` | unset (default), low, medium, high, xhigh | higher is slower | higher thinks more | not measured |
| `judge` | `opus`, `fable` | `fable` is slower | `fable` costs more per agent | a model other than the debaters' may side less with them (inferred: shown for judges from other model families, not for two models of one vendor) |
| `judge-effort` | high (default), xhigh, max | higher is slower | higher thinks more | not measured |

- A preset adopts `sonnet` only when comparisons show it helps time, usage and results together; one blind comparison so far (`usage.md`) did not. When the user picks `sonnet` or `mixed`, say so in the start line.
- Neither effort setting's effect is measured (`usage.md`).

## When a model is refused or fails

- The judge's `fable` call is refused, errors, or fails partway: rerun it once with the same inputs on `opus` at effort xhigh (high if xhigh is refused); if `opus` is refused too, stop and ask. Say so in the result. Check the allowance beforehand only where the platform shows it.
- A `fable` debater the user set is refused: rerun it on `opus` and say so.
- `opus` is refused for the debaters: if the session is not on the top tier, omit `model` and say so; if it is, stop and ask.
