---
name: Two synchronized entropy sweeps for point-line incidences
does: Bound a sum of conditional mutual informations by the sum of the vertex entropies.
use_when: A pairwise correlation can be certified before reaching a point in two compatible reveal orders.
kind: counting
field: Incidence geometry and information theory
status: proved
checked: CHECKED by Codex via conditional chain rule and nesting of the two geometric prefix families.
source: [118 · point and line sweeps](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000118-secret-sharing-superlinear-shares/tex/plane.tex#L1-L45)
found: 2026-12-22
---

## Statement

**PROVED** by the incidence argument, stated here in its entropy form. Take finite sets of distinct real planar points and distinct lines. Rotate so all point abscissas are distinct and lines are nonvertical. Attach a finite random variable $X_v$ to each point or line and auxiliary data $W$, all jointly distributed. For each incidence $(p,\ell)$ set $K_{p\ell}$ equal to the points strictly right of $p$ on or above $\ell$. At $p$ order the incident lines by decreasing slope. Let $F_{p\ell}$ be the preceding $K$ in that order or the empty set at the start. Then
$$
\sum_{p\in\ell} I(X_p;X_\ell\mid W,X_{F_{p\ell}})
\le\sum_v H(X_v\mid W)
$$
where the left sum is over all incidences and $X_A$ denotes the tuple indexed by $A$.

## Why it works

**CHECKED.** Omit $W$ everywhere. Add $X_{K\setminus F}$ to the second argument of the mutual information and expand in that variable first. This charges at most
$$
H(X_p\mid X_F)-H(X_p\mid X_K)
+H(X_\ell\mid X_K)-H(X_\ell\mid X_K,X_p).
$$
The first drops telescope at the point since lowering slope grows the wedge. For a fixed line, reveal points on or above it in order of decreasing abscissa. Just before reaching $p$ the prefix is exactly $K$, so all second drops are disjoint. This avoids any monotonicity assumption on conditional mutual information.

## Limits

An arbitrary conditioning set will not work. The two orders must reach the same intermediate prefix. The plane argument does not provide such orders over finite fields. The statement still works abstractly whenever the two chains have these nesting and disjointness properties.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** On a two-dimensional section try discretized local marks and line observables. First check whether conditioning on the previous wedge preserves the proposed information lower bound. A single shared bit can make all subsequent terms vanish. No direct use for the full transfer trace is apparent.
