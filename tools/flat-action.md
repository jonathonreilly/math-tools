---
name: Quadratic control of an invariant tilt by local curvature
does: Bounds an invariant scalar and its squared differential by a sum of face actions on a contractible patch.
use_when: The sup norm of a local perturbation is too expensive to sum but its derivative vanishes at a flat field.
kind: bound
field: Gauge theory
status: proved
checked: CHECKED by Codex by a coordinate path argument including a higher dimensional extension. No kernel check of the analytic argument.
source: https://doi.org/10.5281/zenodo.25644014 §5.2 Lemma 5.3(a), p. 16 and §8.1 p. 39
found: 2026-12-28
---

## Statement

**PROVED** up to absolute constants on a free planar rectangle. **CHECKED** version with constants below. Let $R$ be a full rectangular grid of dimension $d\ge2$ with side lengths at most $m$ edges, $m\ge1$. Take SU(2) links with the product metric making $i\sigma_a/2$ orthonormal. Let $\Phi$ be a real $C^2$ scalar invariant under all site gauges, with Hessian operator norm at most $H$ everywhere. Set $S=\sum_p(2-\operatorname{Tr}U_p)$ over elementary faces. Then
$$
|\Phi(U)-\Phi(1)|\le H A/2,\qquad
\sum_e|\nabla_e\Phi(U)|^2\le H^2 A,\qquad
A=(d-1)\pi^2m^2 S.
$$
The argument for $d>2$ below is my extension.

## Why it works

**CHECKED.** Pick a uniformly random vertex $z$. Transport from $z$ to every vertex in coordinate order $1,\ldots,d$ to fix a gauge. For an edge in direction $i$, commute its last step backwards through each later coordinate $j>i$. Each commutation costs one conjugated face. The remaining paths cancel. At most $(d-1)m$ faces occur, so Cauchy bounds the squared edge distance by $(d-1)m$ times their squared distances.

For a fixed $ij$ face with $i<j$, the edge start agrees with its lower corner in all coordinates before $j$. There are at most $m$ possible starting coordinates in direction $j$ because the segment to $z_j$ must cross the specified unit interval. Later coordinates are arbitrary, but $z$ must match the face on each of them. Uniform averaging cancels their multiplicity exactly. Thus some gauge has squared total distance at most $A$ since $\mathrm{dist}(1,V)^2\le\pi^2(2-\operatorname{Tr}V)$. At identity, constant gauge rotations force every component of the first derivative to be an invariant linear form on $\mathfrak{su}(2)$, hence zero. Integrate twice along a minimizing geodesic, using parallel transport for the gradient.

## Limits

**PROVED.** The paper uses this for small connected terms and counts wrapping terms separately. **CHECKED.** A flat periodic connection can have nontrivial holonomy. Even on a patch, pinning can remove the invariance. For U(1) the imaginary part of a face has a linear term. The bound alone still applies to even abelian actions.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, open for a difference of effective actions.** Charge contractible terms to their local face energy before summing. Reject any use that also charges a winding character to zero on flat torus connections. Count overlap and the factor $m^2$ before taking the cutoff limit. An extensive remainder on both tori fails the pressure test.
