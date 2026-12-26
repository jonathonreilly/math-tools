---
name: Longest visible prefix at a path join
does: Bound every surviving run after recursive joins using two local omissions per edge.
use_when: Several versions must use one deterministic rule at both ends of each join.
kind: construction
field: Geometric approximation algorithms
status: proved
checked: Induction on all factors and matching lower construction (Codex, by hand)
source: https://hexagonmath.org/2612.08281v1 §2 Theorem 3 p. 3, §§4–5 for implementation
found: 2026-12-26
---

## Statement

PROVED. With $m\ge1$ colors each letter is an ordered pair of forbidden colors, possibly equal. A color sees a word if never forbidden. From the empty word allow reversal (only the order of letters), factors and joins $x(F(x^{rev}),F(y))y$, with arbitrary reuse. Choose $F$ to see a longest possible prefix with fixed tie breaking. For $1\le r\le m$ every generated factor seen by at least $r$ colors has at most $2^{m-r}$ vertices (one more than its length). For every deterministic common $F$ the same bound is attained by some word seen by at least $r$ colors.

## Why it works

CHECKED. Induct on construction, simultaneously for all factors. If a surviving factor crosses a join, each side has its $r$ witnesses plus its own omitted endpoint choice, since that prefix was visible to at least one color. For $r=m$ this is impossible. Otherwise the side vertex bounds add. Conversely repeatedly join the reverse of the current word to itself. Both choices agree, so each doubling loses at most one witness.

## Limits

Factors inside children are covered only because the induction covers all factors. The lower example needs reuse. CITED in the paper for the geometric application are the upstream panel and dissection estimates. The self-contact, monotone interval refinements and weighted algorithm were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Forcing a cut in an auxiliary expansion by dropping versions needs a positivity and error argument for omitted terms.
