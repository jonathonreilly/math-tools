---
name: Antipodal shift obstruction to nested common minors
does: Build two invertible dense matrices whose common nonsingular minors cannot form a chain through size four.
use_when: A rank surrogate requires simultaneous pivoting in two components.
kind: counterexample
field: Linear algebra over product rings
status: proved
checked: CHECKED by Codex. Checked cyclic proportionality and the pigeonhole step for both even and odd orders.
source: https://hexagonmath.org/2612.09661v1 §§2–3, cyclic inverse and crossing argument.
found: 2026-12-28
---

## Statement

PROVED. For $n\ge4$ index by $\mathbb Z/n$, $S_{ij}=1_{j=i+1}$, $s=\lfloor n/2\rfloor$. Take $P=(I+2S)^{-1}$ and $S^{-s}P$. Both are invertible with every entry nonzero. No common nonsingular $3$ by $3$ submatrix extends by one row and column to a common nonsingular $4$ by $4$ one. For $n=4$ there is no common nonsingular minor of order three. Thus the rank defined by successively nested unit minors over $\mathbb C\times\mathbb C$ is at most three, or two at $n=4$.

## Why it works

CHECKED. $P_{ij}=(-2)^{(j-i)\bmod n}/(1-(-2)^n)$ by geometric summation. In an invertible minor each half-open cyclic gap between selected rows must contain a selected column, since otherwise the two bounding rows are proportional. Thus exactly one per gap, both for $J$ and for $J+s$. The new row splits one old gap $U$, so the new column and its shift must both lie there. In the complementary arc two of the three old columns occur, and two shifted ones occur. Some old column and its shift thus lie there together. Both arcs would have length at least $s+1$, impossible. At four the inverse supports $I+2S$ and $S^2+2S^3$ are disjoint, so use cofactors.

## Limits

ARGUED. The obstruction is to extending a common chain. It gives no upper bound of three for the largest isolated minor. I did not replay the Lean code or the small-order enumeration.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Strictly positive definite paired Gram matrices already admit every common principal chain.
