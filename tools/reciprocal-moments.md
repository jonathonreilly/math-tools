---
name: Invertibility of folded moment matrices
does: Certify a nonzero moment determinant even when periodic Fourier aliases enter with a minus sign.
use_when: Columns are low powers paired with reversed high powers and all atoms have positive weights.
kind: algebraic
field: Fermionic thermal states
status: proved
checked: CHECKED by Codex on the reciprocal zero count and the sign of every summand.
source: https://hexagonmath.org/pdf/2612.08180v1 pp. 3–4, Lemma 5, (14)–(18)
found: 2026-12-26
---

## Statement

PROVED in the discrete setting of (17). Take integers \(s\ge1,L\ge2s-1\), \(\tau=\pm1\), distinct nodes \(0<y_a<1\) numbering at least \(s\) (finite or countable) and weights \(w_a>0\). For \(0\le i,j<s\), set
\[
M_{ij}=\sum_a w_a T_i((y_a+y_a^{-1})/2)(y_a^j-\tau y_a^{L-j}),
\]
where \(T_i(\cos t)=\cos(it)\). Assume absolute convergence. Then \(M\) is invertible, and \(|\det M|\) dominates the magnitude of the determinant using any subset of the atoms.

## Why it works

The row functions are a polynomial basis in a strictly decreasing coordinate. A nonzero combination \(P\) of the columns has disjoint low and high coefficient blocks and \(y^L P(1/y)=-\tau P(y)\). CHECKED. For \(\tau=1\), Descartes gives at most \(2s-1\) positive roots and one is 1. For \(\tau=-1\), the mirrored coefficients change sign at most \(2s-2\) times. Pairing roots under inversion leaves at most \(s-1\) in the open unit interval. Both evaluation determinants therefore keep a strict sign on the connected ordered simplex. Cauchy–Binet adds terms of one sign, and entrywise limits preserve the lower bound from any finite selection.

## Limits

No bound on the inverse follows without quantitative spacing and weights. At \(L=2s-2,\tau=1\) the last column vanishes. The source extracts the two signs from periodic thermal Fourier coefficients. I did not check all numerical certificates.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open for fitting finite-cylinder spectral data. Test first for a common positive measure after vacuum subtraction and a lower bound on a separated minor. Coincident or coalescing transfer eigenvalues destroy conditioning. Invertibility alone supplies no gap.
