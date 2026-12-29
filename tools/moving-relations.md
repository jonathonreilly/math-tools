---
name: Packing a grid with moving low-height relations
does: Bounds the population of a bin even when each tuple has a different exceptional polynomial.
use_when: A determinant argument produces a relation whose coefficient bound grows with the cutoff.
kind: counting
field: Diophantine geometry
status: proved
checked: CHECKED by Codex — grid proof and the height budget by hand
source: https://github.com/AndrewVSutherland/ecq-conductor-count/blob/586ef9390a4645915ca6794c80fd1071c0ca0c30/PROOF.md §§4–6 (Cluster, Family, Packing)
found: 2026-12-28
---

## Statement

PROVED (packing step, with the simple slot bound). Let $S\subset\mathbb Q$, $n,D,H\ge1$ integers. For every ordered $n$-tuple of distinct elements suppose some nonzero integral polynomial of total degree at most $D$, coefficient magnitudes at most $H$, vanishes on it. With $M=(D+1)^n$,
$$|S|\le D(2H+1)^M.$$
In particular for $H=\lfloor e^{b_0}Y^{\gamma/M}/3\rfloor\ge1$ the cost is at most $D e^{Mb_0}Y^\gamma$.

## Why it works

CHECKED. Put every allowed nonzero polynomial into one product. Repeated entries cost nothing since the list contains coordinate differences. The product is nonzero over a field. On any grid with more points per axis than its degree, successively interpolating in one variable forces all its coefficients to vanish, a contradiction. Use finite subgrids for infinite $S$.

PROVED in the application. For reduced fractions $x_i\in(0,1/2]$ the graph includes $x_i,1-x_i$ and differences to a least-denominator anchor $x_j$. If the log coordinates span width $w\le1$, subtracting the anchor column gives $n-1$ factors $2w$ in the real determinant. Finite-place tests need only the first two sets of columns. At rank 627 the choice $w=e^{-B}Y^{-627/626}$ cancels a loss $Y^{627}$. The short-tangent alternative then leaves small relations. Budget the log coefficient size inversely in $M$ before taking the product.

## Limits

All tuples must be covered. Bounded degree alone is useless. The short-tangent theorem is CITED here. I did not replay the conductor development or verify all local counts.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. There is no bounded-height polynomial relation for every tuple of Wilson configurations.
- Effective uniformity of rational points on curves (2026-12-28). ARGUED, open. Test whether a determinant bound saves the factor $M$ in the coefficient exponent in each height bin.
