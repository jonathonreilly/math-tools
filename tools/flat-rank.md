---
name: From local restriction thresholds to global rank
does: Bound a joint restriction rank by summing local ranks discounted by the number of forcing neighbors.
use_when: Vanishing on a few incident objects forces vanishing on one more, but a global interpolation bound demands many independent constraints.
kind: local-to-global
field: Incidence geometry
status: proved
checked: Codex derived the random-order version independently and checked the threshold including the strict inequality.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-higher-dimensional-Erdos-distinct-distances-conjecture-September-23-2026/paper.pdf (Reduction, final sampling proposition) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-higher-dimensional-Erdos-distinct-distances-conjecture-September-23-2026/build/sections/reduction.tex#L455-L521
found: 2026-12-28
---

## Statement

PROVED in the paper by one sample in the high minimum degree regime. CHECKED below is a finite variant removing the need for simultaneous concentration.

Let \(V\) be a finite dimensional vector space over any field and \(R_v:V\to W_v\) linear maps of ranks \(b_v\) for finitely many vertices. At vertex \(v\) specify \(d_v\) distinct other vertices as neighbors. For an integer \(0\le t_v\le d_v+1\), assume that \(R_u f=0\) at any \(t_v\) neighbors implies \(R_v f=0\), for every \(f\in V\). Then
\[
\operatorname{rank}(R_v)_v\le\sum_v b_v\,\frac{t_v}{d_v+1}.
\]
For restrictions of degree-\(\le D\) polynomials to affine \(s\)-flats take \(b_v\le {D+s\choose s}\). If every nonzero restriction vanishes on at most \(B\) neighbor intersections, take \(t_v=\min(d_v+1,\lfloor B\rfloor+1)\), counting neighbors with multiplicity if intersections coincide.

## Why it works

CHECKED. Expose vertices in uniform random order. The incremental rank is the rank of \(R_v\) on the common kernel of previous maps. This is zero after \(t_v\) neighbors and at most \(b_v\) otherwise. The rank of \(v\) within its own closed neighborhood is uniform, giving the fraction displayed. Sum the expectations. No independence among different neighborhoods is needed.

In the manuscript, equal distances give adjacent pair flats in skew-matrix coordinates. Polynomial concentration on one flat gives \(B=O(A^{d-1})\), while global Hilbert rank is at least a constant times the sum of flat ranks. Minimum degree divided by \(A^{d-1}\) diverges. The formula gives a contradiction even if that divergence is slow.

## Limits

A rank lower bound on the entire union is indispensable. Identical nonzero scalar maps on a complete graph attain equality at threshold one. Approximate vanishing needs condition numbers. I did not verify the geometric concentration estimates in full.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Recovering local polynomial observations would bound a dimension. It would leave spectral weights and the conditioning of recovery uncontrolled.
- Planar unit distances (2026-12-28) — ARGUED, open application. Check if typical intersection traces are distinct and determine a polynomial before the available degree reaches the local valency. Repeated intersections can consume the entire saving.
