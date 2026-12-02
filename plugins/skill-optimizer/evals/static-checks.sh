#!/bin/bash
# Checks that need no model: the skill stays manual-only, names its reference
# files through ${CLAUDE_SKILL_DIR}, keeps references one level deep, and its size.
# Usage: static-checks.sh [plugin dir]
p="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
d="$p/skills/skill-optimizer"
skill="$d/SKILL.md"
fail=0
ok(){ echo "PASS $1"; }; no(){ echo "FAIL $1"; fail=1; }
grep -q '^disable-model-invocation: true$' "$skill" && ok "manual-only (disable-model-invocation: true)" || no "disable-model-invocation: true missing"
last=$(grep -v '^[[:space:]]*$' "$skill" | tail -1)
[ "$(grep -c '\$ARGUMENTS' "$skill")" = 1 ] && case "$last" in *'$ARGUMENTS'*) true;; *) false;; esac && ok "\$ARGUMENTS once, on the last line" || no "\$ARGUMENTS not once on the last line"
for r in description body-and-structure testing; do
  [ -f "$d/references/$r.md" ] || no "references/$r.md missing"
  grep -qF "\${CLAUDE_SKILL_DIR}/references/$r.md" "$skill" && ok "SKILL.md names references/$r.md by \${CLAUDE_SKILL_DIR}" || no "SKILL.md does not name \${CLAUDE_SKILL_DIR}/references/$r.md"
  n=$(wc -l <"$d/references/$r.md" | tr -d ' ')
  [ "$n" -le 100 ] && ok "references/$r.md is $n lines (no table of contents needed)" || no "references/$r.md is $n lines: add a table of contents or split"
done
bad=$(grep -ohE '[A-Za-z0-9_./-]+\.md' "$d"/references/*.md | sed 's#.*/##' | sort -u | grep -vxE 'description\.md|body-and-structure\.md|testing\.md|SKILL\.md|README\.md|TESTING\.md|CONTRIBUTING\.md|CHANGELOG\.md|CLAUDE\.md')
[ -z "$bad" ] && ok "references name no file outside the three linked from SKILL.md (one level deep)" || no "references name other files: $bad"
for r in "$p/README.md" "$p/README.zh-TW.md"; do [ -f "$r" ] && ok "$(basename "$r") exists" || no "$(basename "$r") missing"; done
desc=$(awk '/^description:/{sub(/^description: */,""); print; exit}' "$skill")
[ ${#desc} -le 1024 ] && ok "description is ${#desc} chars (hard limit 1,024; D1: a ceiling, not a target)" || no "description is ${#desc} chars"
lines=$(wc -l <"$skill" | tr -d ' '); bytes=$(wc -c <"$skill" | tr -d ' ')
[ "$lines" -lt 500 ] && ok "SKILL.md is $lines lines" || no "SKILL.md is $lines lines (500 or more)"
[ $((bytes / 4)) -le 5000 ] && ok "SKILL.md is about $((bytes / 4)) tokens (bytes / 4, at most 5,000)" || no "SKILL.md is about $((bytes / 4)) tokens"
echo "SKILL.md: $bytes bytes; references: $(cat "$d"/references/*.md | wc -c | tr -d ' ') bytes"
exit $fail
