---
name: Comparing a heat determinant after one insertion
does: Charges a change of one endpoint pair by spatial variation instead of a cost per path.
use_when: The estimate compares two nearly identical nonintersecting path ensembles, even with close endpoints.
kind: comparison
field: Optimal transport and parabolic equations
status: proved
checked: CHECKED by Codex — rederived the grid count sandwich and variation estimate, with integer sorting algebra in Lean.
source: https://hexagonmath.org/2612.09622v1 Appendix A, comparison of determinants, subheadings on bridges and logarithms
found: 2026-12-28
---

## Statement

PROVED. Let $D$ be continuous on $[0,1]\times\mathbb R$, bounded above and satisfying $D_t(x)\ge-C\min(1+x^2,1/t)$ and $\int_0^1\operatorname{Var}_{[-L,L]}D_t\,dt\le CL$ for $L\ge1$ (spatial total variation, $1/0=\infty$). Write $k(x,y)$ for the time-one standard heat kernel and
$$K(x,y)=k(x,y)E_{y\to x}\exp\int_0^1D_t(B_t)\,dt,$$
using a standard Brownian bridge. For ordered endpoint lists $X,Y$ of equal size let $Z(X,Y)=\det K(X,Y)/\det k(X,Y)$, with empty ratio one. Both determinants are positive. For two such pairs in $[-L,L]$ ($L\ge2$) of sizes at most $n$, differing by inserting one entry in each list or changing one entry of one list and sorting,
$$|\Delta\log Z|\le C'(L+\sqrt{n\log(2+n+L)}).$$
Repeated entries use successive derivatives starting at order zero in their respective argument, provided all required mixed derivatives exist continuously nearby. Constants depend only on the stated potential bounds.

## Why it works

Path switching at the first intersection cancels permutations with opposite signs (CITED Karlin–McGregor argument). Thus $Z$ is an exponential moment for ordered bridges. Interpolate the potential by $\theta D$. Its log ratio derivative integrates $D_t$ against the difference in expected counting measures.

CHECKED. On a finite mesh the heat factors are log-supermodular since sorting only improves the adjacent product sum. One-site terms cancel. By CITED FKG, increasing endpoints increases positions. In the larger ensemble sum out the highest path. Its admissible weight decreases with the remaining paths, raising their expected counts below a given level. Their endpoint lists are already lower than the original ones. Removing the bottom path gives the reverse bound. Thus the cumulative difference is between 0 and 1 even when insertion ranks differ. Integrating by parts on a truncated range costs one boundary term and one variation. The paper takes radius of order $L+\sqrt{n\log(2+n+L)}$ by an extreme-bridge tail estimate.

## Limits

The cumulative bound does not order the signed density. I did not verify every tail estimate or confluent limit. Lean in work/Checks.lean covers the local integer sorting inequality only. Ordered one-dimensional paths and a common multiplicative weight are essential.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Failed for an immediate signed-trace Wilson analogue. CHECKED by hand below. A kernel $K$ on ordered values must satisfy $K(x_1,y_1)K(x_2,y_2)\ge K(x_1,y_2)K(x_2,y_1)$ for $x_1<x_2,y_1<y_2$. For two SU(2) variables conditioned on half-traces $x,y$, average the Wilson factor for $UV^{-1}$ over independent axes. Quaternion multiplication and a uniform dot product on $[-1,1]$ give
$$ K=e^{\beta xy}h(\beta st),\qquad s=\sqrt{1-x^2},\quad t=\sqrt{1-y^2},\quad h(z)=\sinh(z)/z,\ h(0)=1.$$
The omitted constant cancels. For $\beta\ge0$ this kernel has the required sign exactly for $\beta\le3/2$. Indeed, with $f=\log h$, $z=\beta st$ the mixed log derivative is $\beta+\beta^2xy(f''(z)+f'(z)/z)$. The bracket is nonnegative since $h$ is a symmetric moment generating function. Write $d=f'/z$. The power series makes $d$ the average of $1/(2j+3)$ with weights proportional to $z^{2j}/(2j+1)!$. It decreases by the covariance with $j$. Thus $2d+zd'\le2/3$ with equality in the limit at zero. At opposite endpoints the derivative tends to $\beta-2\beta^2/3$. Integrate over interior rectangles.

For $\beta=2$, take $x=(9/10,1)$, and $y=(-1,-9/10)$. The ordered product divided by the crossed product is $e^{1/50}/h(19/50)<1$. The upper bound $50/49$ for the exponential is below $1+(19/50)^2/6$. Lean in work/SignWitness.lean verifies the rational Taylor bounds. Continuity gives interior violations. This tests the single projected factor, with no assertion about gauge-invariant block kernels or Wilson spectral gaps.

CHECKED. Averaging both signs at fixed magnitudes $x,y\ge0$ instead gives $\cosh(\beta xy)h(\beta st)$. Its log has nonnegative mixed derivative. The first factor contributes $\beta\tanh(\beta xy)+\beta^2xy\operatorname{sech}^2(\beta xy)$ and the other contributes the nonnegative bracket term above. This also works on U(1), where the two choices of imaginary direction replace $h$ by $\cosh$. The sign sum here is independent for a single factor. It cannot be performed independently on factors sharing the same sign variable.
