---
name: Factorial bounds by charging a merging forest
does: Disjoint scale probes at k insertion sites yield a superexponentially summable bound after integration.
use_when: Collisions create inverse powers of distances and counting all nested clusters separately loses a factorial.
kind: counting
field: Near-critical percolation
status: proved
checked: Codex, checked the edge accounting, the short-edge integral and the dimension extension by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/From-critical-crossings-to-quenched-near-critical-universality-in-Voronoi-percolation-October-5-2026/critical-crossings-quenched-near-critical-universality-voronoi-percolation.pdf §5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/From-critical-crossings-to-quenched-near-critical-universality-in-Voronoi-percolation-October-5-2026/build/sections/05-expansion.tex#L182
found: 2026-12-22
---

## Statement

**PROVED** in dimension two. In a bounded box let \(k\ge1\) varying sites and \(J\) fixed roots be given. Virtually identify roots to a sink, run Kruskal in increasing distances \(\ell=\max(b,|x-y|)\) up to \(L\le1,\ 0<b\le L\), with deterministic tie breaks. Record accepted physical edges only. Each ungrounded component lives on \([u,v]\) from formation (initially \(b\)) until next merge or \(L\). Let \(D\) be its diameter. Assume

- \(A(r,R)\in(0,1]\), equal to one for \(r\ge R\), quasi-multiplicative within fixed factors for nested scales in \([b,L]\), with \(A(r,R)\ge c(r/R)^g,\ 1<g<2\) for \(r\le R\).
- A measurable kernel satisfies \(|K|\le C^k W\prod_{\rm lives} A(C_0\max(u,D),c_0v)\), with \(C_0\ge1,\ 0<c_0\le1,\ W\ge0\) fixed in location.
- The counting measure \(\sigma\) has bounded total mass and \(\sigma(B(y,t))\le C t^2\) for \(t\ge b\).

Then for fixed \(L,J\), writing \(a=A(b,L)\),
\[
 |K|\le C_1^k W a^k\prod_f\ell_f^{-g},\qquad
 \frac1{k!}\int |K|\,d\sigma^k\le C_2^k W a^k k^{-(1-g/2)k}.
\]
The integral may be restricted to distinct sites.

## Why it works

**CHECKED.** Moving the initial probe radius past the component diameter loses at most a constant per life times \(\exp(g\int_u^v1_{t<D}\,dt/t)\). Since \(D\le\sum_{\rm internal}\ell_f\) and an edge is internal to at most one active component at a time, total logarithmic cost before multiplying by \(g\) is at most \(\sum_f\int_{\ell_f}^\infty\ell_f\,dt/t^2\le k\). Write \(A(u,v)\asymp A(u,L)/A(v,L)\). Every accepted edge leaves exactly one inverse factor. There are at most \(2k\) lives.

At \(s=k^{-1/2}\), each long edge costs at most \(k^{g/2}\). For \(j\) short edges overcount by \({(k+J)^2\choose j}\). Integrate leaves, keeping the sole possible root of each tree fixed. Dyadic shells give \(Cs^{2-g}\) per edge. Relative to charging all long edges this saves \(k^{-j}\). The binomial sum is \(\le(1+1/k)^{(k+J)^2}\), only exponential. Divide by \(k!\).

**PROVED** in the application by expanding the entire bit history at times \(t_i\) from one uniform mark as a fair constant history plus \(q_e w\), for thresholds \(1/2+q_et_i\) in \([0,1]\), \(q_e>0\). In increasing order \(w\) assigns \(\min t_i\) to all ones, \(-\max t_i\) to all zeros and successive time differences to the intervening histories. Its zero mass forces a possible influence per selected coordinate, even when the witnessing settings differ. This gives arm tests on disjoint buffers, using only fair colors. With site density \(m_e\) and \(m_e q_e a=O(1)\), selecting both independent replicas at one site pays an extra \(q_e\).

## Limits

I did not verify the geometric localization or arm bounds. **CHECKED** under the corresponding \(d\)-dimensional hypotheses the same integration with \(s=k^{-1/d}\) gives exponent \(1-g/d\) for \(0<g<d\). At \(g=d\) even a single radial integral can diverge logarithmically.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Test a centered plaquette response after subtracting the common extensive contribution. Demand a disjoint-shell bound before integrating, then check whether the residual collision exponent is strictly below four in the bulk or three on a cut. A marginal logarithm or a constant exponential in cutoff kills this use. The forest estimate creates no cancellation.
- **ARGUED · Near-critical universality on other planar lattices (2026-12-22), untested.** Start with the one-site necessity of arms on empty buffers. Interactions among marks can invalidate the centered product expansion.
