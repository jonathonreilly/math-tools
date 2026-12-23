---
name: Smoothed level counts below a two-particle threshold
does: Control multiplicity through repeated width doubling without sharp spectral projections.
use_when: Positive-time trace comparisons are exponentially accurate in width and two child excitations cannot fit.
kind: counting
field: Spectral theory
status: proved
checked: none
source: 2612.28882v1 [Jianping Jiang and Frederik Ravn Klausen, Theorem 1.1, Proposition 4.2 and (31)–(36)](https://arxiv.org/html/2612.28882v1) [2026-12-18 L256–263](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L256-L263)
found: 2026-12-18
---

## Statement

Dyadic comparison step. Let $N_w(y)$ be nondecreasing energy counts. Suppose $N_{2w}(y)\le2(1+\epsilon_w)N_w(y+b_w)$ below a fixed threshold, with $\epsilon_w,b_w\ge0$ summable along doublings. For $y+\sum b_w$ below threshold and finite base count there, $N_{2^jw_0}(y)\le2^j e^{\sum\epsilon_w}N_{w_0}(y+\sum b_w)$. In the planar near-critical positive-field Ising application the limiting upper count is $O_y(w)$ for $0<y<2m_1$.

## Why it works

Filter in $e^{-E}$ with degree $D=\lfloor\sqrt w\rfloor$ starting at $\lfloor\sqrt D\rfloor$. The shift $D^{-1/8}$ and tail factor $Ce^{-cD^{3/4}}$ are summable. Only one child can be excited.

## Limits

Absolute coefficients can cost $3^D$. Polynomial trace errors are insufficient. The argument assumes a positive $m_1$.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. A tower tending to zero defeats the two-child exclusion. Test both periods and the omitted multiplicity first.
