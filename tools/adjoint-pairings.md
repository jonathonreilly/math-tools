---
name: Sharp bound for four adjoint insertions at a common base point
does: Computes the exact worst expectation of a real four-index tensor on jointly rotation-invariant vectors in the three-dimensional unit ball.
use_when: Four bounded adjoint observables share a gauge frame and an absolute coefficient sum loses cancellation.
kind: bound
field: SU(2) lattice gauge theory
status: claimed
checked: Codex derived the rotation reduction by hand and kernel-checked the Gram inversion identity, sharp inequality and witnesses in work/Pair.lean.
source: https://doi.org/10.5281/zenodo.25647056 §4, Lemma 10, p. 15 supplies the projection idea. The sharp classical bound is derived here.
found: 2026-12-26
---

## Statement

CHECKED here. Let \(u,v,w,z\) be real three-vectors of norms at most one with an arbitrary jointly \(\mathrm{SO}(3)\)-invariant law. For a deterministic real tensor \(R_{ijkl}\), indices from 1 through 3, set
\[
 r_1=\sum_{i,j}R_{iijj},\quad r_2=\sum_{i,j}R_{ijij},\quad
 r_3=\sum_{i,j}R_{ijji},\qquad
 (a,b,c)=\tfrac16(r_1,r_2,r_3)-\tfrac{r_1+r_2+r_3}{30}(1,1,1).
\]
Then the exact supremum over these laws of
\(\left|\mathbb E\, R[u,v,w,z]\right|\) is
\[
 M=\max\{|a|,|b|,|c|,|a+b+c|\}.
\]
Even if the tensor is already invariant the formula can improve an absolute term bound. For the difference of the first two pairing tensors, the answer is 1 instead of the triangle bound 2. For \(R_{1111}=1\) and all other entries zero it is \(1/5\).

## Why it works

CHECKED by hand. Rotation average \(R\) without changing the expectation. A half-turn about each axis forces even multiplicities of every coordinate in a nonzero term. Signed axis permutations give just four types, the three pair orders with different coordinates and the all-equal type. Rotating \(e_1\) to \((e_1+e_2)/\sqrt2\) in the all-equal component gives twice that component plus twice the sum of the three other values, divided by four. So the all-equal value is their sum. The averaged tensor is the linear combination of the three pairing tensors with coefficients \(a,b,c\). Contractions are unchanged by averaging. The Gram matrix has diagonal 9 and off-diagonal 3, giving the formula.

Put \(p=(u\cdot v)(w\cdot z),\ q=(u\cdot w)(v\cdot z),\ r=(u\cdot z)(v\cdot w)\). The quantity \(p+q-r\) is the inner product of
\((u\cdot v,u\times v)\) and \((w\cdot z,w\times z)\).
Each has norm at most one. Permute the arguments to bound \(p+r-q\) and \(q+r-p\) as well. Therefore
\[
 2(ap+bq+cr)=(a+b)(p+q-r)+(a+c)(p+r-q)+(b+c)(q+r-p)
\]
is bounded in absolute value by \(|a+b|+|a+c|+|b+c|=2M\). To see the last equality enumerate the eight signs. Conversely use two copies each of two orthogonal unit vectors in the indicated pairing order, or use four identical unit vectors. Randomly rotate the whole quadruple by one Haar rotation. These invariant laws attain the four candidate values before taking absolute values.

CHECKED in Lean. The file proves the Gram identities, the inequality given bounds by \(M\) on the four scalar values, and the four pointwise witnesses. The Haar average and passage to expectation are hand arguments.

## Limits

Worst-case sharpness allows arbitrary correlations. A Wilson law may have further constraints. Coefficients depending on the same gauge variables cannot be averaged this way unless the required conditional invariance holds. The source's quantum spin-state estimate has different hypotheses. The pointwise vector proof need not apply to noncommuting operators.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, worked locally. Write a based SU(2) holonomy as a unit quaternion and take its imaginary part. Move every loop to the same base by specified paths first. Conjugation then rotates all four parts together and the Wilson measure is gauge invariant. Apply the bound to a deterministic residual on these four loops before summing. U(1) conjugation is trivial, so the three-axis averaging step is unavailable. ARGUED, open for a full slab. Reject the estimate if the total after grouping by support still carries a growing area factor or if larger supports have uncontrolled mass.
- Classical vector-spin correlation bounds (2026-12-26) — CHECKED. The same test gives the exact support function of the three pairing expectations in a rotation-invariant Heisenberg spin ensemble with no prescribed Hamiltonian.
