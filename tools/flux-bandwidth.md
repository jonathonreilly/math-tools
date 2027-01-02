---
name: A degree obstruction to reducing a positive-part cost
does: Bound what a mean-zero correction can save when a residual concentrates on sets where the correction has little absolute mass.
use_when: A divergence is supposed to repair a pointwise inequality but the target measure concentrates faster than the fitted functions.
kind: counterexample
field: Approximation theory and lattice gauge theory
status: conditional
checked: Codex derived the mass test and the SU(2) application by hand. Lean checked the ordered-ring inequality with explicit integral hypotheses.
source: [A uniform area gap for incompressible surfaces in hyperbolic three-manifolds](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.pdf) · §2 equations (6)–(9) for the motivating flux only. This obstruction is derived separately in work/bandwidth.md, sections 1–3.
found: 2026-12-29
---

## Statement

CHECKED independent deduction. On a probability space let $F,g,p$ be real integrable functions, $\int g=0$, $E$ measurable and $\int_E|p|\le\gamma\int|p|$. With $J(g)=\int[F-g]_+$ one has
$$J(g)\ge J(0)+(1/2-\gamma)\|p\|_1-\tfrac12\|g-p\|_1-\int_{E^c}|F|.$$
In particular a useful approximation to $g$ with $\gamma\le1/2$ limits the possible gain to half its absolute error plus the tail. On a product with one uniform $S^3$ variable, suppose $E$ is fibrewise contained in two chord balls of radius $1/[2(k+1)]$ with measurable centres depending on all other variables. Every polynomial of total degree at most $k$ in that variable with arbitrary measurable coefficients and finite norm qualifies with $\gamma=1/3$.

## Why it works

CHECKED. Twice the cost change is the change in absolute norm because the signed mean is preserved. On $E$ bound $|F-g|-|F|$ below by $-|p|-|g-p|$. Outside, bound it below by $|p|-|g-p|-2|F|$. Integrate and combine. This works for any measurable choice of $E$, including one fitted to the residual.

For the spherical claim, a rotation-invariant space of dimension $N$ of continuous functions on the sphere has projection kernel bounded by $N$. Its diagonal is constant with integral $N$, then use Cauchy–Schwarz. Thus $\sup |p|\le N\int|p|$ on each fibre. Eliminate powers of the fourth coordinate beyond one to get $N\le\binom{k+3}3+\binom{k+2}3\le(k+1)^3$. A chord ball of radius $r\le1$ has angular radius at most $\pi r/2$. Integrating $(2/\pi)\sin^2\theta$ bounds its mass by $4r^3/3$. Multiply by two balls and by $N$.

## Limits

A highly concentrated correction can escape the test. Apply the degree restriction to the entire term inside the positive part, including any density factors. For $\gamma>1/2$ the coefficient changes sign. The source paper makes no assertion about polynomial obstructions. [Proof and verification details](../work/2026-12-26/b39/bandwidth.md) distinguish the kernel result from the analytic inputs.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED for periodic four-dimensional SU(2) Wilson boxes, all sides at least three with an even cut. In the [swap test](swap-flux.md) normalize by $\int m$. The tail term is at most $4(k+1)^2(276+24\log(\beta)/V)/\beta$ for $\beta\ge1$, $V$ sites, by predicting one link from its three neighbours around a plaquette. The degree-two trial fails to supply any fixed improvement at weak coupling. ARGUED, open for other corrections. Find one link admitting such an approximation with vanishing normalized error and $k^2(1+\log(\beta)/V)=o(\beta)$ to discard a proposed fixed gain. If a density factor prevents approximation, test the cost directly.
