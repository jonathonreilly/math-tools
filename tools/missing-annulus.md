---
name: Missing annuli for marked chaos coefficients
does: Bound global low-degree chaos by derivatives with an empty annulus and bounded inner degree.
use_when: Control is available on small neighborhoods conditional on the entire far exterior.
kind: multiscale
field: Spin-glass fluctuations
status: proved
checked: CHECKED by Codex — checked disjointness of descendants and the degree multiplicity in the derivative.
source: https://hexagonmath.org/2612.05716v1 — §4, Quantiles and a missing range of distances, Counting marks
found: 2026-12-22
---

## Statement

PROVED. Put $k\ge1$ marks, with repetitions, in a metric space. Take $0<s_j\le r_j$ with $\sum_{i<j}r_i<s_j/2$ for $j=1,\ldots,n$. Count as $b_j$ each mark with no mark at distance in $(s_j,r_j]$ and fewer than $2^j$ marks in its closed $s_j$ ball, including itself. Then
$$2^n\le k+\sum_{j=1}^n2^j b_j.$$
Consequently for a Sobolev function $F$ of finitely many independent standard Gaussians indexed by metric points, with orthonormal Hermite coefficients, and $K\le2^{n-1}$,
$$\sum_{1\le|\alpha|\le K}|\alpha|\widehat F(\alpha)^2\le
\sum_j2^j\sum_e\|P_{ej}\partial_e F\|_2^2.$$
Here $P_{ej}$ averages out the annulus around $e$ and projects onto degree at most $2^j$ inside the small ball, leaving the exterior unrestricted.

## Why it works

Start a request of weight $2^n$ at any mark. At level $j$ split equally between it and a mark in the annulus if possible. Otherwise spend $2^j$ nearby marks or charge $b_j$. At level zero spend one mark. CHECKED. Descendants move by at most the sum of smaller radii, so sibling regions cannot spend the same mark. For a multi-index place $\alpha_e$ marks at $e$. Each counted location contributes $\alpha_e\widehat F(\alpha)^2$ after differentiation. Since $2^n-|\alpha|\ge|\alpha|$, summation gives the display.

## Limits

The combinatorics gives no projection bound. The paper obtains one after Gaussian quantile transport, clipping and smoothing with the Jacobian factor. Its full log-rate optimization and rotation theorem are unchecked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open. Test a Peter–Weyl support expansion of a slice observable, charging one mark per nontrivial link. First try to control the empty-annulus projection conditional on distant variables without an area prefactor. Gauge invariance alone leaves small closed loops intact.
