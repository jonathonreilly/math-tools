---
name: Approximating any lattice by ones with a dual coordinate product bound
does: Approximates a prescribed basis at fixed covolume while retaining a uniform-in-translation box discrepancy estimate for each approximant.
use_when: The target lattice lies on coordinate hyperplanes in frequency space and an arbitrarily small shape perturbation is allowed.
kind: construction
field: Geometry of numbers
status: proved
checked: Codex checked the real-root construction, denominator dependence, dyadic count and summability.
source: https://doi.org/10.5281/zenodo.25646307 §3 and Appendix A, Lemmas 3.1–3.2, pp. 7, 12–14
found: 2026-12-27
---

## Statement

**PROVED** For any real \(d\times d\) matrix \(B\), \(d\ge2,\ |\det B|=1\), and any tolerance \(\epsilon>0\), there is \(B'\) within \(\epsilon\) in operator norm with \(|\det B'|=1\), and \(c>0\) such that
\[
\prod_{i=1}^d|k_i|\ge c\qquad (0\ne k\in B'^{-t}\mathbb Z^d).
\]
For this \(B'\), every shift \(x\), dilation \(\alpha\ge1\), \(T\ge2\) and axis-aligned box \(Q\) of side lengths at most \(T\),
\[
\big|\#((x+\alpha B'\mathbb Z^d)\cap Q)-\alpha^{-d}|Q|\big|
 \le C_{B'}\log^d(2T).
\]
Open, closed and half-open faces are allowed.

## Why it works

**CHECKED** The polynomial \(\prod_{j=1}^d(X-4j)-2\) is Eisenstein at two. Values at \(4r+1,\ 0\le r\le d\), alternate because the product there has magnitude at least three. With its real roots form the Vandermonde matrix \(E\) of powers \(0,\ldots,d-1\). Approximate \(E^{-1}B^{-t}\) by a nonsingular rational matrix \(Q_0\) with common denominator \(D\). Put \(\lambda=|\det(EQ_0)|^{-1/d}\) and \(B'=(\lambda EQ_0)^{-t}\). The coordinate product on a nonzero dual vector has magnitude at least \((\lambda/D)^d\) by the integral norm of the corresponding nonzero algebraic integer.

**CHECKED** Scale back to \(\alpha=1\). Smooth outer and inner boxes by a product mollifier of radius \(T^{-d}\), costing \(O_d(1)\) volume. On dyadic frequency rectangles with coordinate upper widths \(a_j=2^{m_j}/T,\ m_j\ge0\), Poisson summation costs \(O_d(\prod a_j^{-1})\) per point before smoothing. Nonempty rectangles off zero have \(\prod a_j\ge c\). Cut each orthant into \(O_d(\prod a_j/c)\) slabs of volume less than \(c\). Two points in a slab would violate the product bound on their difference. This cancels the Fourier cost. The mollifier leaves \(O_d(\log T)\) scales per coordinate plus a geometric tail.

## Limits

**CHECKED** The denominator can explode with accuracy. The limit in box size must be taken separately for each lattice. A prescribed lattice with a nonzero dual point on a coordinate hyperplane does not itself qualify.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no use seen. Perturbing the Wilson regulator and losing uniformity in that perturbation would require a separate comparison.
- **ARGUED** Optimal point energies on homogeneous manifolds (2026-12-27), worked in the source in conjunction with [neutral tiles](neutral-lattice-tiles.md).
