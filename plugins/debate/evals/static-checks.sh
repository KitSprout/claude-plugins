#!/bin/bash
# Checks that need no model: where the typed words sit, what the brief
# template must hold, and how much context the skill costs.
# Usage: static-checks.sh [plugin dir]
p="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
skill="$p/skills/debate/SKILL.md"
tmpl="$p/skills/debate/references/brief-template.md"
fail=0
n=$(grep -c '\$ARGUMENTS' "$skill")
last=$(grep -v '^[[:space:]]*$' "$skill" | tail -1)
case "$last" in *'$ARGUMENTS'*) [ "$n" = 1 ] && echo "PASS \$ARGUMENTS appears once, on the last line" || { echo "FAIL \$ARGUMENTS appears $n times"; fail=1; };;
  *) echo "FAIL \$ARGUMENTS is not on the last line"; fail=1;; esac
grep -q '^## What the judge delivers' "$tmpl" && echo "PASS the brief template holds the judge's section" || { echo "FAIL no judge section in the brief template"; fail=1; }
grep -q '^## Taken as given' "$tmpl" && echo "PASS the brief template holds 'Taken as given'" || { echo "FAIL no 'Taken as given' in the brief template"; fail=1; }
[ -f "$p/skills/debate/references/report.md" ] && grep -qF 'references/report.md' "$skill" && echo "PASS SKILL.md names references/report.md, which exists" || { echo "FAIL references/report.md is missing or not named"; fail=1; }
b=$(wc -c <"$skill" | tr -d ' '); [ "$b" -le 15500 ] && echo "PASS SKILL.md is $b bytes (at most 15,500, so that all of it is kept after a compaction)" || { echo "FAIL SKILL.md is $b bytes"; fail=1; }
grep -qE 'unset \(default\)|debater effort unset|未設定（預設）' "$skill" "$p/skills/debate/references/settings.md" "$p/README.md" "$p/README.zh-TW.md" && { echo "FAIL a debater effort is still called unset"; fail=1; } || echo "PASS no debater effort is called unset"
grep -q 'Add each finished run' "$skill" && { echo "FAIL SKILL.md tells sessions to add runs to the skill's files"; fail=1; } || echo "PASS no instruction to add runs to the skill's files"
for r in "$p/README.md" "$p/README.zh-TW.md"; do [ -f "$r" ] && echo "PASS $(basename "$r") exists" || { echo "FAIL $(basename "$r") missing"; fail=1; }; done
u=$(CLAUDE_CONFIG_DIR="$p/evals/_fixtures/usage" python3 -I "$p/skills/debate/scripts/usage.py" judge=fx1 "side 1=fx1,fx2" 2>&1)
case "$u" in *"| judge | model-x | 21 | 150 |"*"| side 1 | model-x | 42 | 300 |"*"| total | | 63 | 450 |"*) echo "PASS usage.py counts each message once and sums a role's agents";; *) echo "FAIL usage.py output: $u"; fail=1;; esac
CLAUDE_CONFIG_DIR="$p/evals/_fixtures/usage" python3 -I "$p/skills/debate/scripts/usage.py" judge=missing >/dev/null 2>&1 && { echo "FAIL usage.py accepted a missing transcript"; fail=1; } || echo "PASS usage.py stops on a missing transcript"
tmp=$(mktemp -d) && cp -R "$p/evals/_fixtures/usage/." "$tmp/" && chmod 000 "$tmp/projects/demo/session"
CLAUDE_CONFIG_DIR="$tmp" python3 -I "$p/skills/debate/scripts/usage.py" judge=fx1 >/dev/null 2>"$tmp.err"; rc=$?
chmod 755 "$tmp/projects/demo/session"; err=$(cat "$tmp.err"); rm -rf "$tmp" "$tmp.err"
[ "$rc" = 3 ] && case "$err" in *"Cannot read"*) true;; *) false;; esac && echo "PASS usage.py says it cannot read a blocked folder" || { echo "FAIL usage.py on a blocked folder: exit $rc, $err"; fail=1; }
grep -qF '${CLAUDE_SKILL_DIR}/scripts/usage.py' "$skill" && echo "PASS SKILL.md runs usage.py" || { echo "FAIL SKILL.md does not name usage.py"; fail=1; }
desc=$(awk '/^description:/{sub(/^description: */,""); print; exit}' "$skill")
[ ${#desc} -le 1024 ] && echo "PASS description is ${#desc} chars (at most 1,024)" || { echo "FAIL description is ${#desc} chars"; fail=1; }
echo "SKILL.md: $(wc -c <"$skill" | tr -d ' ') bytes, $(wc -w <"$skill" | tr -d ' ') words; brief template: $(wc -c <"$tmpl" | tr -d ' ') bytes"
exit $fail
