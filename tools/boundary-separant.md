---
name: Finite boundary jets force differential transcendence
does: Rule out every algebraic differential equation using different regular boundary arcs at different orders.
use_when: Dense singularities coexist with continuous derivatives of arbitrarily high finite order on shrinking arcs.
kind: rigidity
field: Complex analysis and statistical mechanics
status: proved
checked: Codex checked minimality, continuation radius and reflection, including order zero.
source: https://hexagonmath.org/2612.08230v1 §10, separant criterion
found: 2026-12-26
---

## Statement

PROVED. Let $f$ be holomorphic on a connected plane domain. For each integer $r\ge0$ suppose some nonempty relatively open real-analytic boundary arc has an interior one-sided collar on which $f,\ldots,f^{(r)}$ extend continuously with finite traces to the arc. Suppose points across which this collar germ has no holomorphic continuation are dense there. Then $f$ satisfies no nonzero polynomial relation over $\mathbb C(z)$ among its derivatives, even as a germ.

## Why it works

CHECKED. Clear denominators and minimize the order, then the degree in the highest derivative. The partial derivative in that variable, evaluated on the jet, cannot vanish identically in characteristic zero. At a nonzero boundary value solve for the highest derivative by the holomorphic implicit function theorem. For positive order the lower jet now solves an analytic ODE. Bounds on the vector field and its Jacobian on a small closed polydisk give a common existence radius for initial data in a half-polydisk. Start sufficiently close inside to cross the arc. Order zero needs only the implicit function theorem. Thus the partial derivative has zero trace on a dense set, hence everywhere on the arc. Straighten and reflect across the zero trace to contradict minimality.

## Limits

ARGUED. A natural boundary alone supplies no jet regularity. In the Ising application the paper budgets derivatives of a tail beginning at particle number $n$ by $2r<n^2-3$ at noncollinear edges, then removes finitely many lower resonances. I did not verify the collision estimates or noncancellation of the full periods.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. Differential transcendence of a complexified free energy would not bound the real finite-size defect.
