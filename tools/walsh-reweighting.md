---
name: "Walsh witness for spectral reweighting error"
does: "Produce positive stochastic kernels with identical retained eigenvectors whose normalized embeddings separate after weighting."
use_when: "A fixed-coordinate tail estimate is being used to predict improvement after fitting the best rotation."
kind: counterexample
field: "Spectral alignment"
status: proved
checked: "CHECKED by Codex. Computed minimum entry bounds and both singular values of the normalized cross matrix."
source: "https://hexagonmath.org/2612.07381v1 §2, Walsh example and unit-sphere observable proposition"
found: 2026-12-28
---

## Statement

**PROVED.** Let \(H\) have the four columns of a normalized order-four Walsh matrix, constant column first. Take \(K_i=H\,\mathrm{diag}(1,.4,b_i,.05)H^t\) with \(b_1=.2,b_2=.1\). Use columns 2 and 3, optionally multiplying them by their respective eigenvalues first. Normalize every row to unit length, obtaining \(X,Y\). The minimum of \(\|XQ-Y\|_F/2\) over \(Q\in O(2)\) is zero without weights and \(\sqrt{2-18/\sqrt{85}}\) with weights.

## Why it works

**CHECKED.** All entries are at least \((1-.4-.2-.05)/4\), and the constant mode gives row sums one. After weighting, rows have the same signs in both embeddings and coordinate magnitudes \((2,1)/\sqrt5\) versus \((4,1)/\sqrt{17}\). Orthogonal columns give \(X^tY=4\,\mathrm{diag}(8,1)/\sqrt{85}\). Maximize the cross trace by taking the identity. The sign pattern equalizes row norms so the effect survives radial projection.

## Limits

This disproves monotonic improvement, with no assertion about average data. For equal spectra a common orthogonal mismatch inside a repeated-eigenvalue block can be undone exactly. I did not replay the empirical or Lean suites.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. It does rule out inferring agreement of transfer rates from perfect agreement of whitened eigenvectors.
