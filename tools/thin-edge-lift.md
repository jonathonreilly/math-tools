---
name: A thin edge lifting with zero value and prescribed divergence
does: Isolate a derivative jump with constants uniform when thickness is smaller than the mesh.
use_when: A residual pairs with divergence on an edge and other edge traces would contaminate the test.
kind: bound
field: Mixed finite elements
status: proved
checked: Codex checked the support, divergence trace and three scaling exponents by hand.
source: https://arxiv.org/pdf/2612.36658v1 Lemma 4.9 pp. 20–21 and Appendix A p. 29
found: 2026-12-28
---

## Statement

PROVED. In a shape-regular planar triangulation let \(e\) be an interior edge or a straight hard-clamped or hard simply supported edge, of length \(h\). Fix a unit normal \(n\), outward at the boundary. For \(J\in P_{k-1}(e)\), fixed \(k\ge3\), and \(\delta=\min(h,\sqrt{\lambda_t})\), \(\lambda_t>0\), there exists a vector field \(\Psi\in H^1\) with \(\mathrm{div}\Psi\in H^1\), supported in the adjacent triangles. It vanishes on every mesh edge. Its divergence vanishes on the other edges and equals \(2\delta\beta_e J\) on \(e\), with \(\int_e\beta_e J^2\asymp\|J\|_{L^2(e)}^2\). Moreover
\[
 \|\Psi\|_2+\delta|\Psi|_{H^1}+\delta^2|\mathrm{div}\Psi|_{H^1}
 \lesssim\delta^{5/2}\|J\|_{L^2(e)} .
\]
Constants depend on degree, shape regularity and fixed cutoffs.

## Why it works

Use arclength \(s\) and signed distance \(r\). Choose smooth nonnegative nonzero \(\beta\) supported compactly in \((1/4,3/4)\) and smooth \(\chi\) compactly supported in a sufficiently short interval about zero with \(\chi(0)=1\). Set \(\beta_e=\beta(s/h)\) and
\[
 \Psi=2\delta\beta_e J(s)\,r\chi(r/\delta)n .
\]
Use the inner half-strip at the boundary. CHECKED the normal derivative alone survives on the edge. The normal \(L^2\) cost of \(j\) derivatives of \(r\chi(r/\delta)\) scales as \(\delta^{3/2-j}\) for \(0\le j\le2\). Tangential derivatives cost \(h^{-1}\le\delta^{-1}\) by polynomial inverse estimates. Finite-dimensional norm equivalence on the middle interval gives the lower pairing.

## Limits

Arbitrary \(L^2\) jumps may concentrate outside the cutoff. Free boundaries disallow the prescribed divergence. The additional soft-boundary reliability argument is expressly left incomplete in the source on p. 14.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. An unweighted second derivative still loses scale and there is no continuum edge-trace interface for the requested pressure.
