---
name: Reducing an ordered eigenvalue minimum to low-dimensional faces
does: Minimize the kth smallest eigenvalue of an affine symmetric matrix on a box with few free coordinates.
use_when: Vertex testing fails and the eigenvalue index is small compared with the number of parameters.
kind: computation-to-proof
field: Spherical codes and matrix analysis
status: proved
checked: CHECKED by Codex by a direct perturbation of free coordinates in the minimizing compression
source: https://doi.org/10.5281/zenodo.25649438 §4 Lemmas 4.2–4.3 pp. 5–7
found: 2026-12-26
---

## Statement

PROVED for k=2 in the paper. CHECKED generalization. Let \(A(x)=A_0+\sum_{i=1}^m x_i A_i\) be real symmetric of order n on a nonempty compact box. For \(1\le k\le n\), some minimizer of the kth smallest eigenvalue has at most \(k(k+1)/2-1\) coordinates strictly inside their intervals.

A useful corner test from Lemma 4.3 is as follows. If the bottom eigenvalue of \(A_*\) equals a with multiplicity \(k<n\), projection Q and separation \(g>0\) to the next eigenvalue, then
\[
 k\lambda_k(A_*+D)\ge ka+\operatorname{tr}(QD)-\|D\|_F^2/(2g)
\]
for any symmetric D.

## Why it works

CHECKED. Fix a minimizing point with the fewest free coordinates and compress to an orthonormal frame U for its k lowest eigenvectors. The largest eigenvalue of the compression is an upper bound for the objective everywhere and is exact here. The free compressed directions must be linearly independent, else move until a coordinate hits a wall without changing compression. They cannot span all symmetric k by k matrices, else move infinitesimally along minus the identity. This proves the count.

For a rank-k projection P write \(s=k-\operatorname{tr}PQ\). The loss against \(A_*\) is at least gs and \(\|P-Q\|_F=\sqrt{2s}\). Minimize \(gs-\sqrt{2s}\|D\|_F\) and take P for the perturbed bottom k. Away from equality certify one fixed subspace of dimension \(n-k+1\) by checking the compressed lower bound at all corners of a cell. Convexity then covers that cell.

## Limits

This gives one minimizer, not rigidity. The subspace in the corner test away from equality must be common across the cell. Nonlinear constraints can invalidate the face motion. CITED face enumerations, not rerun.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct estimate. A fixed-rank test on an affine uncertainty box misses omitted multiplicities. First require rigorous control of the discarded transfer trace.
- Kissing numbers in dimension five (2026-12-26) — ARGUED, untested as a pruning rule for restricted contact graphs. The face dimension grows quadratically in k. Try the source's eight-point threshold first, where k=3 costs at most five free entries.
