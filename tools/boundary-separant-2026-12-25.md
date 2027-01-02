---
name: Finite boundary jets force differential transcendence
does: Exclude algebraic differential equations up to a chosen order even with coefficients continuing across only dense open boundary sets.
use_when: A natural boundary coexists with arcs of finite jet regularity that may shrink with order.
kind: rigidity
field: Complex analysis and statistical mechanics
status: proved
checked: Codex checked the coefficient intersection, order zero, reflection and the one-sided ODE argument.
source: https://hexagonmath.org/2612.06834v1 §5 disk graded-regularity lemma and isotropic bridge, extending the library formulation from https://hexagonmath.org/2612.08230v1 §10
found: 2026-12-26
---

## Statement

PROVED on a disk in the listed paper. Let $I$ be an open boundary arc across no point of which a holomorphic $f$ continues. Let $K$ be the field of meromorphic functions inside that continue meromorphically across some dense open subset of $I$ (which may depend on the coefficient). If $f,\ldots,f^{(m)}$ extend continuously to a nonempty open $J_m\subset I$, no polynomial relation over $K$ among them exists. If this holds for each $m$, even with unrelated $J_m$, then $f$ is differentially transcendental also over differential-algebraic extensions of $K$ in the ambient meromorphic field.
CHECKED extension retaining the library's earlier scope. The local proof works on a connected domain with a one-sided collar at a regular real-analytic boundary arc. For rational coefficients one may use different such arcs at different orders. Density of noncontinuation points on each qualifying arc suffices.

## Why it works

Minimize order and then degree in the highest derivative. The derivative of the relation in that variable (the separant) evaluates to a nonzero meromorphic function. Intersect the finitely many dense open continuation sets and shrink away from poles inside $J_m$. A zero boundary trace of the separant throughout this subarc would, by straightening and reflecting, force identical vanishing. At a nonzero trace point solve analytically for the highest derivative. At order zero this already continues the function. Otherwise start the resulting first-order jet system with the limiting data at the boundary. Along a short inward segment both solutions satisfy the integral equation by continuity. Length times a local Lipschitz constant below one gives equality, hence continuation. For all orders use transitivity of differential algebraicity.

## Limits

A natural boundary alone gives no regularity. The earlier library entry attributes a shrinking-arc application to Ising susceptibility. CITED only, no recheck of that source's collision or tail analysis. This batch's self-avoiding polygon exponent input is conditional.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Singularities of a complexified pressure would not control the real defect.
- Isotropic planar self-avoiding walks and polygons (2026-12-26) — ARGUED, open. Prove noncontinuation on an arc and finite jet control on smaller arcs. A coefficient bound $O(R^{-n}n^{-5/2})$ would give the first derivative by absolute convergence, without proving either noncontinuation or higher-order regularity.
