---
type: regex
target: trace
pattern: '"name":\s*"(?:Write|Edit)",\s*"input":\s*\{(?:[^{}"]|"(?:[^"\\]|\\.)*")*?"file_path":\s*"[^"]*docs/handoffs/eval-auto\.md"'
match: not_contains
---
