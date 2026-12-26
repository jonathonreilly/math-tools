---
name: Dyadic block rigidity from column reflections
does: Recover a signed-permutation and planar-rotation normal form from tests on reflections in the individual columns.
use_when: A recursive hierarchy controls conjugates of generators more directly than the original operator.
kind: rigidity
field: Fermionic Gaussian unitaries
status: proved
checked: CHECKED by hand here, the support-three obstruction, orthogonal pairing and angle doubling.
source: https://arxiv.org/pdf/2612.39927 Theorem 1 and Appendix B, Lemmas 1–2, (B18)–(B25), pp. 10–11
found: 2026-12-26
---

## Statement

**PROVED, matrix form.** For \(k\ge2\), let \(B_k\) be the real orthogonal matrices that after independent signed row and column permutations split into singleton units and plane rotations through multiples of \(\pi/2^{k-1}\). Thus \(B_2\) consists of signed permutations. For \(k\ge3\) and \(Q\in O(N)\),
\[
 Q\in B_k\quad\Longleftrightarrow\quad
 2aa^t-I\in B_{k-1}\quad\text{for every column }a\text{ of }Q .
\]

## Why it works

**CHECKED.** A support of size \(s\) gives \(s-1\) nonzero off-diagonals in each supported reflection row. Two-sparsity forces \(s\le3\). At three every supported diagonal must vanish, requiring three squared coordinates each \(1/2\). Two distinct column supports cannot overlap in exactly one entry by orthogonality. Row normalization supplies a mate for every genuine two-entry column, so the decomposition is global.

On a pair \(a=(\cos\phi,\sin\phi)\), the reflection has first row \((\cos2\phi,\sin2\phi)\) and second \((\sin2\phi,-\cos2\phi)\). Signed permutations change angles by signs and multiples of \(\pi/2\), preserving the coarser grid. Halving gives the finer one. This also handles the case of a monomial reflection and proves the converse.

## Limits

**ARGUED.** The shortcut is exact and real. Complex phases or approximate sparsity need new estimates. The source uses the Majorana anticommutation relation to get the reflection test. I did not verify every lifting convention for implementing the orthogonal factors as unitaries.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** A single generic adjoint \(SU(2)\) rotation already has three nonzero entries per column. There is no two-sparsity premise.
