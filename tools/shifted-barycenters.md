---
name: Averaging overlapping windows of moving metrics
does: Turn a finite chain of changing comparison points into one point with an explicit endpoint loss.
use_when: The same transport recurs at each step and separate choices work locally but need to be made stationary.
kind: comparison
field: Teichmüller theory
status: proved
checked: Codex checked both matchings and the optimal endpoint coefficient by a translation example.
source: [Extremal dilatation and nonattainment on surfaces of infinite type](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.pdf) · §2.4 Theorem 2.3, pp. 6–8, equations (2.6)–(2.7)
found: 2026-12-29
---

## Statement

PROVED averaging step. Let $T$ be an isometry of a metric space admitting a symmetric $T$-equivariant barycenter of $N\ge1$ entries which fixes constant tuples and satisfies
$$d(\operatorname{bar}(u),\operatorname{bar}(v))\le N^{-1}\sum_i d(u_i,v_i).$$
Suppose $d(o,B_i)\le R$ for $0\le i\le N$ and $d(B_i,TB_{i+1})\le a$ for $i<N$. Then for $M=\operatorname{bar}(B_0,\ldots,B_{N-1})$,
$$d(o,M)\le R,\qquad d(M,TM)\le a+d(B_0,B_N)/N\le a+2R/N.$$
CHECKED extension. One may replace $a$ by the mean of individual step bounds. A nonexpanding transport suffices if it still commutes with the barycenter.

## Why it works

CHECKED. Put $M'=\operatorname{bar}(B_1,\ldots,B_N)$. Match in time order between $M$ and $TM'$ for the step costs. Match equal entries between $M$ and $M'$ for the single endpoint cost. Apply the triangle inequality through $TM'$. On the real line set $B_i=R-2Ri/N$ and let $T$ translate by $a+2R/N$. Each step costs $a$ and every point has the final displacement. Thus the loss cannot be improved from these data.

CITED barycenter in the source. Pulling all conformal structures to time zero puts them in determinant-one metrics with the same normalized pullback operator. Compactness is an additional step to attain an infinite-horizon bound.

## Limits

Changing transport with time invalidates the pairing unless a common frame is proved. An unbounded radius can exhaust the gain. I did not audit the analytic compactness arguments for the surface.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, open as a diagnostic for repeated blocking. Put successive positive comparison forms in one fixed gauge-invariant space and measure their log-order distance. First check barycenter compatibility and endpoint drift divided by the number of blocks. Linear drift exhausts any smaller margin. Simple unitary colour transport fixes the identity already for U(1), so this would need a strict nonabelian estimate on a different observable.
