---
name: One electrical pairing for every potential
does: Round an integral demand to pairs with uniformly bounded energy under arbitrary sign reversals of the pairs.
use_when: The pairing must be chosen before a scalar test or a cut is revealed.
kind: comparison
field: Electrical networks and cut distance
status: proved
checked: Codex checked the factorization, conversion from cut domination and final flow rounding.
source: https://hexagonmath.org/2612.08219v1 §§1.1, 2–4, electrical pairing theorem
found: 2026-12-26
---

## Statement

PROVED. Let $L$ be the Laplacian of a finite undirected network with positive conductances and $b$ integral with zero total in each component. Pair the $b_i$ units at each positive vertex with the $-b_j$ units at negative vertices in the same component. There is one such pairing $M$ (repetitions allowed, adjacency unnecessary) with
$$\sum_{ij\in M}|f_i-f_j|\le2520\sqrt{(b^\top L^\dagger b)(f^\top L f)}$$
for all real $f$. Equivalently every demand formed by signing these pairs arbitrarily has energy at most $2520^2 b^\top L^\dagger b$, by maximizing the signed linear form and using energy duality.

## Why it works

PROVED. Use capacities $w$ equal to absolute electrical flow. Section 2 replaces these by $P$ carrying $b$ with every cut at most ten times the old capacity and each nonsingleton component having minimum cut at least $1/80$. To remove a minimal cut below $1/10$, its integral net demand is zero. Reserve internal capacity on tight cuts for routing through traffic, shortcut that traffic outside, and split off balanced pieces. The proof charges the recursive exterior at coefficient one.

CHECKED. Integrate the cut bound over levels and project vector potentials onto one Gaussian to extend it to Euclidean distances. Ground a vertex in each original component. For $T\succeq0,\operatorname{tr}(LT)\le1$ this gives $\sum P_e\sqrt{x_e^\top T x_e}\le10\sqrt{b^\top L^\dagger b}$ with grounded incidence $x_e$. At a maximizing $T_0$ all positive-edge terms are positive by mixing with a positive definite matrix. Normalize the terms to probabilities $p_e$. Differentiation toward any $T$ gives $\sum P_e^2 x_e^\top T x_e/p_e\le100 b^\top L^\dagger b$. Hence the new conductances $c_e=P_e^2/p_e$ have unit budget $\sum P_e^2/c_e=1$ and controlled energy form.

PROVED. Apply the [resistance bound](resistance-second-moment.md) and [reciprocal reweighting](reciprocal-sparsification.md) componentwise. For budget $A=\sum P_e^2/c_e$ get $\sum_{d_e>0}1/d_e\le4000\cdot16\cdot80^2 A$ and electrical cost $E'\le10A/3$. CHECKED. Interpolate the square between neighbouring integers, then move along fractional cycles in the direction of nonincreasing interpolated cost. Integral divergence prevents a degree-one fractional vertex. The final cost is at most $E'+\sqrt{E'\sum1/d_e}$. Decompose into unit paths and apply Cauchy with the upper spectral factor $1.7$. This gives factor $252$ before the factor ten.

## Limits

ARGUED. Integrality is essential for detaching small cuts. I did not independently check all tight-cut uncrossing steps, the optimal constant or the deterministic complexity bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. An electric representation would need scalar integral divergences, positive conductances and control of the new pairs. Signed noncommuting flux networks need not have those properties.
