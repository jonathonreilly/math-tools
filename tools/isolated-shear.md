---
name: One large shear obstructs a reduction to rotations
does: Quantify how much a single jump forces a near-rotation product to expand even with many smaller perturbations.
use_when: Nearby orbits agree at both ends but cross a discontinuity at just one intermediate time.
kind: rigidity
field: Dynamical systems
status: proved
checked: CHECKED here by a singular-value calculation and expansion over subsets
source: https://arxiv.org/pdf/2612.36474 Lemma 3.7 and Prop 3.8 p. 15, App. B p. 37
found: 2026-12-27
---

## Statement

PROVED. Take rotations $R_j\in SO(2)$, $p_j\in\mathbb R^2$, real $\tau_j$, $N_j=(J_0p_j)p_j^t$ with $J_0$ rotation by a right angle. For a distinguished site $i$ let $s=|\tau_i||p_i|^2>0$, $\lambda=\sum_{j\ne i}|\tau_j||p_j|^2$. Then in Euclidean operator norm
$$\left\|\prod_{j=n-1}^{0} R_j(I+\tau_j N_j)\right\|\ge\sqrt{1+s^2/4}+s/2-(1+s)(e^\lambda-1).$$
If the same matrix is a rotation product with two endpoint factors of norm at most $1+\xi$, the right side must be at most $(1+\xi)^2$.

## Why it works

CHECKED. Drop all nondistinguished shears. Orthogonal multipliers do not change the norm, leaving the shear with off-diagonal entry $\pm s$ whose squared singular values have sum $2+s^2$ and product one. Expand the difference over all nonempty subsets of omitted shears. It costs at most $(1+s)(\prod_{j\ne i}(1+|\tau_j||p_j|^2)-1)$.

PROVED use. If a measurable change of basis conjugates one orbit to rotations, express a translated orbit in that basis. For Schrödinger transfer a potential change is a shear. Compare with the translated orbit's own rotations, which pay only two endpoint mismatches. Select an orbit segment with one wrap, enough weight at the exceptional site and small total weight times translation elsewhere.

## Limits

Two large opposite shears may cancel exactly. The algebra supplies neither orbit selection nor the implication from zero Lyapunov exponent to a measurable conjugacy. I did not check those steps in full.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. A compact holonomy rotation has norm one and does not generate this shear.
