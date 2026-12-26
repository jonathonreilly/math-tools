---
name: Ordered avoidance tests on both ends of one renewal jump
does: Bound the joint cost of two adjacent-path tests when their obstacles share one large irreducible bridge.
use_when: Multiplying single-end costs would pay for the same random object twice and lose control of many turns.
kind: bound
field: Planar statistical mechanics
status: proved
checked: Codex checked the occurrence measure, normalization of the paired recursion and order of integration. The planar hairpin reconstruction and every geometric case have not been independently verified.
source: 237.04 definitions and ordered probes https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/05_probes.tex#L31-L187 · 237.04 two hairpins https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/05_probes.tex#L396-L550 · 237.04 usable renewals and induction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/05_probes.tex#L555-L907 · 237.04 many simultaneous tests https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/07_slow.tex#L546-L722
found: 2026-12-22
---

## Statement

**PROVED** Use the honeycomb dual of the unit triangular tiling. A strict bridge runs between edge midpoints on the two horizontal edges of a strip of \(J\) bands, stays strictly inside otherwise and visits each vertex at most once. It is irreducible if no intermediate level is crossed exactly once. For a fixed launch port, the law on irreducibles is \(\nu(I)=(2+\sqrt2)^{-|I|/2}\), with length counted in vertices. Concatenate iid shapes. Let \(\mathcal Q_h\) stop at the first renewal of height at least \(h\), and let \(\mathcal R\) give each finite sequence, including the empty one, its product weight. Heights are measured in bands.

For neighboring launches define \(E_h(O,A)\) to require disjointness below \(h\) and both the left path's minimum and maximum horizontal coordinate at every level below \(h\) to be at most the corresponding extrema of the right path. Either path can play the obstacle. Write
\[
 b_h(I;L)=\int_{\mathrm{ht}(P)<h/L}\!\! d\mathcal R(P)
 \int \mathbf1_{E_h(PI,A)}\,d\mathcal Q_h(A).
\]
Use the appropriate inward orientation \(I^{(i)}\) of the same irreducible at each of its ends, with translation fixed by the prefix \(P\). For some fixed \(L>1,C\), dyadic \(r\) and integers \(1\le h,h_i\le r\),
\[
 (\mathcal Q_h\otimes\mathcal Q_h)(E_h)\le Ch^{-3/4},\qquad
 \sum_{r\le J(I)<2r}\nu(I)\prod_{i=1}^2 b_{h_i}(I^{(i)};L)
 \le Cr^{-3/4}.
\]
With one factor \(b_h\) and restricting maximum horizontal displacement from launch to \(\ge dr\), \(d\ge0\), the bound is \(Cr^{-3/4}(1+d)^{-5/4}\). The paired estimate imposes no avoidance between the two tests.

## Why it works

**PROVED** Freeze an obstacle and a short regular history. Before conditioning on continued order, remove a small probability of worker futures. On survival the rest offer \(\gtrsim h^{3/4}\) renewal choices with lateral clearance. The sum of suprema of the endpoint kernels above \(eh\) is bounded by the telescoping strip-mass differences, so few endpoints graze the opposite path. Count occurrences under \(\mathcal R\), with unused futures integrating to one or less.

Put a long arch and a returning bridge at each chosen endpoint, giving one longer bridge. In the second moment compare two representations of this same output. Nearby turns recover the same junction. Distant turns leave a common inner irreducible at dyad \(r\) or \(r/2\) plus outer pieces bounded by the one-sided estimate. For the two-end mass \(X_r\) of qualified choices, with \(\alpha=3/4\), the paper obtains
\[
 (X_r r^{2\alpha}\prod h_i^{1/2})^2
 \lesssim r^{3\alpha}\prod h_i^{7/4}(X_r+X_{r/2}).
\]
Terms outside the domain are omitted. **CHECKED** Dividing by the scale factors gives \(V_r^2\le C(V_r+2^\alpha V_{r/2})\) for \(V_r=X_r r^\alpha/\prod h_i^\alpha\). A constant \(\ge C(1+2^\alpha)\) closes this recursion. Dividing by the successful multiplicities removes both \(h_i^\alpha\) factors.

**PROVED** Large early histories are charged by \(\sum\min(1,(J+W)/h)\) with horizontal extent \(W\). Order the births of the charged jump and the long obstacle, retain only a smaller test measurable before the later restart, then sum fresh charges. The coefficient on the previous paired bound is \(O(L^{-\alpha}+\delta C_L)\). Choose \(L\) large before choosing the regular-history failure tolerance \(\delta\) small.

## Limits

This is a geometric theorem, not a consequence of the one-jump tail alone. In a chain, first integrate free middle heights uniformly in the end variables. Assign each large jump once to a tail, a one-end test or a paired test. Only disjoint sets of underlying variables may multiply. Replacing order up to renewal stops by disjointness up to first hits gives a separate bound \(Ch^{-3/4}(1+\log h)^2\) in the manuscript.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A common flux segment cannot be priced twice, but a four-dimensional gauge configuration supplies neither planar ordering nor the renewal law needed for the joint bound.
- Planar self-avoiding walk universality (2026-12-22) — ARGUED, open. Test for a replacement for the summed endpoint variation bound before transporting the geometry to the square lattice.
