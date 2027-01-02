---
name: A positive multiplication matrix with one expanding embedding
does: Represent a finite real field extension by one strictly positive matrix whose other eigenvalues lie inside the unit circle.
use_when: A recurrence can force a normalized eigenvector but must suppress absolute errors in every transverse direction.
kind: algebraic
field: Real algebra and graph invariants
status: proved
checked: Codex checked density, row convention, and the weighted error sum on the quotient.
source: https://hexagonmath.org/2612.09426v1 §4 numerical step and §5 multiplication-matrix lemma, lines 313–335 and 479–506
found: 2026-12-29
---

## Statement

**PROVED.** For \(K\subset\mathbb R\) a subfield and \(L=K(\beta)\subset\mathbb R\) of finite degree d>1, there are a positive K-basis \(b_1,\ldots,b_d\) of L (each element positive) and \(u\in L\) such that \(ub_i=\sum_j A_{ij}b_j\) has strictly positive matrix entries in K. Its simple eigenvalue u is >1 and all other eigenvalues have modulus <1. Its normalized right eigenvector \(v=b/\sum b_i\) generates L over K. If bounded real vectors \(a_h\) satisfy
\[
 \|a_h-Aa_{h+1}\|_\infty\le C(h+1)\eta,\quad
 |\textstyle\sum_i a_{0,i}-D|\le C\eta ,
\]
then \(a_0=Dv+O_{A,C}(\eta)\).

## Why it works

**CHECKED.** Embed into a product with one real coordinate per real K-embedding and one complex coordinate per nonreal conjugate pair. The image of the power basis is a real basis by the root count, so rational combinations are dense. Around the inclusion coordinate vector e choose a simplex in the affine hyperplane of first coordinate one containing e in its relative interior. Perturb the vertices into L. Both their first coordinates and the expansion coefficients of e stay positive. Multiplication by 2e therefore has strictly positive entries. Approximate 2e by u in L preserving the spectral inequalities. Expressing β and 1 in this basis recovers β as a ratio of linear forms in v.

On the quotient by v, \(\sum(h+1)\|\bar A^h\|<\infty\). Iterate the recurrence there before using the normalization. The bounded terminal term vanishes.

## Limits

A small ratio to u is insufficient if a transverse eigenvalue has modulus ≥1. Constants depend on conditioning. I did not recheck the full graph simulation or the independence of the special values.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No current reduction. A physical transfer recurrence with a uniformly contracting quotient would already need the hard transverse estimate. This construction selects its own matrix.
