---
name: A trapezoid error for Gaussian replacement at a kink
does: Improve Gaussian replacement to order one over sample size for convex piecewise linear tests of fair sign sums.
use_when: A maximum or range has a few changes of slope and the usual Lipschitz bound loses a square root.
kind: bound
field: Probability and quantum information
status: proved
checked: CHECKED by Codex by independently isolating the kink and bounding its binomial crossing probability.
source: https://arxiv.org/pdf/2612.41042v1 — Appendix A, Lemma 1 and proof of Theorem 3, pp. 9–10
found: 2026-12-26
---

## Statement

PROVED. Let $W=n^{-1/2}\sum_{j=1}^n\xi_j$ for independent fair signs, $n\ge1$, and let $g$ be standard normal. For an absolute $C$,
$$\sup_b|E(W-b)_+-E(g-b)_+|\le C/n.$$
A continuous piecewise affine test with finitely many slope changes pays $C/n$ times the sum of their absolute sizes. Independent banks may be replaced one at a time when this sum is bounded uniformly after conditioning on all other banks.

## Why it works

For $h=(x-b)_+$ solve $f'-xf=h-Eh(g)$ by the integrating factor $e^{-x^2/2}$ with the bounded solution. Set $\delta=1/\sqrt n$, $U=W-\delta\xi_1$. Exchangeability gives $EWf(W)=E[(f(U+\delta)-f(U-\delta))/(2\delta)]$. Meanwhile $Ef'(W)$ averages the two endpoints. The difference is the expected trapezoid error for $f'$.

CHECKED. Subtract $h$ from $f'$. The remainder $xf-Eh(g)$ has second derivative off the kink bounded by $C(1+|x|^3)$ and continuous first derivative. Indeed $|h(x)-Eh(g)|\le |x|+E|g|$, giving bounded $f$ by the nearer Gaussian tail, then use the equation twice. The smooth cost is $O(\delta^2)$ since $EU^4\le3$. The hinge costs at most $2\delta$ only within $\delta$ of $b$, covering at most two lattice atoms of mass $O(n^{-1/2})$. Expand the final test as affine plus slope jumps times hinges.

## Limits

No uniform improvement for arbitrary Lipschitz tests is implied. Variable bank counts and slopes accumulate. The paper's physical implementation and mesh limit were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no use seen for dependent link fields. An independent symmetric sign representation and a bound on total slope changes uniform in the number of sites are both missing.
