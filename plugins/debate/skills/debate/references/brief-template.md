# Debate brief: <question in a few words> (<date>)

<The start line, the same as in the start message (SKILL.md section 1).> Reports go to `<folder>/`.

## Background
<What this is and where it stands, in a few lines. No recommendation of the author's.>

## The question
<One question, and what stays out of it. On a repeat: what the last ruling was and what is new since. For an option debate: the options, one or two lines each, among them the one that would serve longest, and doing less or nothing unless the user has ruled it out. If the user wants a plan as the outcome, say so and give the judge's length limit for it.>

## The user's aim and measures
<The user's own words, each with its source (message date, decision id). What counts as better here, and what is not a reason. Unless the user says otherwise, the size of a change is told as a fact and decides only between options that serve the aim about equally; running cost and upkeep are ordinary drawbacks.>

## Decisions in force
<Quoted, each with its id and where to read it in full. Mark each "fixed" or "open to challenge" (SKILL.md section 4). Evidence against a fixed one is reported as a note, not argued as an option.>

## Facts
<Each with its source. Numbers, limits and premises without a source are marked "no source".>

## Taken as given
<What the user did not say, and what nobody has looked at. One line each; any side may attack them.
- Not from the user: every requirement, limit, scenario, measure, ruled-out option or reading of their words that is the author's.
- Not looked at: what the answer depends on that nobody has opened, run, measured or asked (real notes, records, the running thing), and whether agents may. If a cheap look could change the answer, look before launch.>

## Sources to read
<Paths or links, with the sections that matter; for a file in a repository others are working in, the commit to read it at (`git show <commit>:<path>`). `subject.md` when the subject lived only in the conversation.>

## Scenarios every position must handle
<Three to six, taken from real use; one that is made up is also listed under "Taken as given".>

## Rules for every agent
- Read-only everywhere except your own report file at the path your prompt gives and the folder `evidence/<your role>/` beside it, for fetched pages and throwaway tests (scratch repositories, temporary files). Run `git init` in a scratch repository before any other git command there, and delete its `.git` before you finish: the folder may sit inside the user's repository. Change nothing else, push nothing, send no message to other sessions.
- In round one, do not read the other reports in the report folder, nor `author-position.md`; round two hands you what you may read.
- These commands would prompt the user and must never be run; if a step needs one, skip it and report it: <the commands that prompt on this machine, written out>.
- Tools that are missing or differ here: <for example no python3, `grep` is a wrapper>.
- <If paths must be left out:> Do not open, search or list anything under <paths>. Git quotes non-ASCII names by default, so give it `-c core.quotepath=off` before matching names. In the checkout, let git exclude them: `git -c core.quotepath=off ls-files -- . ':(exclude)<folder>'`. At a commit, where `git ls-tree` refuses `:(exclude)`, filter its listing: `git -c core.quotepath=off ls-tree -r --name-only <commit> | grep -v '^<folder>/'`.
- Name the source of every claim (file and line, decision, command output) or mark it inferred. A failed command is missing evidence, not evidence against.
- Never read or print secrets. Write in <language>.

## What each report delivers
Start with a summary of at most 200 words; return only that summary to the caller. Draft within the word limit below; if over, cut the least serious findings whole, check once with `wc -w`, and stop.

Round one: numbered findings, most serious first. For each: what is wrong, its source, a concrete scenario, the change you propose, and how sure you are (high, medium, low). Then what you checked and found sound, and what you could not check.

Round two: each of the others' findings with agree, partly agree or disagree and the evidence; then your own findings as they now stand (kept, changed, withdrawn, and why); then what every side missed.

## What the judge delivers
You took no part in the debate. Start with a summary of at most 200 words; return only that summary to the caller. Keep within your word limit by shortening reasons, never by dropping a ruling.
- Verify at the source every fact a ruling rests on, especially where the sides disagree.
- Rule on each distinct finding on its merits, never by counting sides.
- Name in the summary the line of "Taken as given" on which the verdict depends most, and what wins if it is wrong.
- A position that first appears in round two is one new proposal, however many sides share it: run it, or replay every scenario on it, and state its strongest objection.
- Where a side says that a point needs the user, rule USER'S QUESTION, or quote the words of the user's that settle it. A point told as following from a decision names that decision.
- Before you finish, play every scenario through with all your rulings applied together, and correct those that clash.
- Use FIX (which text changes, and how), AUTHOR'S POINT (a gap the author closes without a new decision), USER'S QUESTION (one sentence, its options, a recommendation), DEFER (with its trigger) and REJECT (why). <Option debate: give a verdict with your confidence.> <When the user wants a plan: write it as rulings, within your word limit.>
- Call a point refuted only with an argument or a check that can be repeated.
- Before cutting a part, state the strongest case for keeping it; never soften a ruling to spare the subject.
- Mark anything you add that nobody debated as "judge's addition, not debated".
- End with objections still unresolved, numbers still without a source, conflicts with the user's earlier decisions, and what you could not check. Finding no defect is not proof there is none.

| Output | Words, at most |
|---|---|
| Round one | <1,200> |
| Round two | <1,000> |
| Judge | <1,600> |
