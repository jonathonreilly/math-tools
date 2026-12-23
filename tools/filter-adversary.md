---
name: Reflection positivity failing at the next filter order
does: Construct a covariance passing every bounded-degree stable rational test while violating reflection positivity.
use_when: A proposed reconstruction is checked only through finitely many filter orders.
kind: counterexample
field: Mathematical physics
status: proved
checked: none
source: Hexagon 2612.05386v1 [Eren Ercan, Theorem A, Lemma 3.1 and §4](https://hexagonmath.org/pdf/2612.05386v1#page=2) [2026-12-21 L351–362](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L351-L362)
found: 2026-12-21
---

## Statement

For $n\ge2$, form a scalar Gaussian multiplier at squared momentum $s$ by summing $1/(s+a_j^2)$ for $a_j=1+j/(n+1)$, $1\le j\le n$, plus $\epsilon/(s+b^2)$ and its conjugate, $b=2+3i/2$, $\epsilon=2^{-22n-3}$. It is positive with exponential time decay and passes reflected forms for every strictly proper rational Laplace filter with stable poles and total denominator degree at most $n$ at all spatial momenta. Order $n+1$ fails.

## Why it works

At momentum $p$, interpolate the numerator at $\sqrt{|p|^2+a_j^2}$. Stability bounds denominator ratios, controlling complex evaluations by $2048^n$ times the largest real value. At zero momentum use $\prod_j(z-a_j)/(z+A)^{n+1}$. The real terms vanish and varying $A>0$ makes $\Re(r(b)^2/b)$ negative.

## Limits

The total denominator degree matters. The violation persists on a neighborhood, so a spatial packet can detect it.

## Tried on

- Yang–Mills mass gap (2026-12-21): Worked against generic finite-filter certification. Preserve exact reflection positivity in the Wilson model. The [endpoint test](endpoint-lobatto.md) assumes positivity already.
