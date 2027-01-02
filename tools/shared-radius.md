---
name: Poincaré extrapolation by a shared random radius
does: Transfer metric Poincaré estimates between moments with constants independent of graph degree.
use_when: One controls cuts or high moments on a finite chain and large distances spoil a direct comparison.
kind: comparison
field: Metric geometry
status: proved
checked: Radial loss, threshold integral and two centering bounds by Codex (hand check)
source: https://hexagonmath.org/2612.09531v1 §§2–5, especially §4
found: 2026-12-29
---

## Statement

PROVED. Let $A$ be a symmetric stochastic matrix on $n\ge1$ points and $X$ any pseudometric space. Write $P_s(C)$ if for **every** map $x$ into $X$,
$$n^{-2}\sum_{ij} d(x_i,x_j)^s\le C n^{-1}\sum_{ij} A_{ij}d(x_i,x_j)^s.$$
For $0<p\le1$, $q\ge p$, $t=q/p$, $C\ge0$,
$$P_q(C)\Rightarrow P_p(D(t)C),\qquad P_p(C)\Rightarrow P_q(U(t)C^t),$$
where $D(t)=\max\{8,(4/3)^t(6^{t-1}+3^t)\}$ and $U(t)=3^{t-1}[2(2^{2t-2}t)^t+1]$. For $1<p\le q$ compose the two moves through 1.

## Why it works

CHECKED. Use $d^p$ as distance. Testing two values gives the scalar cut bound at cost $C$ at either exponent, hence scalar first moments by integrating levels. Zero diameter is trivial. Let $\mu>0$ be mean pair distance and $r_i$ the radii about a vertex of minimal mean radius $m\le\mu$. If $S=E|r_i-r_j|\ge\mu/8$ for independent uniform indices, use that scalar bound. Otherwise collapse all radii beyond the **same** uniform $R\in(2\mu,3\mu]$ to the center. Mean displacement is at most $2E(r-m)_+=E|r-m|\le S$. Thus the mean pair distance stays at least $3\mu/4$. An edge of length $a$ contributes at most $(6\mu)^{t-1}a$ when retained, and at most $(3\mu)^t$ on separation, whose probability is at most $a/\mu$. Apply $P_t$ and Jensen, then cancel $\mu^{t-1}$.

For ascent, center a scalar function to $g$. Apply the cut integral to $\operatorname{sgn}(g)|g|^t$. Its two-point differences dominate $2^{1-t}|\Delta g|^t$ and are at most $t|\Delta g|(|g_i|+|g_j|)^{t-1}$. Hölder and stationarity yield $\|g\|_t\le 2^{2t-2}t C\|\Delta g\|_{t,A}$. Apply this first to each distance row, then to the row means. Both are 1-Lipschitz. Bound the global mean by $P_1$ and sum the three terms.

## Limits

The hypothesis must allow both two-point tests and collapsed maps. $D(2)=80/3$ and $U(2)=387$. Power losses can amplify cutoff dependence. CITED formalization in §6 was not replayed.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, open. On a finite approximation to a reversible physical-time block chain seek uniform cut control for invariant sets, then lift to quadratic moments. Kill the route if even one balanced invariant cut has vanishing crossing flow on refinement. No cut bound, continuum passage or multiplicity estimate supplied.
