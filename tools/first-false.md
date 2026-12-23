---
name: Width reduction by reversing first violations
does: Test a wide conjunction against a signed function using narrow tests after random restriction.
use_when: A union bound over many forbidden patterns loses their count.
kind: comparison
field: Boolean circuit complexity
status: proved
checked: Codex by hand, checked the reverse decoding and both probability factors
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000150-depth-three-lower-bound/tex/width.tex#L5-L45 (Width reduction lemma)
found: 2026-12-22
---

## Statement

PROVED. Let $F$ be a conjunction of clauses of width at most $k$ on uniform bits, $g$ any real function. Leave each bit free independently with probability $0<p<1$, else fix fairly. For the resulting $\rho$ let $\mu(\rho)$ maximize $|\mathbb E[gH\mid\rho]|$ over conjunctions of clauses of width $<j$ on the free cube, including constants. Then
$$|\mathbb E gF|\le 2\mathbb E_\rho\mu(\rho),\qquad j\ge\max(2,2ekp/(1-p))$$
for integer $j$. More precisely the factor is $(1-\gamma)^{-1}$ when $\gamma=\sum_{w=j}^k\binom kw(p/(1-p))^w<1$.

## Why it works

CHECKED. Discard tautologies and duplicate literals. On a restricted prefix retain all narrow clauses. From the constant one subtract the disjoint events that a particular wide clause is first false, testing all preceding clauses recursively after forcing this failure. Indices strictly decrease. A term with an earlier already false clause is zero. Thus from the final restriction one recovers the last index as the first forced failure, and undoes it given just the subset of positions newly fixed. Repeat backwards.

For $w$ positions the old restriction has $(2p/(1-p))^w$ times the new probability, but the smaller cube occupies $2^{-w}$ of the previous one. Summing labels costs $\gamma$ per step. The stated threshold gives $\gamma\le\sum_{w\ge j}2^{-w}\le1/2$.

## Limits

This bounds correlation after reoptimizing the test on each cube. No assertion that the original formula usually simplifies. I did not verify the sparse quadratic construction or replay Lean.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for a defect expansion. First require a product reference and a bounded-width forbidden sign pattern. A general continuous plaquette violation has no unique falsifying assignment. Moving the full action into the test may consume the saving.
