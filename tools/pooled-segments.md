---
name: Joint coefficient and crossing deficit
does: Bound an arbitrary displacement outside a finite head by twice the square root of the squared-radius deficit.
use_when: Several atomic representations nearly saturate a common functional but their signed boundary masses cancel.
kind: bound
field: Banach space geometry
status: proved
checked: CHECKED by Codex by expanding both budgets, comparing independent samples and tracking the graph normalization.
source: [Finite representations and boundary cancellation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-lenses-in-segment-spaces-September-27-2026/build/sections/atomic.tex) · [Joint budget theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-lenses-in-segment-spaces-September-27-2026/build/sections/joint-budget.tex) · [Slopes and quadratic loss](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diamond-distortion-from-midpoint-and-tree-energies-September-27-2026/build/sections/metrics.tex)
found: 2026-12-22
---

## Statement

PROVED · Use the real word tree $\mathbb N^{<\omega}$ or the disjoint forest of its height-$h$ truncations, one for each $h\ge1$. Complete finite arrays in the test norm $\rho(p)=\sup(\sum_i p(S_i)^2)^{1/2}$ with $p(S)$ the sum over an ancestor interval and the supremum over finite disjoint families. In the closed coordinate span of its dual take a finite ancestral head $H$, its coordinate projection $P$, and $Q=1-P$. Then
$$
Px=x,\quad \|x\pm y\|\le R \implies \|Qy\|\le2\sqrt{R^2-\|x\|^2}.
$$
$Py$ is unrestricted. Hence a depth-$k$ graph formed from one edge by replacing each edge by countably many two-edge paths of half-length edges has all-pairs distortion $D$ in this space satisfying $D^2\ge1+k/4$.

## Why it works

Cut down to a finite ancestral superset of the supports. The radius-$R$ ball is the convex hull of sums $A=\sum a_i1_{S_i}$ on disjoint intervals with $\sum a_i^2\le R^2$ by equality of support functions. Sample a fair sign $\sigma$, then an atom of conditional mean $x+\sigma y$. Put $r=\|x\|>0$, choose unit head test $p$ norming $x$, and replace each coefficient by $b_i=rp(S_i)$. With $\eta=E\sum(a_i-b_i)^2$, $L=r^2-\sum b_i^2$, $\theta=EL$, expansion gives $\eta+\theta\le R^2-r^2$ since $E A(p)=r$.

At each first exterior vertex $g$ record the crossing $b_g$ or zero. The error there has squared sum at most $\sum(a_i-b_i)^2$ and $EA$ vanishes there, so $\|Eb\|_2^2\le\eta$. Compare two independent samples. Opposite crossing sums $b,b'$ have nested heads. Split the longer at the shorter, gaining $2(b')^2-2bb'$ if the latter has sum $b'$. Each interval is cut at most once. Hence
$$
\|E|b|\|_2^2-\|Eb\|_2^2=2E\sum_{b_gb'_g<0}|b_gb'_g|\le2\theta.
$$
The tail is an $\ell_2$ sum of subtrees because disjoint tests combine freely. Each replacement tail there is one interval times $b_g$. Recover $Qy=QE(\sigma A)$ at cost $\sqrt\eta+\sqrt{\eta+2\theta}\le2\sqrt{\eta+\theta}$. Contractive ancestral exhaustion handles the limit and $r=0$ follows directly.

CHECKED · Normalize lower Lipschitz factor to one. Child slopes are $x\pm z_i$, where $x$ is the parent slope and $\|z_i-z_j\|\ge2$. Approximate $x$ on a finite head and take two deviations close there. Their half-difference stays in the same lens by convexity and has tail norm at least $1-o(1)$. Thus the supremum squared slope rises by at least $1/4$ per level.

## Limits

The comparison is on the pooled law, with independent copies. It need not hold conditional on each sign. Infinite branching is used for arbitrarily close projected deviations. The infinite-tree space is only the coordinate closure.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED A possible test for cancellation of signed boundary amplitudes. First require a refinement preserving admissibility and paying twice every negative product. Intersecting plaquette sheets have no such nested heads in general. No direct application seen.
