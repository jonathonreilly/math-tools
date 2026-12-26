---
name: Detecting shape dependence by subdivided cycles
does: Realize dependence of circular shapes as covariance of two products of comparison signs.
use_when: The observations are ordered positions with separate rotation and reflection symmetries.
kind: comparison
field: Harmonic analysis on graphs
status: proved
checked: Frequency indexing and moment separation (Codex, by hand)
source: https://hexagonmath.org/2612.08285v1 §4 Lemma 5
found: 2026-12-26
---

## Statement

PROVED in the order-polytope setting. CHECKED extension. Let two blocks of $m,n\ge2$ marked positions on the unit circle have a bounded joint density. Forget rotations and reflections independently in each block. If the resulting shapes are dependent, one can join each block in a fixed cyclic order into an even cycle, using at least two edges per gap and independent fresh uniform internal vertices, so that the two cyclic products of signs of successive coordinate differences in $[0,1)$ have nonzero covariance.

## Why it works

Condition on the marks. A gap of length $\ell$ edges gives the $\ell$-fold integral kernel of $\operatorname{sgn}(y-x)$ on the unit interval. The odd exponentials $e^{i\pi(2k+1)x}$ diagonalize this operator with eigenvalues $2i/(\pi(2k+1))$ (reverse signs for the transpose). Their products telescope around a cycle. Even total length ensures rotation and reflection invariance of the conditional product.

CHECKED. Against a bounded invariant density difference $h$, the tests are even-total-degree moments on $[-1,1]^m$ of atoms at $z_j=(2k_j+1)^{-1}$, with masses proportional to $\widehat h((k_j-k_{j-1})_j)\prod_j z_j^2$. The weights are summable and opposite atoms agree by reflection. Vanishing forces the measure to vanish by polynomial density. Every zero-sum frequency is a cyclic difference and all other coefficients vanish by rotation. Apply this argument in both blocks to the separately symmetrized joint density minus the product of marginals. Independence of new vertices converts the nonzero pairing to covariance.

## Limits

Existential only. No bound on the lengths or on the signal. The paper's combinatorial proof that a suitable split exists for every constrained poset was not rechecked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. Vary lengths of gauge-invariant paths as spectral probes. Kill quantitative use if degeneracies identify distinct channels or if inversion needs arbitrarily long paths with exponentially small signals. Completeness alone gives no decay.
