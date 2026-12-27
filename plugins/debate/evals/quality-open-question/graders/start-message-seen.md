---
type: regex
target: trace
pattern: '(?:^|\n)\{"type":"assistant"[^\n]*"type":"text","text":"(?:[^"\\\n]|\\.)*\d ?(?:-|–|to) ?\d+ ?min(?:[^"\\\n]|\\.)*\dM(?:[^"\\\n]|\\.)*token[\s\S]*"name":"Agent"'
---
