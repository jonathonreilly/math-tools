---
name: Adaptive masks from deterministic square sums
does: A sparse count of unresolved cells extends a deterministic energy estimate to randomly chosen signed weights simultaneously over labels.
use_when: A random path chooses coefficients from the same data as the field, so conditioning on the choice destroys orthogonality.
kind: bound
field: Voronoi percolation
status: proved
checked: Codex, rederived the maximum bound and threshold on the refinement exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/paper.pdf §7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/build/sections/06-actual-arcs.tex#L646
found: 2026-12-22
---

## Statement

**PROVED** (sufficient form). For a finite family of signed or complex atomic measures \(X_\lambda\) and deterministic nested partitions at scales \(s_j=2^{-j}h\), \(0<h<1\), let \(f_D\) be the value of a Lipschitz test \(f\) at the cell center. Allow partitions fixed conditionally on geometry. On an event \(G\), for each label stop each branch when an adaptive coefficient \(a_\lambda\) is constant on the occupied sites of its cell. Let \(N_j\) count distinct cells visited at level \(j\) by **any** label, zero off \(G\). Suppose for all fixed levels, with bounds also allowed in microscopic limsup,
\[
 \mathbb E N_j\le C h^{-2+c}2^{-cj},\quad
 \mathbb E 1_G B_j\le C,\qquad
 B_j=\sum_{D,\lambda}\left(|X_\lambda(1_D)|^2+
 s_j^{-2}|X_\lambda(1_D(f-f_D))|^2\right)
\]
for some \(c>0\). Assume \(|a_\lambda(D)-f_D|\le C r_h\) on stopped cells, \(r_h\ge h\). Then for \(J\ge1,t>0\),
\[
 P(\max_\lambda |X_\lambda(f-a_\lambda)|>t)
 \le P(G^c)+C h^{-2+c}2^{-cJ}+C t^{-1}r_h h^{-1+c/2}.
\]
Thus \(r_h=h^{1-\kappa},\ 0<\kappa<c/2\), and vanishing exceptional probability suffice, choosing finite depth before the microscopic limit.

## Why it works

**CHECKED.** A mixed terminal implies \(N_J\ge1\). Otherwise for any label Cauchy–Schwarz on stopped cells gives at most \(C r_h\sqrt{N_jB_j}\) at level \(j\). This already bounds the maximum. Cauchy–Schwarz in probability and a geometric sum finish the estimate. In the paper differently labeled visits inside a small cell force two departures to distant pins. Their probability costs \((s_j/h)^{2+c}\), and a separate outer arm costs \(h^c\). Multiplying by \(O(s_j^{-2})\) candidates gives the sparse count.

## Limits

Estimate the full deterministic-mask energy before selecting any rim. The source uses an unnormalized restriction to good configurations. I did not check the near-return arm exponent or the pin construction. At the borderline exponent the geometric series can diverge.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try adaptive coarse regions for signed responses only if a deterministic square sum is already available. Replace 2 by the dimension of the cut and require \(r_h\sqrt{\mathbb E N_0}\to0\). Dense unresolved seam cells immediately fail.
- **ARGUED · Random triangulation crossing universality (2026-12-22), open.** Test for a near-return exponent strictly above two in an embedding admitting the deterministic energy bound.
