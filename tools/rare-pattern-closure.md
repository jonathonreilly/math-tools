---
name: Recovering constraint sets by samples after rare pattern splits
does: Partition nearly all satisfying words into sets determined by the small projections of short samples.
use_when: Constraints forbid local words but some admissible words have tiny conditional frequency.
kind: construction
field: Extremal set theory
status: proved
checked: Codex by hand, checked distinct leaf labels and the tail bound
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000150-depth-three-lower-bound/tex/decomp.tex#L5-L31 (Decomposition lemma)
found: 2026-12-22
---

## Statement

PROVED. For integers $1\le j,u\le d$ let $S\subseteq\{0,1\}^d$ be defined by forbidden patterns on at most $j$ positions. Write $C_j(Y)$ for the words each of whose $j$-coordinate projections occurs in $Y$. With $L=4ed/u$, apart from at most $2^{d-u}$ words, $S$ is a disjoint union of at most $2^u\sum_{w<u}\binom dw$ sets $C_j(Y)$, where each sample $Y$ lies in the corresponding set and has $|Y|\le\lceil L^j j\ln(2ed/j)\rceil$.

## Why it works

CHECKED. Track the partial assignment of accepted splits. In a cell split off a pattern on $a\le j$ fresh coordinates of positive frequency below $L^{-a}$. Record it on the yes branch only. Both children retain the constraint form. Stop once the record has size $u$ or more, or no split exists. Different leaves have different records by the first split separating them. The discarded density is at most $\sum_{w\ge u}\binom dw(2/L)^w<2^{-u}$ by $w!\ge e(w/e)^w$ (integrate $\log$ from 1 to $w$). In each remaining cell all realized $j$-patterns have mass at least $L^{-j}$. Independent samples hit them by the union bound. Every outsider violates a local constraint.

## Limits

Absolute counting error can exceed the whole set. No weighted analogue checked.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Positive Wilson densities have full support. The closure of possible patterns alone cannot distinguish the coupling.
