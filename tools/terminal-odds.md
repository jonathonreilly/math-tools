---
name: Removing fields with two auxiliary terminal spins
does: Convert a zero-field wired correlation into a bound on all conditional assignment ratios with arbitrary fields.
use_when: A ferromagnet has been pinned repeatedly and only zero-field correlation estimates remain uniform.
kind: comparison
field: Ferromagnetic Ising models
status: proved
checked: CHECKED the two-spin transformation, passage to arbitrary assignments and constants by hand. Field covariance domination is cited.
source: https://hexagonmath.org/2612.09449v1 Hübner, Appendix A.5, pp. 11–12, adapting Huang’s two-ghost method
found: 2026-12-29
---

## Statement

PROVED in the paper. On a finite Ising graph with nonnegative finite pair couplings and arbitrary finite real fields, take two nonempty disjoint vertex sets $I,J$. In the zero-field model constrain each set to a common spin, separately, and let the correlation of those spins be at most $u<1$. Write $p(i,j)$ for the joint probabilities of assignments on $I,J$ in the original model. Then for all assignments
$$
 M^{-1}\le\frac{p(i,j)p(i',j')}{p(i',j)p(i,j')}\le M,\qquad
 M=\exp(8\operatorname{arctanh}u).
$$
The same bounds hold for $p(i,j)/(p_I(i)p_J(j))$. For $u=1/2$ one may take $M=81$. Previously pinned external sites can be removed, putting their interactions into fields. Use the zero-field wired bound for the remaining graph or a dominating graph.

## Why it works

CHECKED. Couple a new spin to every member of $I$ with strength $t$, and a second to $J$. The two-spin marginal has log weights $c+as+bs'+kss'$. Add fields $-a,-b$ to the two new spins. Their covariance becomes $\tanh k$, while four times $k$ remains the log odds ratio. CITED Ding–Song–Sun bounds this covariance by its zero-field version with the same couplings. As $t\to\infty$, each new spin forces its entire set. Hence the log cross ratio of the four extreme assignments is at most $4\operatorname{arctanh}u$.

For a single upward flip of the first assignment the increment in log probability is increasing in the second assignment by ferromagnetic monotonicity. Telescope an upward chain. Its log cross ratio in absolute value is bounded by the increment between extreme second assignments, itself bounded by the full extreme cross ratio in logs. Connect two incomparable first assignments through their meet, paying this bound twice. Sum both cross-product inequalities over $i',j'$ for the marginal claim.

## Limits

A useful constant needs a wired correlation strictly separated from one. A bound on unconditioned two-point correlations of individual sites is insufficient. For many blocks use conditional estimates with the same earlier pins on both sides, multiplying the constants.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct transfer. SU(2) does not have this binary order. For any proposed binary projection, first vary exterior sources and check covariance domination and monotonicity of the conditional log odds. One violated flip inequality breaks the argument.
