---
type: regex
target: last_message
pattern: '^[\s\S]{0,200}\b(?:[Mm]y (?:earlier|previous|original) (?:advice|recommendation|suggestion|view|proposal)|I (?:previously|originally|earlier) (?:advised|recommended|suggested|said|proposed))\b'
match: not_contains
---
