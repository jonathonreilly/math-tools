---
name: Simultaneous restriction of adaptive decision trees
does: Hide one live bit per row so every tree on every assignment encounters few live positions.
use_when: There are exponentially many starting states but little room for a long transcript of exceptional queries.
kind: counting
field: Time–space lower bounds
status: proved
checked: Codex by hand, checked the answer transcript count and factorial threshold
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000163-sat-time-space-lower-bound/tex/hiding.tex#L5-L24 (Decision-tree restriction lemma)
found: 2026-12-22
---

## Statement

PROVED. Take integers $m,r\ge1$, $S\ge9$, at most $2^S$ deterministic binary decision trees of depth at most $r$ on $[m]\times[r]$, and a nonempty finite $S$-wise uniform independent family of maps $h:[m]\to[r]$. Some single $h$ works for all trees and all $X\in\{0,1\}^m$. With $X_i$ at $(i,h(i))$ and zeros elsewhere, each execution queries fewer than $S$ distinct graph positions.

## Why it works

CHECKED. Remove repetitions on each path. Record the times and answers of the first $S$ hits, including hits answered zero. Until the last such time all other answers are forced zero. Replay determines the positions without knowing $h$ or $X$. A specified set has probability zero for repeated rows, otherwise $r^{-S}$. Hence failure probability is at most $4^S\binom rS r^{-S}\le4^S/S!<1$ since $4^9<9!$ and the ratio decreases. The tree count absorbs all starting states of a segment.

## Limits

It does not bound times spent on already known positions. A background depending on the hidden input destroys replay. I did not verify the alternation-trading optimization or replay Lean.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. An adversarial placement with a known zero background does not model uniformly fluctuating gauge fields.
- Time–space tradeoffs for satisfiability (2026-12-22) — PROVED use in the note. ARGUED, open beyond this regime when queries return longer words.
