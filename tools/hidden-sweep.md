---
name: Hiding a sparse cut from every eigenvector sweep
does: Build weighted graphs whose normalized Laplacian has simple spectrum but every single-mode threshold cut is poor.
use_when: An algorithm relies on sorting by one eigenvector even when allowed to inspect all of them.
kind: counterexample
field: Spectral graph theory
status: proved
checked: Assistant checked resonance, diagonal cancellation and the order of the normalization error
source: https://arxiv.org/pdf/2612.36995 Thm 1.1, §§3–4 pp. 6–12, Table 1 and Appendix A (PDF pp. 19–23)
found: 2026-12-29
---

## Statement

PROVED. For every sufficiently large odd \(n\) there is a weighted simple graph on \(2n\) vertices with simple normalized Laplacian spectrum. Every nonconstant-mode threshold cut by \(v_i/\sqrt{d_i}\), for a nonzero eigenvalue of \(I-D^{-1/2}AD^{-1/2}\), has conductance at least \(n/22\) times optimum. Conductance is crossing weight divided by the smaller degree sum. Only nonempty proper cuts count.

Take two unit cycles of size \(n\) with corresponding vertices linked by weight \(\epsilon=1-\cos(2\pi/n)\). Use the orthonormal real Fourier modes in each symmetric (+) and antisymmetric (−) sector, with constant modes \(c_\pm\), cosine and sine \(C_{k,\pm},S_{k,\pm}\) for \(1\le k\le(n-1)/2\). Replace \(c_-, C_{1,+}\) by \(u_{1,2}=(c_-\pm C_{1,+})/\sqrt2\). Add \(\eta=n^{-3}\) to every distinct pair weight. Add to the combinatorial Laplacian
\(E=(\eta/1000)\sum_v a_v vv^T\), with coefficients
\[
 (a_{c_+},a_{u_1},a_{u_2},a_{S_{1,+}},a_{C_{1,-}},a_{S_{1,-}})
 =(0,1/3,2/3,1,1/2,0).
\]
For \(k\ge2\) use \(1/3\) on \(C_{k,+},S_{k,-}\), \(2/3\) on \(S_{k,+},C_{k,-}\).

## Why it works

CHECKED. The rung mode costs \(2\epsilon\), precisely the first cycle frequency. Mixing it forces both signs on each cycle since the cosine amplitude exceeds the constant by \(\sqrt2\). The complete graph shifts nonconstant modes equally and keeps off-diagonal entries negative after perturbation. Paired squared coordinates cancel in \(\mathrm{diag}(E)\) about half the perturbation scale \(\delta=\eta/1000\), leaving the constant \(-\delta/(4n)\) correction and \(-\delta c_- C_{1,+}/3\) pointwise. Normalization therefore differs from scalar rescaling by \(O(\delta/n)\). Eigenvalues split at order \(\delta\), so eigenvector errors are \(O(1/n)\), smaller than the sign margins of order \(n^{-1/2}\). Any proper threshold splits a cycle and pays at least two edges. Degrees lie between 2 and 4, so conductance is at least \(1/(2n)\). The layer cut costs at most \(n\epsilon+2n^2\eta\) with minimum volume at least \(2n\), hence has conductance at most \((\pi^2+1)/n^2<11/n^2\).

## Limits

ARGUED. The perturbation is essential for the all-bases assertion. A linear combination of modes can still expose the cut. The explicit constants are from the paper. I did not audit rounding to parallel edges or the full unweighted bound.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, a falsifier for a search using only thresholds of individual transfer eigenvectors. Check for rotation of a near-degenerate pair first. The example has no Wilson realization here.
