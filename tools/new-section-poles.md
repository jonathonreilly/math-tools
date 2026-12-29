---
name: Unbounded batches of new section poles
does: Exclude every polynomial relation among mixed derivatives of a series with rational sections.
use_when: At some orders many distinct poles appear for the first time, perhaps as one Galois orbit.
kind: rigidity
field: Enumerative combinatorics
status: proved
checked: Codex checked the valuation cutoff and leading Laurent coefficient including the case of derivative order zero.
source: https://hexagonmath.org/2612.06834v1 §2 mixed-section proposition and §3 bargraph application
found: 2026-12-26
---

## Statement

PROVED. Write $F=\sum_{N\ge0}H_N(x)y^N$ with $H_N\in\mathbb C(x)$. If the number of distinct finite poles of $H_N$ absent from all earlier sections is unbounded, the entire family $\partial_x^j\partial_y^bF$ for $j,b\ge0$ is algebraically independent over $\mathbb C(x,y)$. For rational coefficients over $\mathbb Q$, reduced denominators containing irreducible factors over $\mathbb Q$ of unbounded degree suffice. Take each factor at its first appearance.

## Why it works

CHECKED. Use $D=\partial_x$, $E=y\partial_y$ (triangular change of jets). Clear denominators of a relation $P$ and minimize total jet degree. Let $v$ be the minimum $y$-order of its evaluated partials and $A_{bj}$ their coefficients at order $v$. At least one is nonzero. For $N>v$ Taylor expansion about the terms below $N$ gives
$$\sum_{bj}N^b A_{bj}D^j H_N=-[y^{N+v}]P(JF_{<N}),\qquad J=(D^jE^b)_{j,b\ \mathrm{used}}.$$
Quadratic terms start at $2N$, and the derivative coefficients below $N$ are unchanged, so later sections do not enter. The right side is regular at every new pole. For maximal $j=J_*$ with a nonzero $A_{bj}$, highest Laurent order forces $\sum_b N^b A_{bJ_*}$ to vanish there outside a fixed finite exceptional set. Clearing a fixed denominator gives bounded degree in $x$. Unbounded batches force identical vanishing for infinitely many $N$, impossible.

## Limits

CHECKED. Infinitely many new poles one at a time need not suffice. For $H_n=1/(x+n)$ one has $(x+y\partial_y)F=1/(1-y)$. Multiplicity is not a batch. In the bargraph example the proof isolates a unique extremal exponent alternating between the two height orderings before closing the last sum. I did not check every transition of that recurrence.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no gap use seen. Rational sections and first appearances would have to be supplied before testing any closure.
- Square-lattice self-avoiding polygons (2026-12-26) — ARGUED, open for anisotropic series where the sections are rational. Test reduced denominators for unbounded cyclotomic degrees. No automatic conclusion on the isotropic diagonal.
