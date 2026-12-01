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
grep -q 'Add each finished run' "$skill" && { echo "FAIL SKILL.md tells sessions to add runs to the skill's files"; fail=1; } || echo "PASS no instruction to add runs to the skill's files"
for r in "$p/README.md" "$p/README.zh-TW.md"; do [ -f "$r" ] && echo "PASS $(basename "$r") exists" || { echo "FAIL $(basename "$r") missing"; fail=1; }; done
desc=$(awk '/^description:/{sub(/^description: */,""); print; exit}' "$skill")
[ ${#desc} -le 1024 ] && echo "PASS description is ${#desc} chars (at most 1,024)" || { echo "FAIL description is ${#desc} chars"; fail=1; }
echo "SKILL.md: $(wc -c <"$skill" | tr -d ' ') bytes, $(wc -w <"$skill" | tr -d ' ') words; brief template: $(wc -c <"$tmpl" | tr -d ' ') bytes"
exit $fail
