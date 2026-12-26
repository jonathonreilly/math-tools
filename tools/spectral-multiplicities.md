---
name: Pressure stability under spectral multiplicity changes
does: Bounds a change of Haar-averaged pressure by relative errors in eigenvalue counts even for large operator-norm changes.
use_when: Eigenvalues are quantized into common bins but the counts disagree and edge outliers may matter.
kind: bound
field: Random matrices and spin glasses
status: proved
checked: CHECKED by Codex by endpoint differentiation and a small-ball union bound. No assertion of optimal constants.
source: https://github.com/openai/math/blob/25d68c071b/preprints/All-temperature-pressure-for-orthogonally-invariant-Ising-spin-glasses-September-25-2026/paper.pdf §7, multiplicity comparison and the unbounded-support counterexample
found: 2026-12-22
---

## Statement

**PROVED.** For a fixed probability \(\pi\) on \(\{-1,1\}^N\), Haar \(U\in O(N)\), and real diagonal \(\Lambda\), set \(P=N^{-1}\log E_\pi e^{(U\sigma)^T\Lambda(U\sigma)/2}\). If two spectra have identical distinct labels of diameter \(L\) with all multiplicities \(k_a,\tilde k_a>0\), then
\[
 |E_U P(\Lambda)-E_U P(\tilde\Lambda)|\le
 \tfrac L2\max_a\frac{|k_a-\tilde k_a|}{\min(k_a,\tilde k_a)} .
\]

## Why it works

**CHECKED.** Align the common axes per group. Interpolate the residual diagonal entries linearly. Convexity sandwiches the pressure increment between its endpoint derivatives. In each endpoint group, row rotations leave the expected Gibbs squared coordinates exchangeable. Thus changed coordinates carry exactly their count fraction of the group's expected squared norm. The total norm squared is \(N\). Bounding only these two derivatives avoids a symmetry assumption in the interior.

## Limits

**PROVED counterexample, CHECKED.** For uniform spins take midpoint quantiles \(\log((j-1/2)/N)\), \(1\le j\le N\), and replace just the lowest by \(-e^{N^2}\) in odd dimensions. The empirical law still tends to density \(e^x\) on \(x\le0\), and all entries stay in its support. At even sizes Jensen and midpoint comparison give \(-1/2\le P\le0\). For a uniform unit vector \(v\), the projection \(v\cdot\sigma\) has density proportional to \((1-u^2/N)^{(N-3)/2}\) on \(|u|<\sqrt N\), uniformly bounded near zero for \(N\ge3\) by integrating over \([-1,1]\). The chance any spin has projection below \(e^{-2N}\) in absolute value is at most \(C2^Ne^{-2N}\), summable. Almost surely the odd pressures eventually satisfy \(P\le-e^{N^2-4N}/(2N)\). A single unbounded negative outlier defeats convergence.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed as a pressure estimate.** Even a relative count error of order \(D^{-1}\) in an analogous volume-normalized estimate would cost \(D^3\) in log mass. A residual constant in \(\log Z(D)\) alone contributes fifteen times that constant to the defect. The rare-direction example warns against discarding exceptional states by their fraction.
