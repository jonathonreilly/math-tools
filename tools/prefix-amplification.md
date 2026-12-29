---
name: Norm-continuous realization of a branching operator limit
does: Put varying Hilbert space inductive limits on one fixed space while preserving finite-stage dependence on a parameter.
use_when: Finite branching and multiplicities vary with a tree and arbitrary choices of bases could destroy continuity.
kind: construction
field: Operator theory and descriptive set theory
status: proved
checked: CHECKED by Codex by verifying the unitary and the uniform tail estimate.
source: https://doi.org/10.5281/zenodo.25645831 §§4 and 8, especially Lemma 8.1, p. 16.
found: 2026-12-28
---

## Statement

**PROVED** in the paper's array construction. **CHECKED** abstract form. At each parameter in a space with clopen finite-prefix cylinders, take nonzero finite Hilbert spaces \(E_n\) and, from \(E_n\) into \(E_{n+1}\), \(k_n\ge2\) isometries \(I_{n,i}\) with mutually orthogonal ranges and nonzero joint orthogonal complement \(F_{n+1}\). Set \(F_0=E_0\). Use the embedding \(k_n^{-1/2}\sum_i I_{n,i}\). All data through stage \(n\), including \(S_n\in B(E_n)\), are determined by prefix \(n\), with the outgoing maps determined at \(n+1\). Suppose
\[
\|S_{n+1}-\textstyle\sum_i I_{n,i} S_n I_{n,i}^*\|\le e_n,\qquad \sum_n e_n<\infty
\]
with a common majorant. Amplify each \(S_n\) on all later copies, zero on the complements. There are identifications of the completed limits with \(\ell^2(\mathbb N^2)\) making the amplified stage depend only on prefix \(n\). Limit operators for parameters sharing it differ by at most \(2\sum_{j\ge n}e_j\).

## Why it works

Split \(E_n\) by birth level \(j\le n\) and all words from \(j\) to \(n\). Model a word by the corresponding mixed-radix subinterval of \([0,1]\). Put its \(F_j\) coefficient on that interval multiplied by the inverse square root of its length. **CHECKED.** Disjoint cells give an isometry and subdivision cancels the embedding factor exactly. The mesh tends to zero, so the limit is the sum of the spaces \(L^2([0,1],F_j)\). At stage \(n\), identify the residual coordinate within each cell by affine rescaling. The operator acts as \(S_n\) on the word coordinates and identically on the residual variable, zero on later births. Use one fixed copy of \(\ell^2\) per birth level. For each possible positive dimension \(d\), fix a unitary from \(L^2([0,1],\mathbb C^d)\) to that copy, and choose the basis of \(F_j\) using prefix \(j\) only. Amplification preserves norms, so summing the errors twice proves the modulus.

## Limits

This step controls continuity only. Theorem E's lattice prescription also requires the finite interpolation step, including CITED unrefereed input on p. 5, and the exclusion of false limit labels. Those are unverified here. Zero birth spaces or a tail with only one possible word need a different identification.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use. Isometric cutoff embeddings with summable operator-norm errors would already demand substantial new estimates.
- Invariant subspace problem (2026-12-28), ARGUED. This is the continuity step for coding tree branches. It does not independently certify the claimed solution.
