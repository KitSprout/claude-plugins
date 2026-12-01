# Debate brief: <question in a few words> (<date>)

<The start line, as sent to the user (SKILL.md section 1).> Reports go to `<folder>/`.

## Background
<What this is and where it stands, in a few lines. No recommendation of the author's.>

## The question
<One question. For an option debate: the options, one or two lines each, including doing less and doing nothing. If the user wants a plan as the outcome, say so and give the judge's length limit for it.>

## The user's aim and measures
<The user's own words, each with its source (message date, decision id). What counts as better here, and what is not a reason.>

## Decisions in force
<Quoted, each with its id and where to read it in full. Mark each "fixed" or "open to challenge".>

## Facts
<Each with its source. Numbers, limits and premises without a source are marked "no source".>

## Sources to read
<Paths or links, with the sections that matter; for a file in a repository others are working in, the commit to read it at (`git show <commit>:<path>`). `subject.md` when the subject lived only in the conversation.>

## Scenarios every position must handle
<Three to six, taken from real use.>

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

Round two: each of the others' findings with agree, partly agree or disagree and the evidence; then your own findings as they now stand (kept, changed, withdrawn, and why).

## What the judge delivers
You took no part in the debate. Start with a summary of at most 200 words; return only that summary to the caller. Keep within your word limit by shortening reasons, never by dropping a ruling.
- Verify at the source every fact a ruling rests on, especially where the sides disagree.
- Rule on each distinct finding on its merits, never by counting sides.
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
