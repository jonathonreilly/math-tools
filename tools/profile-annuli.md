---
name: Closing an exterior estimate through lower-dimensional profiles
does: Converts local norm exhaustion and limiting Hardy bounds into a uniform estimate through all intermediate radii.
use_when: Rescaling moves the coupling and the singular point supports a profile whose existence is still unknown.
kind: multiscale
field: Matrix quantum mechanics
status: proved
checked: CHECKED by Codex for the Hardy loss, dilation, overlap buffer and both cutoff errors. BFSS chart compactness and charge domains not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-unique-threshold-bound-state-of-the-SU-N-BFSS-model-September-24-2026/paper.pdf §§4–6, especially §6 intermediate scales and Hardy argument
found: 2026-12-28
---

## Statement

PROVED in the BFSS application. The following implication isolates its hypotheses. Let \(h>0,\ r=|x|\), and let \(D_h\) be first order on a radial-cutoff invariant Hilbert subspace of vector-valued \(L^2\). Assume a compact smooth graph core allowing annular localization, \(\|[D_h,f](x)v\|=|\nabla f(x)|\|v\|/\sqrt2\) for real radial cutoffs, and unitary dilation \(x=sy\) carrying \(rD_h\) to \(|y|D_{hs^3}\). Suppose on each fixed compact annulus every normalized sequence with \(h\to\infty\) and bounded graph norm has, along a subsequence, finitely many profiles \(u_j\) in Euclidean dimensions \(d_j\ge9\) with
\[
 \sum_j\|u_j\|^2=1,\quad |y|u_j\in H^1,\qquad
 \liminf\|D_h(rF_h)\|^2\ge\tfrac12\sum_j\|\nabla(|y|u_j)\|^2 .
\]
Extraction must apply to subsequences realizing the liminf. Then some finite \(R\) gives
\[
 \|rD_h F\|\ge 2^{-1/2}\|F\|\quad
 (\operatorname{supp}F\subset\{h^{1/3}r>R\})
\]
for compactly supported graph vectors. If \(\|F_h\|\le B,\ \|D_hF_h\|\le K\), then for \(L\ge1,\ M>e^LR\),
\[
 \|1_{\{Mh^{-1/3}<r<\epsilon\}}F_h\|
 \le\sqrt2(e^L\epsilon K+CB/L).
\]
The cutoff constant \(C\) is absolute.

## Why it works

CHECKED. Hardy on \(|y|u_j\) gives \(7/(2\sqrt2)\) after summation, and commuting \(r\) back costs \(1/\sqrt2\). This beats 1. Thus on \(1<r<e^A\) the bound with constant 1 holds beyond some \(H_A\). Take a squared partition of unity in \(\log r\) of width \(A\) and derivative square sum \(O(A^{-2})\). The cross term vanishes since \(\sum\chi_j\nabla\chi_j=0\). Choose \(A\) to lose at most \(1/2\) in the squared bound, then \(R>e^A H_A^{1/3}\) so even the lower edge of each intersecting window qualifies. A single cutoff with two log ramps of width \(L\) now proves the second estimate. Choose \(L\), then \(M\), then \(\epsilon\).

PROVED in the paper. For traceless matrices on an annulus a commuting configuration has at least two centers. Only smaller internal blocks occur, with center dimensions \(9(k-1)\). The second estimate for smaller blocks prevents norm loss. To identify the derivative on profiles, correct the transverse vacuum test by \(-h^{-1/2}E_\perp^{-1}\) times its perpendicular charge error, where \(\sqrt h E\) is the fast charge. This cancels order-one leakage before testing by duality. The full collapsed block is considered only after the annular estimate.

## Limits

Concentration on a zero set alone gives neither the equality of norms nor the gradient inequality across collision sets. The threshold may depend on block size. An exterior weighted bound does not imply an unweighted spectral gap.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — ARGUED, open. For a gauge-invariant coarse radius around a reducible configuration, test a single log window on the vacuum complement at fixed physical scale. Require both the derivative cost and the lower bound uniform in the mesh. Reject if a residual flat holonomy or a lost profile carries unit norm at small cost, or if the effective dimension fails the Hardy margin. Wilson transfer dynamics supplies no such first-order dilation law so far.
- BFSS scattering completeness — ARGUED, untested. The analogous first check is absence of intermediate cluster mass for positive-energy channel states. The zero-charge profile hypothesis would have to change.
